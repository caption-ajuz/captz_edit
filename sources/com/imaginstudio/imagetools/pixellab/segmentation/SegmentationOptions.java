package com.imaginstudio.imagetools.pixellab.segmentation;

/**
 * Configuration options for on-device subject segmentation and mask refinement.
 */
public class SegmentationOptions {
    public float threshold = 0.42f;
    public float softness = 0.07f;
    public int featherRadiusPx = 0;
    public boolean useNnapi = false;
    public boolean keepMainOnly = false;

    public SegmentationOptions() {
    }

    public SegmentationOptions(float threshold, float softness, int featherRadiusPx, boolean useNnapi) {
        this(threshold, softness, featherRadiusPx, useNnapi, false);
    }

    public SegmentationOptions(float threshold, float softness, int featherRadiusPx,
                               boolean useNnapi, boolean keepMainOnly) {
        this.threshold = threshold;
        this.softness = softness;
        this.featherRadiusPx = featherRadiusPx;
        this.useNnapi = useNnapi;
        this.keepMainOnly = keepMainOnly;
    }

    public SegmentationOptions copy() {
        return new SegmentationOptions(
                this.threshold, this.softness, this.featherRadiusPx, this.useNnapi, this.keepMainOnly);
    }
}
