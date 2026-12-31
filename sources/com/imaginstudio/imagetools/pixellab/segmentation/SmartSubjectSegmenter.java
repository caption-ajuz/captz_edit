package com.imaginstudio.imagetools.pixellab.segmentation;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Rect;
import android.os.SystemClock;
import android.util.Log;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Smart auto-routing SubjectSegmenter combining:
 * 1) PP-HumanSeg Lite (primary, when assets/models/pp_humanseg_lite.onnx is bundled)
 * 2) U2-Net-P u2netp.onnx (automatic fallback for non-human subjects)
 *
 * Strictly enforces single-session lazy loading: the currently active OrtSession is
 * explicitly closed before opening the other model so both are never resident in RAM.
 */
public class SmartSubjectSegmenter implements SubjectSegmenter {
    private static final String TAG = "SmartSubjectSegmenter";

    // Auto-routing confidence/area thresholds over valid opaque input pixels (alpha >= 16).
    // 1.8% accepts distant stage/group photos while rejecting tiny non-human false specks.
    static final float MIN_HUMAN_AREA_FRACTION = 0.018f;
    static final float MIN_HUMAN_PEAK_CONFIDENCE = 0.72f;
    static final float MIN_HUMAN_MEAN_FG_CONFIDENCE = 0.62f;

    private static final int ENGINE_NONE = 0;
    private static final int ENGINE_HUMAN = 1;
    private static final int ENGINE_U2NET = 2;

    private static volatile SmartSubjectSegmenter instance;

    private final OnnxHumanSegmenter humanSegmenter;
    private final OnnxU2NetSegmenter u2netSegmenter;
    private final boolean humanAssetPresent;
    private final ExecutorService warmupExecutor = Executors.newSingleThreadExecutor();
    private final Object routeLock = new Object();

    private int activeEngine = ENGINE_NONE;
    private boolean humanModelIncompatible = false;
    private volatile boolean warmupCancelled = false;

    private SmartSubjectSegmenter(Context context) {
        Context appContext = context.getApplicationContext();
        this.humanSegmenter = OnnxHumanSegmenter.getInstance(appContext);
        this.u2netSegmenter = OnnxU2NetSegmenter.getInstance(appContext);
        this.humanAssetPresent = OnnxHumanSegmenter.isModelAssetPresent(appContext);
    }

    public static SmartSubjectSegmenter getInstance(Context context) {
        if (instance == null) {
            synchronized (SmartSubjectSegmenter.class) {
                if (instance == null) {
                    instance = new SmartSubjectSegmenter(context);
                }
            }
        }
        return instance;
    }

    @Override
    public void warmUpAsync() {
        this.warmupCancelled = false;
        if (isReady()) {
            return;
        }
        this.warmupExecutor.execute(new Runnable() {
            @Override
            public void run() {
                synchronized (SmartSubjectSegmenter.this.routeLock) {
                    if (SmartSubjectSegmenter.this.warmupCancelled
                            || SmartSubjectSegmenter.this.activeEngine != ENGINE_NONE) {
                        return;
                    }
                    if (SmartSubjectSegmenter.this.humanAssetPresent
                            && !SmartSubjectSegmenter.this.humanModelIncompatible) {
                        try {
                            SmartSubjectSegmenter.this.activeEngine = ENGINE_HUMAN;
                            SmartSubjectSegmenter.this.humanSegmenter.warmUpSync();
                            return;
                        } catch (IllegalStateException schemaEx) {
                            SmartSubjectSegmenter.this.humanModelIncompatible = true;
                            SmartSubjectSegmenter.this.humanSegmenter.release();
                            SmartSubjectSegmenter.this.activeEngine = ENGINE_NONE;
                            Log.w(TAG, "Human model incompatible, falling back to u2netp.onnx", schemaEx);
                        } catch (Throwable t) {
                            SmartSubjectSegmenter.this.humanSegmenter.release();
                            SmartSubjectSegmenter.this.activeEngine = ENGINE_NONE;
                            Log.w(TAG, "Human warm-up failed, falling back to u2netp.onnx", t);
                        }
                    }
                    try {
                        SmartSubjectSegmenter.this.activeEngine = ENGINE_U2NET;
                        SmartSubjectSegmenter.this.u2netSegmenter.warmUpSync();
                    } catch (Throwable t) {
                        SmartSubjectSegmenter.this.u2netSegmenter.release();
                        SmartSubjectSegmenter.this.activeEngine = ENGINE_NONE;
                    }
                }
            }
        });
    }

    @Override
    public boolean isReady() {
        synchronized (this.routeLock) {
            return this.humanSegmenter.isReady() || this.u2netSegmenter.isReady();
        }
    }

    @Override
    public SegmentationResult segment(Bitmap input, SegmentationOptions options) throws Exception {
        if (input == null || input.isRecycled() || input.getWidth() <= 0 || input.getHeight() <= 0) {
            throw new IllegalArgumentException("Invalid input bitmap for segmentation");
        }
        SegmentationOptions effectiveOpts = options != null ? options : new SegmentationOptions();
        long startMs = SystemClock.elapsedRealtime();

        synchronized (this.routeLock) {
            this.warmupCancelled = false;
            // Step 1: Try PP-HumanSeg Lite when bundled and compatible.
            if (this.humanAssetPresent && !this.humanModelIncompatible) {
                if (this.activeEngine == ENGINE_U2NET || this.u2netSegmenter.isReady()) {
                    this.u2netSegmenter.release();
                    this.activeEngine = ENGINE_NONE;
                }
                try {
                    this.activeEngine = ENGINE_HUMAN;
                    OnnxHumanSegmenter.HumanInferenceOutput human =
                            this.humanSegmenter.segmentWithStats(input, effectiveOpts);

                    float areaFraction = human.getFgAreaFraction();
                    boolean acceptHuman = human.validOpaqueCount > 0
                            && areaFraction >= MIN_HUMAN_AREA_FRACTION
                            && human.peakConfidence >= MIN_HUMAN_PEAK_CONFIDENCE
                            && human.meanFgConfidence >= MIN_HUMAN_MEAN_FG_CONFIDENCE;

                    if (acceptHuman) {
                        int mapSize = OnnxHumanSegmenter.OUTPUT_MAP_SIZE;
                        byte[] alpha320 = MaskRefiner.buildAlphaMask320(human.saliency320, effectiveOpts);
                        Rect bounds = MaskRefiner.computeBounds(alpha320, mapSize, mapSize,
                                input.getWidth(), input.getHeight());
                        long elapsed = SystemClock.elapsedRealtime() - startMs;
                        Log.i(TAG, "Routed -> human (area=" + areaFraction
                                + " peak=" + human.peakConfidence
                                + " mean=" + human.meanFgConfidence
                                + " " + elapsed + "ms)");
                        return new SegmentationResult(mapSize, mapSize, human.saliency320,
                                input.getWidth(), input.getHeight(), bounds, elapsed);
                    }

                    Log.i(TAG, "Human mask negligible (area=" + areaFraction
                            + " peak=" + human.peakConfidence
                            + " mean=" + human.meanFgConfidence
                            + "); switching to u2netp.onnx");
                } catch (IllegalStateException schemaEx) {
                    this.humanModelIncompatible = true;
                    Log.w(TAG, "Human model incompatible; switching permanently to u2netp.onnx", schemaEx);
                } catch (Throwable t) {
                    Log.w(TAG, "Human pass failed; falling back to u2netp.onnx", t);
                }

                // Step 2: Explicitly close human OrtSession BEFORE opening u2netp.onnx.
                this.humanSegmenter.release();
                this.activeEngine = ENGINE_NONE;
            }

            // Ensure human session is closed even if state drifted.
            if (this.activeEngine == ENGINE_HUMAN || this.humanSegmenter.isReady()) {
                this.humanSegmenter.release();
                this.activeEngine = ENGINE_NONE;
            }

            try {
                this.activeEngine = ENGINE_U2NET;
                SegmentationResult fallback = this.u2netSegmenter.segment(input, effectiveOpts);
                long totalElapsed = SystemClock.elapsedRealtime() - startMs;
                Log.i(TAG, "Routed -> u2netp (" + totalElapsed + "ms)");
                return new SegmentationResult(fallback.mapWidth, fallback.mapHeight,
                        fallback.saliencyMap, fallback.sourceWidth, fallback.sourceHeight,
                        fallback.subjectBounds, totalElapsed);
            } catch (Exception ex) {
                this.u2netSegmenter.release();
                this.activeEngine = ENGINE_NONE;
                throw ex;
            } catch (Throwable t) {
                this.u2netSegmenter.release();
                this.activeEngine = ENGINE_NONE;
                throw new RuntimeException(t);
            }
        }
    }

    public void close() {
        release();
    }

    @Override
    public void release() {
        this.warmupCancelled = true;
        synchronized (this.routeLock) {
            this.humanSegmenter.release();
            this.u2netSegmenter.release();
            this.activeEngine = ENGINE_NONE;
        }
    }
}
