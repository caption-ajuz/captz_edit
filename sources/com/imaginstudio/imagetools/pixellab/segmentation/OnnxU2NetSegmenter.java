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
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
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

    @Override
    public boolean isReady() {
        synchronized (this.sessionLock) {
            return this.session != null;
        }
    }

    private void ensureSession(boolean tryNnapi) throws Exception {
        synchronized (this.sessionLock) {
            if (this.session != null && this.nnapiActive == tryNnapi) {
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

            byte[] modelBytes = readAssetBytes(MODEL_ASSET_PATH);
            OrtSession.SessionOptions opts = createSessionOptions(tryNnapi);
            try {
                this.session = this.env.createSession(modelBytes, opts);
                this.nnapiActive = tryNnapi && Build.VERSION.SDK_INT >= 27;
            } catch (Throwable nnapiFailure) {
                opts.close();
                if (tryNnapi) {
                    OrtSession.SessionOptions cpuOpts = createSessionOptions(false);
                    try {
                        this.session = this.env.createSession(modelBytes, cpuOpts);
                        this.nnapiActive = false;
                    } finally {
                        cpuOpts.close();
                    }
                } else {
                    throw nnapiFailure;
                }
            }
            opts.close();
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

    private byte[] readAssetBytes(String assetPath) throws Exception {
        InputStream is = this.appContext.getAssets().open(assetPath);
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        try {
            byte[] buffer = new byte[16384];
            int read;
            while ((read = is.read(buffer)) != -1) {
                baos.write(buffer, 0, read);
            }
            return baos.toByteArray();
        } finally {
            is.close();
        }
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

        // Draw into a compact 320x320 ARGB_8888 bitmap in a single pass.
        Bitmap scaled = Bitmap.createBitmap(INPUT_SIZE, INPUT_SIZE, Bitmap.Config.ARGB_8888);
        int[] pixels = new int[INPUT_SIZE * INPUT_SIZE];
        try {
            Canvas canvas = new Canvas(scaled);
            Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            canvas.drawBitmap(input, new Rect(0, 0, srcW, srcH), new Rect(0, 0, INPUT_SIZE, INPUT_SIZE), paint);
            scaled.getPixels(pixels, 0, INPUT_SIZE, 0, 0, INPUT_SIZE, INPUT_SIZE);
        } finally {
            scaled.recycle();
        }

        int planeSize = INPUT_SIZE * INPUT_SIZE;
        FloatBuffer floatBuffer = FloatBuffer.allocate(3 * planeSize);
        int[] inputAlpha = new int[planeSize];
        for (int i = 0; i < planeSize; i++) {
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

                float min = Float.MAX_VALUE;
                float max = -Float.MAX_VALUE;
                for (int y = 0; y < INPUT_SIZE; y++) {
                    float[] row = map[y];
                    for (int x = 0; x < INPUT_SIZE; x++) {
                        float v = row[x];
                        if (v < min) min = v;
                        if (v > max) max = v;
                    }
                }
                float range = Math.max(1e-6f, max - min);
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
                        float norm = (row[x] - min) / range;
                        if (norm < 0.0f) norm = 0.0f;
                        else if (norm > 1.0f) norm = 1.0f;
                        saliency[idx] = norm * (a / 255.0f);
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
