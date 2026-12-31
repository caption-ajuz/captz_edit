package com.imaginstudio.imagetools.pixellab.segmentation;

import ai.onnxruntime.NodeInfo;
import ai.onnxruntime.OnnxJavaType;
import ai.onnxruntime.OnnxModelMetadata;
import ai.onnxruntime.OnnxTensor;
import ai.onnxruntime.OnnxValue;
import ai.onnxruntime.OrtEnvironment;
import ai.onnxruntime.OrtSession;
import ai.onnxruntime.TensorInfo;
import ai.onnxruntime.ValueInfo;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Build;
import android.os.SystemClock;
import android.util.Log;
import java.io.File;
import java.nio.ByteBuffer;
import java.nio.FloatBuffer;
import java.nio.IntBuffer;
import java.nio.LongBuffer;
import java.util.Collections;
import java.util.Locale;
import java.util.Map;

/**
 * Offline ONNX Runtime human segmenter for PP-HumanSeg Lite
 * (assets/models/pp_humanseg_lite.onnx).
 *
 * Inspects input/output names, shapes, channel layout (NCHW vs NHWC), element type,
 * and output encoding (2-channel logits/softmax vs 1-channel logits/probabilities)
 * dynamically via ONNX Runtime metadata instead of hardcoding guesses.
 *
 * Loads from a cached file path via OrtEnvironment.createSession(path, opts) to avoid
 * heap doubling and keeps only a single OrtSession open while active.
 */
public class OnnxHumanSegmenter implements SubjectSegmenter {
    private static final String TAG = "OnnxHumanSegmenter";
    public static final String MODEL_ASSET_PATH = "models/pp_humanseg_lite.onnx";
    public static final int OUTPUT_MAP_SIZE = OnnxU2NetSegmenter.INPUT_SIZE;

    // Fallback spatial size only when the model exports dynamic height/width (-1).
    private static final int DEFAULT_DYNAMIC_SIZE = 192;
    private static final int MIN_STATIC_DIM = 16;
    private static final int MAX_STATIC_DIM = 1024;

    // Default PaddleSeg PP-HumanSeg Lite normalization when custom metadata omits mean/std.
    private static final float[] DEFAULT_MEAN = new float[]{0.5f, 0.5f, 0.5f};
    private static final float[] DEFAULT_STD = new float[]{0.5f, 0.5f, 0.5f};
    private static final float ERASED_COMPOSITE_GRAY = 127.5f;

    private static volatile OnnxHumanSegmenter instance;

    private final Context appContext;
    private final Object sessionLock = new Object();

    private OrtEnvironment env;
    private OrtSession session;
    private boolean nnapiActive = false;

    private String inputName;
    private boolean inputIsNchw = true;
    private int inputWidth = DEFAULT_DYNAMIC_SIZE;
    private int inputHeight = DEFAULT_DYNAMIC_SIZE;
    private OnnxJavaType inputType = OnnxJavaType.FLOAT;
    private float[] normMean = DEFAULT_MEAN;
    private float[] normStd = DEFAULT_STD;
    private boolean inputIsBgr = false;

    private String outputName;

    static final class HumanInferenceOutput {
        final float[] saliency320;
        final int validOpaqueCount;
        final int fgCountAt50;
        final float peakConfidence;
        final float meanFgConfidence;
        final long elapsedMs;

        HumanInferenceOutput(float[] saliency320, int validOpaqueCount, int fgCountAt50,
                             float peakConfidence, float meanFgConfidence, long elapsedMs) {
            this.saliency320 = saliency320;
            this.validOpaqueCount = validOpaqueCount;
            this.fgCountAt50 = fgCountAt50;
            this.peakConfidence = peakConfidence;
            this.meanFgConfidence = meanFgConfidence;
            this.elapsedMs = elapsedMs;
        }

        float getFgAreaFraction() {
            return this.validOpaqueCount > 0
                    ? (float) this.fgCountAt50 / (float) this.validOpaqueCount
                    : 0.0f;
        }
    }

    private OnnxHumanSegmenter(Context context) {
        this.appContext = context.getApplicationContext();
    }

    public static OnnxHumanSegmenter getInstance(Context context) {
        if (instance == null) {
            synchronized (OnnxHumanSegmenter.class) {
                if (instance == null) {
                    instance = new OnnxHumanSegmenter(context);
                }
            }
        }
        return instance;
    }

    public static boolean isModelAssetPresent(Context context) {
        return ModelAssetCache.assetExists(context, MODEL_ASSET_PATH);
    }

    @Override
    public void warmUpAsync() {
        // Warm-up is coordinated centrally by SmartSubjectSegmenter so two
        // OrtSessions are never opened concurrently.
    }

    void warmUpSync() throws Exception {
        ensureSession(false);
    }

    @Override
    public boolean isReady() {
        synchronized (this.sessionLock) {
            return this.session != null;
        }
    }

    private void ensureSession(boolean tryNnapi) throws Exception {
        synchronized (this.sessionLock) {
            boolean wantNnapi = tryNnapi && Build.VERSION.SDK_INT >= 27;
            if (this.session != null && this.nnapiActive == wantNnapi) {
                return;
            }
            closeSessionLocked();

            if (!ModelAssetCache.assetExists(this.appContext, MODEL_ASSET_PATH)) {
                throw new IllegalStateException("Optional model asset missing: " + MODEL_ASSET_PATH);
            }
            File modelFile = ModelAssetCache.ensureModelFile(this.appContext, MODEL_ASSET_PATH);
            String modelPath = modelFile.getAbsolutePath();

            if (this.env == null) {
                this.env = OrtEnvironment.getEnvironment();
            }

            OrtSession.SessionOptions opts = createSessionOptions(wantNnapi);
            try {
                this.session = this.env.createSession(modelPath, opts);
                this.nnapiActive = wantNnapi;
            } catch (Throwable nnapiFailure) {
                if (wantNnapi) {
                    OrtSession.SessionOptions cpuOpts = createSessionOptions(false);
                    try {
                        this.session = this.env.createSession(modelPath, cpuOpts);
                        this.nnapiActive = false;
                    } finally {
                        cpuOpts.close();
                    }
                } else {
                    if (nnapiFailure instanceof Exception) {
                        throw (Exception) nnapiFailure;
                    }
                    throw new RuntimeException(nnapiFailure);
                }
            } finally {
                opts.close();
            }

            try {
                inspectSessionMetadataLocked();
            } catch (Exception ex) {
                closeSessionLocked();
                throw ex;
            }
        }
    }

    private OrtSession.SessionOptions createSessionOptions(boolean useNnapi) throws Exception {
        OrtSession.SessionOptions opts = new OrtSession.SessionOptions();
        int cores = Runtime.getRuntime().availableProcessors();
        int threads = Math.min(4, Math.max(2, cores / 2));
        opts.setIntraOpNumThreads(threads);
        opts.setOptimizationLevel(OrtSession.SessionOptions.OptLevel.ALL_OPT);
        if (useNnapi && Build.VERSION.SDK_INT >= 27) {
            opts.addNnapi();
        }
        return opts;
    }

    private void inspectSessionMetadataLocked() throws Exception {
        Map<String, NodeInfo> inputInfoMap = this.session.getInputInfo();
        Map<String, NodeInfo> outputInfoMap = this.session.getOutputInfo();
        if (inputInfoMap == null || inputInfoMap.isEmpty()) {
            throw new IllegalStateException("Human model exposes no input tensors");
        }
        if (outputInfoMap == null || outputInfoMap.isEmpty()) {
            throw new IllegalStateException("Human model exposes no output tensors");
        }

        // Select the primary 4D image input tensor dynamically.
        NodeInfo chosenInput = null;
        TensorInfo chosenInputTensor = null;
        for (Map.Entry<String, NodeInfo> entry : inputInfoMap.entrySet()) {
            ValueInfo vi = entry.getValue().getInfo();
            if (vi instanceof TensorInfo) {
                TensorInfo ti = (TensorInfo) vi;
                if (ti.getShape().length == 4) {
                    chosenInput = entry.getValue();
                    chosenInputTensor = ti;
                    break;
                }
            }
        }
        if (chosenInput == null || chosenInputTensor == null) {
            throw new IllegalStateException("Human model does not have a 4D image input tensor");
        }

        long[] inShape = chosenInputTensor.getShape();
        if (inShape[0] > 1L) {
            throw new IllegalStateException("Unsupported fixed batch size: " + inShape[0]);
        }

        OnnxJavaType inType = chosenInputTensor.type;
        if (inType != OnnxJavaType.FLOAT && inType != OnnxJavaType.UINT8) {
            throw new IllegalStateException("Unsupported human model input type: " + inType);
        }

        boolean isNchw;
        if (inShape[1] == 3L && inShape[3] != 3L) {
            isNchw = true;
        } else if (inShape[3] == 3L && inShape[1] != 3L) {
            isNchw = false;
        } else if (inShape[1] == 3L && inShape[3] == 3L) {
            isNchw = true;
        } else if (inShape[1] > 0L && inShape[3] > 0L) {
            throw new IllegalStateException("Expected 3-channel input, got shape " + formatShape(inShape));
        } else {
            // Dynamic channel axis: default to NCHW (standard PaddleSeg / PyTorch ONNX export).
            isNchw = true;
        }

        long dimH = isNchw ? inShape[2] : inShape[1];
        long dimW = isNchw ? inShape[3] : inShape[2];
        int resolvedH = resolveSpatialDim(dimH);
        int resolvedW = resolveSpatialDim(dimW);

        this.inputName = chosenInput.getName();
        this.inputIsNchw = isNchw;
        this.inputWidth = resolvedW;
        this.inputHeight = resolvedH;
        this.inputType = inType;

        // Read optional normalization hints from custom ONNX metadata if embedded.
        this.normMean = DEFAULT_MEAN;
        this.normStd = DEFAULT_STD;
        this.inputIsBgr = false;
        try {
            OnnxModelMetadata meta = this.session.getMetadata();
            if (meta != null) {
                Map<String, String> custom = meta.getCustomMetadata();
                if (custom != null && !custom.isEmpty()) {
                    float[] parsedMean = parseFloatTriple(custom.get("mean"));
                    float[] parsedStd = parseFloatTriple(custom.get("std"));
                    if (parsedMean != null) {
                        this.normMean = parsedMean;
                    }
                    if (parsedStd != null && parsedStd[0] > 1e-5f
                            && parsedStd[1] > 1e-5f && parsedStd[2] > 1e-5f) {
                        this.normStd = parsedStd;
                    }
                    String order = custom.get("channel_order");
                    if (order != null && order.trim().toLowerCase(Locale.US).equals("bgr")) {
                        this.inputIsBgr = true;
                    }
                }
            }
        } catch (Throwable ignored) {
        }

        // Select the primary segmentation output tensor dynamically.
        NodeInfo chosenOutput = pickOutputNode(outputInfoMap);
        if (chosenOutput == null) {
            throw new IllegalStateException("Human model has no supported segmentation output tensor");
        }
        this.outputName = chosenOutput.getName();

        Log.i(TAG, "Loaded " + MODEL_ASSET_PATH
                + " input=" + this.inputName + " " + formatShape(inShape)
                + " (" + (this.inputIsNchw ? "NCHW" : "NHWC") + " "
                + this.inputWidth + "x" + this.inputHeight + " " + this.inputType + ")"
                + " output=" + this.outputName);
    }

    private static NodeInfo pickOutputNode(Map<String, NodeInfo> outputInfoMap) {
        NodeInfo best = null;
        int bestScore = Integer.MIN_VALUE;
        for (Map.Entry<String, NodeInfo> entry : outputInfoMap.entrySet()) {
            NodeInfo node = entry.getValue();
            ValueInfo vi = node.getInfo();
            if (!(vi instanceof TensorInfo)) {
                continue;
            }
            TensorInfo ti = (TensorInfo) vi;
            int rank = ti.getShape().length;
            if (rank < 2 || rank > 4) {
                continue;
            }
            boolean supportedType = ti.type == OnnxJavaType.FLOAT
                    || ti.type == OnnxJavaType.UINT8
                    || ti.type == OnnxJavaType.INT64
                    || ti.type == OnnxJavaType.INT32;
            if (!supportedType) {
                continue;
            }

            int score = 0;
            if (ti.type == OnnxJavaType.FLOAT) score += 20;
            if (rank == 4) score += 10;
            else if (rank == 3) score += 8;

            String lower = node.getName().toLowerCase(Locale.US);
            if (lower.contains("softmax") || lower.contains("prob") || lower.contains("alpha")
                    || lower.contains("mask") || lower.contains("logit")) {
                score += 6;
            } else if (lower.contains("aux")) {
                score -= 10;
            }

            if (score > bestScore) {
                bestScore = score;
                best = node;
            }
        }
        return best;
    }

    private static int resolveSpatialDim(long rawDim) {
        if (rawDim > 0L) {
            if (rawDim < MIN_STATIC_DIM || rawDim > MAX_STATIC_DIM) {
                throw new IllegalStateException("Unsupported human model spatial dim: " + rawDim);
            }
            return (int) rawDim;
        }
        return DEFAULT_DYNAMIC_SIZE;
    }

    @Override
    public SegmentationResult segment(Bitmap input, SegmentationOptions options) throws Exception {
        SegmentationOptions effectiveOpts = options != null ? options : new SegmentationOptions();
        HumanInferenceOutput out = segmentWithStats(input, effectiveOpts);
        byte[] alpha320 = MaskRefiner.buildAlphaMask320(out.saliency320, effectiveOpts);
        Rect bounds = MaskRefiner.computeBounds(alpha320, OUTPUT_MAP_SIZE, OUTPUT_MAP_SIZE,
                input.getWidth(), input.getHeight());
        return new SegmentationResult(OUTPUT_MAP_SIZE, OUTPUT_MAP_SIZE, out.saliency320,
                input.getWidth(), input.getHeight(), bounds, out.elapsedMs);
    }

    HumanInferenceOutput segmentWithStats(Bitmap input, SegmentationOptions options) throws Exception {
        if (input == null || input.isRecycled() || input.getWidth() <= 0 || input.getHeight() <= 0) {
            throw new IllegalArgumentException("Invalid input bitmap for human segmentation");
        }
        SegmentationOptions effectiveOpts = options != null ? options : new SegmentationOptions();
        long startMs = SystemClock.elapsedRealtime();

        ensureSession(effectiveOpts.useNnapi);

        final int inW;
        final int inH;
        final boolean isNchw;
        final OnnxJavaType inType;
        final float[] mean;
        final float[] std;
        final boolean isBgr;
        final String inName;
        final String outName;
        synchronized (this.sessionLock) {
            inW = this.inputWidth;
            inH = this.inputHeight;
            isNchw = this.inputIsNchw;
            inType = this.inputType;
            mean = this.normMean;
            std = this.normStd;
            isBgr = this.inputIsBgr;
            inName = this.inputName;
            outName = this.outputName;
        }

        int srcW = input.getWidth();
        int srcH = input.getHeight();

        // Aspect-preserving letterbox into (inW x inH).
        float scale = Math.min((float) inW / (float) srcW, (float) inH / (float) srcH);
        int contentW = Math.max(1, Math.min(inW, Math.round(srcW * scale)));
        int contentH = Math.max(1, Math.min(inH, Math.round(srcH * scale)));
        int padX = (inW - contentW) / 2;
        int padY = (inH - contentH) / 2;
        int contentEndX = padX + contentW;
        int contentEndY = padY + contentH;

        int inPixelsCount = inW * inH;
        Bitmap scaled = Bitmap.createBitmap(inW, inH, Bitmap.Config.ARGB_8888);
        int[] pixels = new int[inPixelsCount];
        try {
            Canvas canvas = new Canvas(scaled);
            Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            canvas.drawBitmap(input, new Rect(0, 0, srcW, srcH),
                    new Rect(padX, padY, contentEndX, contentEndY), paint);
            scaled.getPixels(pixels, 0, inW, 0, 0, inW, inH);
        } finally {
            scaled.recycle();
        }

        byte[] inputAlpha = new byte[inPixelsCount];
        FloatBuffer floatInput = null;
        ByteBuffer uint8Input = null;
        long[] inputShape = isNchw
                ? new long[]{1L, 3L, inH, inW}
                : new long[]{1L, inH, inW, 3L};

        if (inType == OnnxJavaType.UINT8) {
            uint8Input = ByteBuffer.allocateDirect(3 * inPixelsCount);
            fillUint8Input(pixels, inputAlpha, uint8Input, inW, inH,
                    padX, padY, contentEndX, contentEndY, isNchw, isBgr);
            uint8Input.rewind();
        } else {
            floatInput = FloatBuffer.allocate(3 * inPixelsCount);
            fillFloatInput(pixels, inputAlpha, floatInput, inW, inH,
                    padX, padY, contentEndX, contentEndY, isNchw, isBgr, mean, std);
            floatInput.rewind();
        }
        pixels = null;

        float[] fgMap;
        int outW;
        int outH;

        synchronized (this.sessionLock) {
            OnnxTensor inputTensor = null;
            OrtSession.Result result = null;
            try {
                if (this.session == null) {
                    throw new IllegalStateException("Human session closed during inference");
                }
                inputTensor = (inType == OnnxJavaType.UINT8)
                        ? OnnxTensor.createTensor(this.env, uint8Input, inputShape, OnnxJavaType.UINT8)
                        : OnnxTensor.createTensor(this.env, floatInput, inputShape);

                result = this.session.run(
                        Collections.singletonMap(inName, inputTensor),
                        Collections.singleton(outName)
                );

                OnnxValue outVal = result.get(0);
                if (!(outVal instanceof OnnxTensor)) {
                    throw new IllegalStateException("Human model output is not a tensor");
                }
                OnnxTensor outTensor = (OnnxTensor) outVal;
                TensorInfo runtimeInfo = (TensorInfo) outTensor.getInfo();
                long[] outShape = runtimeInfo.getShape();
                ParsedOutput parsed = extractForegroundProbabilities(outTensor, runtimeInfo.type, outShape);
                fgMap = parsed.fgProb;
                outW = parsed.width;
                outH = parsed.height;
            } finally {
                if (result != null) {
                    try {
                        result.close();
                    } catch (Exception ignored) {
                    }
                }
                if (inputTensor != null) {
                    try {
                        inputTensor.close();
                    } catch (Exception ignored) {
                    }
                }
            }
        }

        // Un-pad/crop back to the shared 320x320 saliency grid with alpha gating
        // and collect auto-routing stats in the same single pass.
        int outTotal = OUTPUT_MAP_SIZE * OUTPUT_MAP_SIZE;
        float[] saliency = new float[outTotal];
        int maxInX = contentEndX - 1;
        int maxInY = contentEndY - 1;

        float outPadX = (padX / (float) inW) * outW;
        float outPadY = (padY / (float) inH) * outH;
        float outContentW = (contentW / (float) inW) * outW;
        float outContentH = (contentH / (float) inH) * outH;
        float minOutX = Math.max(0.0f, Math.min(outW - 1.0f, outPadX));
        float minOutY = Math.max(0.0f, Math.min(outH - 1.0f, outPadY));
        float maxOutX = Math.max(minOutX, Math.min(outW - 1.0f, outPadX + outContentW - 1.0f));
        float maxOutY = Math.max(minOutY, Math.min(outH - 1.0f, outPadY + outContentH - 1.0f));

        int validOpaqueCount = 0;
        int fgCountAt50 = 0;
        float peakConfidence = 0.0f;
        double sumFgConfidence = 0.0;

        for (int y = 0; y < OUTPUT_MAP_SIZE; y++) {
            float v = (y + 0.5f) / (float) OUTPUT_MAP_SIZE;
            float inFy = padY + (v * contentH) - 0.5f;
            float outFy = outPadY + (v * outContentH) - 0.5f;
            int rowOffset = y * OUTPUT_MAP_SIZE;

            for (int x = 0; x < OUTPUT_MAP_SIZE; x++) {
                float u = (x + 0.5f) / (float) OUTPUT_MAP_SIZE;
                float inFx = padX + (u * contentW) - 0.5f;
                float alphaF = sampleAlphaBilinear(inputAlpha, inW, inFx, inFy, padX, padY, maxInX, maxInY);
                if (alphaF < 16.0f) {
                    saliency[rowOffset + x] = 0.0f;
                    continue;
                }
                validOpaqueCount++;

                float outFx = outPadX + (u * outContentW) - 0.5f;
                float prob = sampleProbBilinear(fgMap, outW, outFx, outFy, minOutX, minOutY, maxOutX, maxOutY);
                prob = clamp01(prob);
                float gated = prob * (alphaF / 255.0f);
                saliency[rowOffset + x] = gated;

                if (gated > peakConfidence) {
                    peakConfidence = gated;
                }
                if (gated >= 0.50f) {
                    fgCountAt50++;
                    sumFgConfidence += gated;
                }
            }
        }

        float meanFgConfidence = fgCountAt50 > 0 ? (float) (sumFgConfidence / fgCountAt50) : 0.0f;
        long elapsed = SystemClock.elapsedRealtime() - startMs;
        return new HumanInferenceOutput(saliency, validOpaqueCount, fgCountAt50,
                peakConfidence, meanFgConfidence, elapsed);
    }

    private static void fillFloatInput(int[] pixels, byte[] inputAlpha, FloatBuffer buffer,
                                       int w, int h, int padX, int padY, int endX, int endY,
                                       boolean isNchw, boolean isBgr, float[] mean, float[] std) {
        int planeSize = w * h;
        float invStd0 = 1.0f / std[0];
        float invStd1 = 1.0f / std[1];
        float invStd2 = 1.0f / std[2];
        float pad0 = (0.5f - mean[0]) * invStd0;
        float pad1 = (0.5f - mean[1]) * invStd1;
        float pad2 = (0.5f - mean[2]) * invStd2;

        for (int y = 0; y < h; y++) {
            int rowOffset = y * w;
            boolean inY = (y >= padY && y < endY);
            for (int x = 0; x < w; x++) {
                int i = rowOffset + x;
                float c0;
                float c1;
                float c2;
                if (!inY || x < padX || x >= endX) {
                    inputAlpha[i] = 0;
                    c0 = pad0;
                    c1 = pad1;
                    c2 = pad2;
                } else {
                    int px = pixels[i];
                    int a = (px >>> 24) & 0xFF;
                    inputAlpha[i] = (byte) a;
                    float af = a / 255.0f;
                    float invAf = 1.0f - af;
                    float r = ((((px >> 16) & 0xFF) * af) + (ERASED_COMPOSITE_GRAY * invAf)) / 255.0f;
                    float g = ((((px >> 8) & 0xFF) * af) + (ERASED_COMPOSITE_GRAY * invAf)) / 255.0f;
                    float b = (((px & 0xFF) * af) + (ERASED_COMPOSITE_GRAY * invAf)) / 255.0f;
                    if (isBgr) {
                        c0 = (b - mean[0]) * invStd0;
                        c1 = (g - mean[1]) * invStd1;
                        c2 = (r - mean[2]) * invStd2;
                    } else {
                        c0 = (r - mean[0]) * invStd0;
                        c1 = (g - mean[1]) * invStd1;
                        c2 = (b - mean[2]) * invStd2;
                    }
                }
                if (isNchw) {
                    buffer.put(i, c0);
                    buffer.put(planeSize + i, c1);
                    buffer.put(2 * planeSize + i, c2);
                } else {
                    int base = i * 3;
                    buffer.put(base, c0);
                    buffer.put(base + 1, c1);
                    buffer.put(base + 2, c2);
                }
            }
        }
    }

    private static void fillUint8Input(int[] pixels, byte[] inputAlpha, ByteBuffer buffer,
                                       int w, int h, int padX, int padY, int endX, int endY,
                                       boolean isNchw, boolean isBgr) {
        int planeSize = w * h;
        byte padByte = (byte) 128;
        for (int y = 0; y < h; y++) {
            int rowOffset = y * w;
            boolean inY = (y >= padY && y < endY);
            for (int x = 0; x < w; x++) {
                int i = rowOffset + x;
                byte c0;
                byte c1;
                byte c2;
                if (!inY || x < padX || x >= endX) {
                    inputAlpha[i] = 0;
                    c0 = padByte;
                    c1 = padByte;
                    c2 = padByte;
                } else {
                    int px = pixels[i];
                    int a = (px >>> 24) & 0xFF;
                    inputAlpha[i] = (byte) a;
                    float af = a / 255.0f;
                    float invAf = 1.0f - af;
                    int r = Math.round((((px >> 16) & 0xFF) * af) + (ERASED_COMPOSITE_GRAY * invAf));
                    int g = Math.round((((px >> 8) & 0xFF) * af) + (ERASED_COMPOSITE_GRAY * invAf));
                    int b = Math.round(((px & 0xFF) * af) + (ERASED_COMPOSITE_GRAY * invAf));
                    r = Math.max(0, Math.min(255, r));
                    g = Math.max(0, Math.min(255, g));
                    b = Math.max(0, Math.min(255, b));
                    if (isBgr) {
                        c0 = (byte) b;
                        c1 = (byte) g;
                        c2 = (byte) r;
                    } else {
                        c0 = (byte) r;
                        c1 = (byte) g;
                        c2 = (byte) b;
                    }
                }
                if (isNchw) {
                    buffer.put(i, c0);
                    buffer.put(planeSize + i, c1);
                    buffer.put(2 * planeSize + i, c2);
                } else {
                    int base = i * 3;
                    buffer.put(base, c0);
                    buffer.put(base + 1, c1);
                    buffer.put(base + 2, c2);
                }
            }
        }
    }

    private static final class ParsedOutput {
        final float[] fgProb;
        final int width;
        final int height;

        ParsedOutput(float[] fgProb, int width, int height) {
            this.fgProb = fgProb;
            this.width = width;
            this.height = height;
        }
    }

    private static ParsedOutput extractForegroundProbabilities(OnnxTensor tensor,
                                                               OnnxJavaType type,
                                                               long[] shape) {
        int outH;
        int outW;
        int channels;
        boolean channelFirst;

        if (shape.length == 4) {
            if (shape[0] != 1L) {
                throw new IllegalStateException("Unsupported output batch size: " + formatShape(shape));
            }
            if (shape[1] <= 2L && shape[2] > 4L && shape[3] > 4L) {
                channelFirst = true;
                channels = (int) shape[1];
                outH = (int) shape[2];
                outW = (int) shape[3];
            } else if (shape[3] <= 2L && shape[1] > 4L && shape[2] > 4L) {
                channelFirst = false;
                outH = (int) shape[1];
                outW = (int) shape[2];
                channels = (int) shape[3];
            } else {
                throw new IllegalStateException("Unsupported 4D human output shape: " + formatShape(shape));
            }
        } else if (shape.length == 3) {
            if (shape[0] == 1L) {
                channelFirst = true;
                channels = 1;
                outH = (int) shape[1];
                outW = (int) shape[2];
            } else if (shape[0] == 2L && shape[1] > 4L && shape[2] > 4L) {
                channelFirst = true;
                channels = 2;
                outH = (int) shape[1];
                outW = (int) shape[2];
            } else if (shape[2] <= 2L && shape[0] > 4L && shape[1] > 4L) {
                channelFirst = false;
                outH = (int) shape[0];
                outW = (int) shape[1];
                channels = (int) shape[2];
            } else {
                throw new IllegalStateException("Unsupported 3D human output shape: " + formatShape(shape));
            }
        } else if (shape.length == 2) {
            channelFirst = true;
            channels = 1;
            outH = (int) shape[0];
            outW = (int) shape[1];
        } else {
            throw new IllegalStateException("Unsupported human output rank: " + formatShape(shape));
        }

        if (outW <= 0 || outH <= 0 || (channels != 1 && channels != 2)) {
            throw new IllegalStateException("Unsupported human output dims: " + formatShape(shape));
        }

        int spatialCount = outW * outH;
        float[] fgProb = new float[spatialCount];

        if (type == OnnxJavaType.FLOAT) {
            FloatBuffer buf = tensor.getFloatBuffer();
            if (channels == 2) {
                boolean alreadySoftmaxed = isTwoChannelSoftmaxed(buf, spatialCount, channelFirst);
                if (channelFirst) {
                    for (int i = 0; i < spatialCount; i++) {
                        float bg = sanitize(buf.get(i));
                        float fg = sanitize(buf.get(spatialCount + i));
                        fgProb[i] = alreadySoftmaxed ? clamp01(fg) : softmaxFg(bg, fg);
                    }
                } else {
                    for (int i = 0; i < spatialCount; i++) {
                        int base = i * 2;
                        float bg = sanitize(buf.get(base));
                        float fg = sanitize(buf.get(base + 1));
                        fgProb[i] = alreadySoftmaxed ? clamp01(fg) : softmaxFg(bg, fg);
                    }
                }
            } else {
                boolean needsSigmoid = needsSigmoidActivation(buf, spatialCount);
                for (int i = 0; i < spatialCount; i++) {
                    float v = sanitize(buf.get(i));
                    fgProb[i] = needsSigmoid ? sigmoid(v) : clamp01(v);
                }
            }
        } else if (type == OnnxJavaType.UINT8 && channels == 1) {
            ByteBuffer buf = tensor.getByteBuffer();
            for (int i = 0; i < spatialCount; i++) {
                fgProb[i] = (buf.get(i) & 0xFF) / 255.0f;
            }
        } else if (type == OnnxJavaType.INT64 && channels == 1) {
            LongBuffer buf = tensor.getLongBuffer();
            for (int i = 0; i < spatialCount; i++) {
                fgProb[i] = buf.get(i) > 0L ? 1.0f : 0.0f;
            }
        } else if (type == OnnxJavaType.INT32 && channels == 1) {
            IntBuffer buf = tensor.getIntBuffer();
            for (int i = 0; i < spatialCount; i++) {
                fgProb[i] = buf.get(i) > 0 ? 1.0f : 0.0f;
            }
        } else {
            throw new IllegalStateException("Unsupported human output type/channels: " + type + " C=" + channels);
        }

        return new ParsedOutput(fgProb, outW, outH);
    }

    private static boolean isTwoChannelSoftmaxed(FloatBuffer buf, int spatialCount, boolean channelFirst) {
        int step = Math.max(1, spatialCount / 256);
        int checked = 0;
        for (int i = 0; i < spatialCount; i += step) {
            float bg;
            float fg;
            if (channelFirst) {
                bg = buf.get(i);
                fg = buf.get(spatialCount + i);
            } else {
                int base = i * 2;
                bg = buf.get(base);
                fg = buf.get(base + 1);
            }
            if (!isFiniteFloat(bg) || !isFiniteFloat(fg)) {
                continue;
            }
            checked++;
            if (bg < -0.01f || bg > 1.01f || fg < -0.01f || fg > 1.01f) {
                return false;
            }
            if (Math.abs((bg + fg) - 1.0f) > 0.03f) {
                return false;
            }
        }
        return checked > 0;
    }

    private static boolean needsSigmoidActivation(FloatBuffer buf, int spatialCount) {
        int step = Math.max(1, spatialCount / 512);
        for (int i = 0; i < spatialCount; i += step) {
            float v = buf.get(i);
            if (!isFiniteFloat(v)) {
                continue;
            }
            if (v < -0.01f || v > 1.01f) {
                return true;
            }
        }
        return false;
    }

    private static float softmaxFg(float bgLogit, float fgLogit) {
        float diff = bgLogit - fgLogit;
        if (diff > 88.0f) return 0.0f;
        if (diff < -88.0f) return 1.0f;
        return 1.0f / (1.0f + (float) Math.exp(diff));
    }

    private static float sigmoid(float logit) {
        if (logit > 88.0f) return 1.0f;
        if (logit < -88.0f) return 0.0f;
        return 1.0f / (1.0f + (float) Math.exp(-logit));
    }

    private static float sampleProbBilinear(float[] map, int mapW, float fx, float fy,
                                            float minX, float minY, float maxX, float maxY) {
        if (fx < minX) fx = minX;
        else if (fx > maxX) fx = maxX;
        if (fy < minY) fy = minY;
        else if (fy > maxY) fy = maxY;

        int x0 = (int) fx;
        int y0 = (int) fy;
        int maxIdxX = mapW - 1;
        int maxIdxY = (map.length / mapW) - 1;
        int x1 = Math.min(maxIdxX, x0 + 1);
        int y1 = Math.min(maxIdxY, y0 + 1);
        float dx = fx - x0;
        float dy = fy - y0;

        int row0 = y0 * mapW;
        int row1 = y1 * mapW;
        float v00 = map[row0 + x0];
        float v10 = map[row0 + x1];
        float v01 = map[row1 + x0];
        float v11 = map[row1 + x1];

        float top = v00 + (v10 - v00) * dx;
        float bot = v01 + (v11 - v01) * dx;
        return top + (bot - top) * dy;
    }

    private static float sampleAlphaBilinear(byte[] inputAlpha, int mapW, float fx, float fy,
                                             int minX, int minY, int maxX, int maxY) {
        if (fx < minX) fx = minX;
        else if (fx > maxX) fx = maxX;
        if (fy < minY) fy = minY;
        else if (fy > maxY) fy = maxY;

        int x0 = (int) fx;
        int y0 = (int) fy;
        int x1 = Math.min(maxX, x0 + 1);
        int y1 = Math.min(maxY, y0 + 1);
        float dx = fx - x0;
        float dy = fy - y0;

        int row0 = y0 * mapW;
        int row1 = y1 * mapW;
        float a00 = inputAlpha[row0 + x0] & 0xFF;
        float a10 = inputAlpha[row0 + x1] & 0xFF;
        float a01 = inputAlpha[row1 + x0] & 0xFF;
        float a11 = inputAlpha[row1 + x1] & 0xFF;

        float top = a00 + (a10 - a00) * dx;
        float bot = a01 + (a11 - a01) * dx;
        return top + (bot - top) * dy;
    }

    private static float[] parseFloatTriple(String raw) {
        if (raw == null) return null;
        String cleaned = raw.replace("[", "").replace("]", "").trim();
        if (cleaned.length() == 0) return null;
        String[] parts = cleaned.split(",");
        if (parts.length != 3) return null;
        float[] out = new float[3];
        try {
            for (int i = 0; i < 3; i++) {
                float v = Float.parseFloat(parts[i].trim());
                if (!isFiniteFloat(v)) return null;
                out[i] = v;
            }
            return out;
        } catch (NumberFormatException ignored) {
            return null;
        }
    }

    private static String formatShape(long[] shape) {
        if (shape == null) return "null";
        StringBuilder sb = new StringBuilder("[");
        for (int i = 0; i < shape.length; i++) {
            if (i > 0) sb.append('x');
            sb.append(shape[i]);
        }
        sb.append(']');
        return sb.toString();
    }

    private static float sanitize(float v) {
        return isFiniteFloat(v) ? v : 0.0f;
    }

    private static float clamp01(float v) {
        if (v < 0.0f) return 0.0f;
        if (v > 1.0f) return 1.0f;
        return v;
    }

    private static boolean isFiniteFloat(float v) {
        return !Float.isNaN(v) && !Float.isInfinite(v);
    }

    private void closeSessionLocked() {
        if (this.session != null) {
            try {
                this.session.close();
            } catch (Exception ignored) {
            }
            this.session = null;
        }
    }

    @Override
    public void release() {
        synchronized (this.sessionLock) {
            closeSessionLocked();
        }
    }
}
