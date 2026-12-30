package com.imaginstudio.imagetools.pixellab.segmentation;

import android.graphics.Rect;

/**
 * Holds the raw normalized saliency map from the segmentation model along with
 * source dimensions and timing metadata. Keeping the compact 320x320 saliency
 * buffer allows instant threshold/feather refinement without re-running inference.
 */
public class SegmentationResult {
    public final int mapWidth;
    public final int mapHeight;
    public final float[] saliencyMap;
    public final int sourceWidth;
    public final int sourceHeight;
    public final Rect subjectBounds;
    public final long inferenceTimeMs;

    public SegmentationResult(int mapWidth, int mapHeight, float[] saliencyMap,
                              int sourceWidth, int sourceHeight, Rect subjectBounds,
                              long inferenceTimeMs) {
        this.mapWidth = mapWidth;
        this.mapHeight = mapHeight;
        this.saliencyMap = saliencyMap;
        this.sourceWidth = sourceWidth;
        this.sourceHeight = sourceHeight;
        this.subjectBounds = subjectBounds;
        this.inferenceTimeMs = inferenceTimeMs;
    }

    public boolean hasSubject() {
        return this.subjectBounds != null && !this.subjectBounds.isEmpty();
    }
}
