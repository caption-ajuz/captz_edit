package com.imaginstudio.imagetools.pixellab.segmentation;

import android.graphics.Bitmap;

/**
 * Abstraction for on-device subject segmentation engines.
 */
public interface SubjectSegmenter {
    void warmUpAsync();

    SegmentationResult segment(Bitmap input, SegmentationOptions options) throws Exception;

    boolean isReady();

    void release();
}
