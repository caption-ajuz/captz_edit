package com.imaginstudio.imagetools.pixellab.segmentation;

/**
 * Configuration options for on-device subject segmentation and mask refinement.
 */
public class SegmentationOptions {
    public float threshold = 0.42f;
    public float softness = 0.16f;
    public int featherRadiusPx = 0;
    public boolean useNnapi = false;

    public SegmentationOptions() {
    }

    public SegmentationOptions(float threshold, float softness, int featherRadiusPx, boolean useNnapi) {
        this.threshold = threshold;
        this.softness = softness;
        this.featherRadiusPx = featherRadiusPx;
        this.useNnapi = useNnapi;
    }

    public SegmentationOptions copy() {
        return new SegmentationOptions(this.threshold, this.softness, this.featherRadiusPx, this.useNnapi);
    }
}
