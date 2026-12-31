package com.imaginstudio.imagetools.pixellab.segmentation;

import android.graphics.Bitmap;
import android.graphics.Color;
import android.graphics.Path;
import android.graphics.Rect;

/**
 * Memory-efficient mask refinement, feathering, contour tracing (Marching Squares),
 * and transparent subject extraction / punch-out utilities.
 */
public final class MaskRefiner {
    private static final int MAP_SIZE = OnnxU2NetSegmenter.INPUT_SIZE;
    private static final int CONTOUR_GRID = 160;

    private MaskRefiner() {
    }

    /**
     * Converts a normalized [0..1] 320x320 saliency map into a 0..255 alpha mask
     * with smoothstep edge refinement and optional feathering.
     */
    public static byte[] buildAlphaMask320(float[] saliency, SegmentationOptions options) {
        int n = MAP_SIZE * MAP_SIZE;
        byte[] alpha = new byte[n];
        float threshold = options != null ? options.threshold : 0.42f;
        float softness = options != null ? Math.max(0.01f, options.softness) : 0.16f;
        float low = threshold - softness;
        float high = threshold + softness;
        float span = Math.max(1e-4f, high - low);

        for (int i = 0; i < n; i++) {
            float v = saliency[i];
            float t;
            if (v <= low) {
                t = 0.0f;
            } else if (v >= high) {
                t = 1.0f;
            } else {
                float u = (v - low) / span;
                t = u * u * (3.0f - 2.0f * u);
            }
            int a = Math.round(t * 255.0f);
            if (a < 0) a = 0;
            else if (a > 255) a = 255;
            alpha[i] = (byte) a;
        }

        if (options != null && options.featherRadiusPx > 0) {
            int radius = Math.min(12, options.featherRadiusPx);
            boxBlurAlpha(alpha, MAP_SIZE, MAP_SIZE, radius);
            boxBlurAlpha(alpha, MAP_SIZE, MAP_SIZE, radius);
        }
        return alpha;
    }

    private static void boxBlurAlpha(byte[] data, int w, int h, int radius) {
        if (radius <= 0) return;
        byte[] temp = new byte[w * h];
        int window = radius * 2 + 1;

        // Horizontal pass
        for (int y = 0; y < h; y++) {
            int row = y * w;
            int sum = 0;
            for (int k = -radius; k <= radius; k++) {
                int x = Math.max(0, Math.min(w - 1, k));
                sum += data[row + x] & 0xFF;
            }
            for (int x = 0; x < w; x++) {
                temp[row + x] = (byte) (sum / window);
                int prevX = Math.max(0, x - radius);
                int nextX = Math.min(w - 1, x + radius + 1);
                sum += (data[row + nextX] & 0xFF) - (data[row + prevX] & 0xFF);
            }
        }

        // Vertical pass
        for (int x = 0; x < w; x++) {
            int sum = 0;
            for (int k = -radius; k <= radius; k++) {
                int y = Math.max(0, Math.min(h - 1, k));
                sum += temp[y * w + x] & 0xFF;
            }
            for (int y = 0; y < h; y++) {
                data[y * w + x] = (byte) (sum / window);
                int prevY = Math.max(0, y - radius);
                int nextY = Math.min(h - 1, y + radius + 1);
                sum += (temp[nextY * w + x] & 0xFF) - (temp[prevY * w + x] & 0xFF);
            }
        }
    }

    /**
     * Computes the tight bounding box of foreground pixels scaled to (srcW, srcH).
     */
    public static Rect computeBounds(byte[] alpha, int mapW, int mapH, int srcW, int srcH) {
        int minX = mapW;
        int minY = mapH;
        int maxX = -1;
        int maxY = -1;

        for (int y = 0; y < mapH; y++) {
            int row = y * mapW;
            for (int x = 0; x < mapW; x++) {
                if ((alpha[row + x] & 0xFF) > 20) {
                    if (x < minX) minX = x;
                    if (x > maxX) maxX = x;
                    if (y < minY) minY = y;
                    if (y > maxY) maxY = y;
                }
            }
        }

        if (maxX < minX || maxY < minY) {
            return new Rect();
        }

        float sx = (float) srcW / (float) mapW;
        float sy = (float) srcH / (float) mapH;
        int left = Math.max(0, (int) Math.floor(minX * sx) - 2);
        int top = Math.max(0, (int) Math.floor(minY * sy) - 2);
        int right = Math.min(srcW, (int) Math.ceil((maxX + 1) * sx) + 2);
        int bottom = Math.min(srcH, (int) Math.ceil((maxY + 1) * sy) + 2);
        return new Rect(left, top, right, bottom);
    }

    /**
     * Extracts the selected subject into a tightly-cropped ARGB_8888 transparent bitmap
     * using row-by-row bilinear mask sampling to avoid allocating a full-res mask bitmap.
     */
    public static Bitmap extractSubjectBitmap(Bitmap source, float[] saliency,
                                              SegmentationOptions options, Rect outBounds) {
        byte[] alpha320 = buildAlphaMask320(saliency, options);
        int srcW = source.getWidth();
        int srcH = source.getHeight();
        Rect bounds = computeBounds(alpha320, MAP_SIZE, MAP_SIZE, srcW, srcH);
        if (bounds.isEmpty()) {
            return null;
        }
        if (outBounds != null) {
            outBounds.set(bounds);
        }

        int outW = bounds.width();
        int outH = bounds.height();
        Bitmap result = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        int[] rowPixels = new int[outW];

        for (int y = 0; y < outH; y++) {
            int srcY = bounds.top + y;
            source.getPixels(rowPixels, 0, outW, bounds.left, srcY, outW, 1);
            float fy = ((srcY + 0.5f) / (float) srcH) * MAP_SIZE - 0.5f;
            for (int x = 0; x < outW; x++) {
                int srcX = bounds.left + x;
                float fx = ((srcX + 0.5f) / (float) srcW) * MAP_SIZE - 0.5f;
                int maskA = sampleBilinear(alpha320, MAP_SIZE, MAP_SIZE, fx, fy);
                int px = rowPixels[x];
                int origA = (px >>> 24) & 0xFF;
                int finalA = (origA * maskA) / 255;
                rowPixels[x] = finalA <= 0 ? 0 : ((finalA << 24) | (px & 0x00FFFFFF));
            }
            result.setPixels(rowPixels, 0, outW, 0, y, outW, 1);
        }
        return result;
    }

    /**
     * Returns a new ARGB_8888 bitmap with the selected subject punched out (transparent),
     * preserving the original source bitmap for non-destructive Undo/Redo.
     */
    public static Bitmap punchOutSubjectBitmap(Bitmap source, float[] saliency, SegmentationOptions options) {
        byte[] alpha320 = buildAlphaMask320(saliency, options);
        int srcW = source.getWidth();
        int srcH = source.getHeight();
        Bitmap result = Bitmap.createBitmap(srcW, srcH, Bitmap.Config.ARGB_8888);
        int[] rowPixels = new int[srcW];

        for (int y = 0; y < srcH; y++) {
            source.getPixels(rowPixels, 0, srcW, 0, y, srcW, 1);
            float fy = ((y + 0.5f) / (float) srcH) * MAP_SIZE - 0.5f;
            for (int x = 0; x < srcW; x++) {
                float fx = ((x + 0.5f) / (float) srcW) * MAP_SIZE - 0.5f;
                int maskA = sampleBilinear(alpha320, MAP_SIZE, MAP_SIZE, fx, fy);
                int px = rowPixels[x];
                int origA = (px >>> 24) & 0xFF;
                int keepA = (origA * (255 - maskA)) / 255;
                rowPixels[x] = keepA <= 0 ? 0 : ((keepA << 24) | (px & 0x00FFFFFF));
            }
            result.setPixels(rowPixels, 0, srcW, 0, y, srcW, 1);
        }
        return result;
    }

    /**
     * Builds a compact 320x320 semi-transparent overlay bitmap highlighting unselected
     * background areas with a subtle dark/blue tint for clear selected-state feedback.
     */
    public static Bitmap buildSelectionTint320(float[] saliency, SegmentationOptions options) {
        byte[] alpha320 = buildAlphaMask320(saliency, options);
        int n = MAP_SIZE * MAP_SIZE;
        int[] pixels = new int[n];
        for (int i = 0; i < n; i++) {
            int fg = alpha320[i] & 0xFF;
            int bgAlpha = ((255 - fg) * 95) / 255; // Subtle ~37% dim on non-selected area
            pixels[i] = Color.argb(bgAlpha, 8, 16, 32);
        }
        return Bitmap.createBitmap(pixels, MAP_SIZE, MAP_SIZE, Bitmap.Config.ARGB_8888);
    }

    private static int sampleBilinear(byte[] map, int w, int h, float fx, float fy) {
        if (fx < 0.0f) fx = 0.0f;
        else if (fx > w - 1.0f) fx = w - 1.0f;
        if (fy < 0.0f) fy = 0.0f;
        else if (fy > h - 1.0f) fy = h - 1.0f;

        int x0 = (int) fx;
        int y0 = (int) fy;
        int x1 = Math.min(w - 1, x0 + 1);
        int y1 = Math.min(h - 1, y0 + 1);
        float dx = fx - x0;
        float dy = fy - y0;

        float a00 = map[y0 * w + x0] & 0xFF;
        float a10 = map[y0 * w + x1] & 0xFF;
        float a01 = map[y1 * w + x0] & 0xFF;
        float a11 = map[y1 * w + x1] & 0xFF;

        float top = a00 + (a10 - a00) * dx;
        float bot = a01 + (a11 - a01) * dx;
        int val = Math.round(top + (bot - top) * dy);
        if (val < 0) return 0;
        if (val > 255) return 255;
        return val;
    }

    /**
     * Generates smooth vector contour paths using Marching Squares on a 160x160 grid
     * scaled to (targetW, targetH) for 60fps marching-ants rendering.
     */
    public static Path traceContourPath(float[] saliency, float threshold, float targetW, float targetH) {
        Path path = new Path();
        if (saliency == null || targetW <= 0 || targetH <= 0) {
            return path;
        }

        int g = CONTOUR_GRID;
        int step = MAP_SIZE / g;
        float[] grid = new float[g * g];
        for (int y = 0; y < g; y++) {
            int sy = y * step;
            for (int x = 0; x < g; x++) {
                grid[y * g + x] = saliency[sy * MAP_SIZE + (x * step)];
            }
        }

        float sx = targetW / (float) (g - 1);
        float sy = targetH / (float) (g - 1);

        for (int y = 0; y < g - 1; y++) {
            int row = y * g;
            int nextRow = (y + 1) * g;
            for (int x = 0; x < g - 1; x++) {
                float v0 = grid[row + x];         // top-left
                float v1 = grid[row + x + 1];     // top-right
                float v2 = grid[nextRow + x + 1]; // bottom-right
                float v3 = grid[nextRow + x];     // bottom-left

                int state = 0;
                if (v0 >= threshold) state |= 8;
                if (v1 >= threshold) state |= 4;
                if (v2 >= threshold) state |= 2;
                if (v3 >= threshold) state |= 1;

                if (state == 0 || state == 15) continue;

                float topX = x + interp(v0, v1, threshold);
                float rightY = y + interp(v1, v2, threshold);
                float botX = x + interp(v3, v2, threshold);
                float leftY = y + interp(v0, v3, threshold);

                switch (state) {
                    case 1:
                    case 14:
                        addSeg(path, x * sx, leftY * sy, botX * sx, (y + 1) * sy);
                        break;
                    case 2:
                    case 13:
                        addSeg(path, botX * sx, (y + 1) * sy, (x + 1) * sx, rightY * sy);
                        break;
                    case 3:
                    case 12:
                        addSeg(path, x * sx, leftY * sy, (x + 1) * sx, rightY * sy);
                        break;
                    case 4:
                    case 11:
                        addSeg(path, topX * sx, y * sy, (x + 1) * sx, rightY * sy);
                        break;
                    case 5:
                        addSeg(path, x * sx, leftY * sy, topX * sx, y * sy);
                        addSeg(path, botX * sx, (y + 1) * sy, (x + 1) * sx, rightY * sy);
                        break;
                    case 6:
                    case 9:
                        addSeg(path, topX * sx, y * sy, botX * sx, (y + 1) * sy);
                        break;
                    case 7:
                    case 8:
                        addSeg(path, x * sx, leftY * sy, topX * sx, y * sy);
                        break;
                    case 10:
                        addSeg(path, topX * sx, y * sy, (x + 1) * sx, rightY * sy);
                        addSeg(path, x * sx, leftY * sy, botX * sx, (y + 1) * sy);
                        break;
                }
            }
        }
        return path;
    }

    private static float interp(float a, float b, float t) {
        float d = b - a;
        if (Math.abs(d) < 1e-5f) return 0.5f;
        float r = (t - a) / d;
        if (r < 0.0f) return 0.0f;
        if (r > 1.0f) return 1.0f;
        return r;
    }

    private static void addSeg(Path path, float x1, float y1, float x2, float y2) {
        path.moveTo(x1, y1);
        path.lineTo(x2, y2);
    }
}
