package com.imaginstudio.imagetools.pixellab.segmentation;

import ai.onnxruntime.OnnxTensor;
import ai.onnxruntime.OrtEnvironment;
import ai.onnxruntime.OrtSession;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.os.Build;
import android.os.SystemClock;
import java.io.File;
import java.nio.FloatBuffer;
import java.util.Collections;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Offline ONNX Runtime subject segmenter powered by U2-Net-P (u2netp.onnx, Apache 2.0).
 * Reuses a single OrtEnvironment and OrtSession and processes a 320x320 input tensor
 * to keep peak memory low on 4GB RAM Android devices.
 */
public class OnnxU2NetSegmenter implements SubjectSegmenter {
    public static final int INPUT_SIZE = 320;
    private static final String MODEL_ASSET_PATH = "models/u2netp.onnx";

    private static final float MEAN_R = 0.485f;
    private static final float MEAN_G = 0.456f;
    private static final float MEAN_B = 0.406f;
    private static final float STD_R = 0.229f;
    private static final float STD_G = 0.224f;
    private static final float STD_B = 0.225f;

    // Outlier-safe percentile normalization over the unpadded content region.
    private static final int HIST_BINS = 2048;
    private static final float NORM_LOW_PERCENTILE = 0.002f;
    private static final float NORM_HIGH_PERCENTILE = 0.998f;
    private static final float MIN_PERCENTILE_SPAN = 1e-4f;

    private static volatile OnnxU2NetSegmenter instance;

    private final Context appContext;
    private final ExecutorService warmupExecutor = Executors.newSingleThreadExecutor();
    private final Object sessionLock = new Object();

    private OrtEnvironment env;
    private OrtSession session;
    private String inputName;
    private String outputName;
    private boolean nnapiActive = false;

    private OnnxU2NetSegmenter(Context context) {
        this.appContext = context.getApplicationContext();
    }

    public static OnnxU2NetSegmenter getInstance(Context context) {
        if (instance == null) {
            synchronized (OnnxU2NetSegmenter.class) {
                if (instance == null) {
                    instance = new OnnxU2NetSegmenter(context);
                }
            }
        }
        return instance;
    }

    @Override
    public void warmUpAsync() {
        if (isReady()) {
            return;
        }
        this.warmupExecutor.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    ensureSession(false);
                } catch (Throwable ignored) {
                }
            }
        });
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
            if (this.session != null) {
                try {
                    this.session.close();
                } catch (Exception ignored) {
                }
                this.session = null;
            }
            if (this.env == null) {
                this.env = OrtEnvironment.getEnvironment();
            }

            File modelFile = ModelAssetCache.ensureModelFile(this.appContext, MODEL_ASSET_PATH);
            String modelPath = modelFile.getAbsolutePath();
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
            this.inputName = this.session.getInputNames().iterator().next();
            this.outputName = this.session.getOutputNames().iterator().next();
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

    @Override
    public SegmentationResult segment(Bitmap input, SegmentationOptions options) throws Exception {
        if (input == null || input.isRecycled() || input.getWidth() <= 0 || input.getHeight() <= 0) {
            throw new IllegalArgumentException("Invalid input bitmap for segmentation");
        }
        SegmentationOptions effectiveOpts = options != null ? options : new SegmentationOptions();
        long startMs = SystemClock.elapsedRealtime();

        ensureSession(effectiveOpts.useNnapi);

        int srcW = input.getWidth();
        int srcH = input.getHeight();

        // Aspect-preserving letterbox into 320x320 so non-square photos are not stretched.
        int contentW;
        int contentH;
        if (srcW >= srcH) {
            contentW = INPUT_SIZE;
            contentH = Math.max(1, Math.min(INPUT_SIZE, Math.round((float) INPUT_SIZE * srcH / srcW)));
        } else {
            contentH = INPUT_SIZE;
            contentW = Math.max(1, Math.min(INPUT_SIZE, Math.round((float) INPUT_SIZE * srcW / srcH)));
        }
        int padX = (INPUT_SIZE - contentW) / 2;
        int padY = (INPUT_SIZE - contentH) / 2;
        int contentEndX = padX + contentW;
        int contentEndY = padY + contentH;

        // Draw into a compact 320x320 ARGB_8888 bitmap in a single pass.
        // Leave padding pixels untouched here so inputAlpha stays intact inside the content rect.
        Bitmap scaled = Bitmap.createBitmap(INPUT_SIZE, INPUT_SIZE, Bitmap.Config.ARGB_8888);
        int[] pixels = new int[INPUT_SIZE * INPUT_SIZE];
        try {
            Canvas canvas = new Canvas(scaled);
            Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            canvas.drawBitmap(input, new Rect(0, 0, srcW, srcH),
                    new Rect(padX, padY, contentEndX, contentEndY), paint);
            scaled.getPixels(pixels, 0, INPUT_SIZE, 0, 0, INPUT_SIZE, INPUT_SIZE);
        } finally {
            scaled.recycle();
        }

        int planeSize = INPUT_SIZE * INPUT_SIZE;
        FloatBuffer floatBuffer = FloatBuffer.allocate(3 * planeSize);
        int[] inputAlpha = new int[planeSize];
        for (int y = 0; y < INPUT_SIZE; y++) {
            int rowOffset = y * INPUT_SIZE;
            boolean inY = (y >= padY && y < contentEndY);
            for (int x = 0; x < INPUT_SIZE; x++) {
                int i = rowOffset + x;
                if (!inY || x < padX || x >= contentEndX) {
                    // Neutral ImageNet-mean letterbox padding (0.0 after normalization)
                    // avoids harsh light/dark border edges around the photo frame.
                    inputAlpha[i] = 0;
                    floatBuffer.put(i, 0.0f);
                    floatBuffer.put(planeSize + i, 0.0f);
                    floatBuffer.put(2 * planeSize + i, 0.0f);
                    continue;
                }
                int px = pixels[i];
                int a = (px >>> 24) & 0xFF;
                inputAlpha[i] = a;
                // Composite transparent/erased regions onto a neutral backdrop so U2-Net
                // ignores erased areas instead of seeing stark black cutouts.
                float af = a / 255.0f;
                float invAf = 1.0f - af;
                float r255 = (((px >> 16) & 0xFF) * af) + (224.0f * invAf);
                float g255 = (((px >> 8) & 0xFF) * af) + (224.0f * invAf);
                float b255 = ((px & 0xFF) * af) + (224.0f * invAf);
                float r = (r255 / 255.0f - MEAN_R) / STD_R;
                float g = (g255 / 255.0f - MEAN_G) / STD_G;
                float b = (b255 / 255.0f - MEAN_B) / STD_B;
                floatBuffer.put(i, r);
                floatBuffer.put(planeSize + i, g);
                floatBuffer.put(2 * planeSize + i, b);
            }
        }
        floatBuffer.rewind();

        long[] shape = new long[]{1L, 3L, INPUT_SIZE, INPUT_SIZE};
        float[] saliency = new float[planeSize];

        synchronized (this.sessionLock) {
            OnnxTensor inputTensor = null;
            OrtSession.Result result = null;
            try {
                inputTensor = OnnxTensor.createTensor(this.env, floatBuffer, shape);
                result = this.session.run(
                        Collections.singletonMap(this.inputName, inputTensor),
                        Collections.singleton(this.outputName)
                );
                float[][][][] rawOutput = (float[][][][]) result.get(0).getValue();
                float[][] map = rawOutput[0][0];

                float[] boundsLoHi = computeRobustRange(map, inputAlpha, padX, padY, contentEndX, contentEndY);
                float lo = boundsLoHi[0];
                float hi = boundsLoHi[1];
                float range = Math.max(1e-6f, hi - lo);
                boolean isSquare = (padX == 0 && padY == 0 && contentW == INPUT_SIZE && contentH == INPUT_SIZE);
                int maxX = contentEndX - 1;
                int maxY = contentEndY - 1;

                if (isSquare) {
                    for (int y = 0; y < INPUT_SIZE; y++) {
                        float[] row = map[y];
                        int rowOffset = y * INPUT_SIZE;
                        for (int x = 0; x < INPUT_SIZE; x++) {
                            int idx = rowOffset + x;
                            int a = inputAlpha[idx];
                            if (a < 16) {
                                saliency[idx] = 0.0f;
                                continue;
                            }
                            float raw = row[x];
                            if (!isFiniteFloat(raw)) {
                                saliency[idx] = 0.0f;
                                continue;
                            }
                            float norm = (raw - lo) / range;
                            if (norm < 0.0f) norm = 0.0f;
                            else if (norm > 1.0f) norm = 1.0f;
                            saliency[idx] = norm * (a / 255.0f);
                        }
                    }
                } else {
                    // Un-pad/crop the content region back to the full 320x320 aspect-aligned grid
                    // using bilinear interpolation strictly clamped inside the content bounds.
                    for (int y = 0; y < INPUT_SIZE; y++) {
                        float srcFy = padY + (((y + 0.5f) / (float) INPUT_SIZE) * contentH) - 0.5f;
                        int rowOffset = y * INPUT_SIZE;
                        for (int x = 0; x < INPUT_SIZE; x++) {
                            float srcFx = padX + (((x + 0.5f) / (float) INPUT_SIZE) * contentW) - 0.5f;
                            float alphaF = sampleAlphaBilinear(inputAlpha, srcFx, srcFy, padX, padY, maxX, maxY);
                            if (alphaF < 16.0f) {
                                saliency[rowOffset + x] = 0.0f;
                                continue;
                            }
                            float raw = sampleMapBilinear(map, srcFx, srcFy, padX, padY, maxX, maxY);
                            float norm = (raw - lo) / range;
                            if (norm < 0.0f) norm = 0.0f;
                            else if (norm > 1.0f) norm = 1.0f;
                            saliency[rowOffset + x] = norm * (alphaF / 255.0f);
                        }
                    }
                }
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

        byte[] alpha320 = MaskRefiner.buildAlphaMask320(saliency, effectiveOpts);
        Rect bounds = MaskRefiner.computeBounds(alpha320, INPUT_SIZE, INPUT_SIZE, srcW, srcH);
        long elapsed = SystemClock.elapsedRealtime() - startMs;

        return new SegmentationResult(INPUT_SIZE, INPUT_SIZE, saliency, srcW, srcH, bounds, elapsed);
    }

    /**
     * Computes an outlier-safe [low, high] normalization range over valid opaque pixels
     * inside the unpadded content rectangle using a lightweight 8KB histogram.
     */
    private static float[] computeRobustRange(float[][] map, int[] inputAlpha,
                                              int startX, int startY, int endX, int endY) {
        float rawMin = Float.MAX_VALUE;
        float rawMax = -Float.MAX_VALUE;
        int validCount = 0;

        for (int y = startY; y < endY; y++) {
            float[] row = map[y];
            int rowOffset = y * INPUT_SIZE;
            for (int x = startX; x < endX; x++) {
                if (inputAlpha[rowOffset + x] < 16) continue;
                float v = row[x];
                if (!isFiniteFloat(v)) continue;
                if (v < rawMin) rawMin = v;
                if (v > rawMax) rawMax = v;
                validCount++;
            }
        }

        if (validCount == 0) {
            return new float[]{0.0f, 1.0f};
        }
        float rawSpan = rawMax - rawMin;
        if (rawSpan <= 1e-6f) {
            return new float[]{rawMin, rawMax};
        }

        int[] hist = new int[HIST_BINS];
        float invSpan = (HIST_BINS - 1) / rawSpan;
        for (int y = startY; y < endY; y++) {
            float[] row = map[y];
            int rowOffset = y * INPUT_SIZE;
            for (int x = startX; x < endX; x++) {
                if (inputAlpha[rowOffset + x] < 16) continue;
                float v = row[x];
                if (!isFiniteFloat(v)) continue;
                int bin = (int) ((v - rawMin) * invSpan);
                if (bin < 0) bin = 0;
                else if (bin >= HIST_BINS) bin = HIST_BINS - 1;
                hist[bin]++;
            }
        }

        int lowTarget = Math.max(0, (int) Math.floor(validCount * NORM_LOW_PERCENTILE));
        int highTarget = Math.min(validCount - 1, (int) Math.ceil(validCount * NORM_HIGH_PERCENTILE));
        int lowBin = 0;
        int highBin = HIST_BINS - 1;
        int cum = 0;
        boolean foundLow = false;
        for (int i = 0; i < HIST_BINS; i++) {
            cum += hist[i];
            if (!foundLow && cum > lowTarget) {
                lowBin = i;
                foundLow = true;
            }
            if (cum > highTarget) {
                highBin = i;
                break;
            }
        }

        float binWidth = rawSpan / (float) (HIST_BINS - 1);
        float lo = rawMin + lowBin * binWidth;
        float hi = rawMin + highBin * binWidth;
        if (hi - lo < MIN_PERCENTILE_SPAN) {
            return new float[]{rawMin, rawMax};
        }
        return new float[]{lo, hi};
    }

    private static float sampleMapBilinear(float[][] map, float fx, float fy,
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

        float v00 = sanitizeSample(map[y0][x0]);
        float v10 = sanitizeSample(map[y0][x1]);
        float v01 = sanitizeSample(map[y1][x0]);
        float v11 = sanitizeSample(map[y1][x1]);

        float top = v00 + (v10 - v00) * dx;
        float bot = v01 + (v11 - v01) * dx;
        return top + (bot - top) * dy;
    }

    private static float sampleAlphaBilinear(int[] inputAlpha, float fx, float fy,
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

        int row0 = y0 * INPUT_SIZE;
        int row1 = y1 * INPUT_SIZE;
        float a00 = inputAlpha[row0 + x0];
        float a10 = inputAlpha[row0 + x1];
        float a01 = inputAlpha[row1 + x0];
        float a11 = inputAlpha[row1 + x1];

        float top = a00 + (a10 - a00) * dx;
        float bot = a01 + (a11 - a01) * dx;
        return top + (bot - top) * dy;
    }

    private static float sanitizeSample(float v) {
        return isFiniteFloat(v) ? v : 0.0f;
    }

    private static boolean isFiniteFloat(float v) {
        return !Float.isNaN(v) && !Float.isInfinite(v);
    }

    @Override
    public void release() {
        synchronized (this.sessionLock) {
            if (this.session != null) {
                try {
                    this.session.close();
                } catch (Exception ignored) {
                }
                this.session = null;
            }
        }
    }
}
