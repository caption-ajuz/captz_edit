package com.imaginstudio.imagetools.pixellab.segmentation;

import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.view.View;
import android.view.animation.LinearInterpolator;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

/**
 * Renders an animated Photoshop-style "marching ants" selection outline and a subtle
 * non-selected dimming tint over either a specific ShapeComponent or the background canvas.
 */
public class SelectionOverlayView extends View {
    private final Paint darkStrokePaint;
    private final Paint antsStrokePaint;
    private final Paint tintPaint;
    private final Matrix drawMatrix = new Matrix();
    private final RectF targetBounds = new RectF();

    private Path contourPath;
    private Bitmap tintBitmap;
    private ValueAnimator antsAnimator;
    private float dashPhase = 0.0f;
    private final float dashLength;
    private float targetRotation = 0.0f;
    private float targetPivotX = 0.0f;
    private float targetPivotY = 0.0f;
    private boolean hasTransform = false;

    public SelectionOverlayView(Context context) {
        super(context);
        this.dashLength = Math.max(6.0f, commonFuncs.dpToPxInt(5));

        this.darkStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        this.darkStrokePaint.setStyle(Paint.Style.STROKE);
        this.darkStrokePaint.setStrokeWidth(Math.max(2.0f, commonFuncs.dpToPxInt(2)));
        this.darkStrokePaint.setColor(0xCC000000);
        this.darkStrokePaint.setStrokeJoin(Paint.Join.ROUND);
        this.darkStrokePaint.setStrokeCap(Paint.Cap.ROUND);

        this.antsStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        this.antsStrokePaint.setStyle(Paint.Style.STROKE);
        this.antsStrokePaint.setStrokeWidth(Math.max(2.0f, commonFuncs.dpToPxInt(2)));
        this.antsStrokePaint.setColor(0xFFFFFFFF);
        this.antsStrokePaint.setStrokeJoin(Paint.Join.ROUND);
        this.antsStrokePaint.setStrokeCap(Paint.Cap.ROUND);

        this.tintPaint = new Paint(Paint.FILTER_BITMAP_FLAG);

        setWillNotDraw(false);
        setVisibility(GONE);
    }

    public void showSelection(SegmentationResult result, SegmentationOptions options,
                              float left, float top, float width, float height,
                              float rotation, float pivotX, float pivotY) {
        clearGraphicsOnly();
        if (result == null || width <= 0 || height <= 0) {
            hide();
            return;
        }

        this.targetBounds.set(left, top, left + width, top + height);
        this.targetRotation = rotation;
        this.targetPivotX = left + pivotX;
        this.targetPivotY = top + pivotY;
        this.hasTransform = Math.abs(rotation) > 0.01f;

        float threshold = options != null ? options.threshold : 0.42f;
        this.contourPath = MaskRefiner.traceContourPath(result.saliencyMap, threshold, width, height);
        this.tintBitmap = MaskRefiner.buildSelectionTint320(result.saliencyMap, options);

        setVisibility(VISIBLE);
        startAnimation();
        invalidate();
    }

    public void updateRefinement(SegmentationResult result, SegmentationOptions options) {
        if (result == null || getVisibility() != VISIBLE) {
            return;
        }
        if (this.tintBitmap != null && !this.tintBitmap.isRecycled()) {
            this.tintBitmap.recycle();
        }
        this.tintBitmap = MaskRefiner.buildSelectionTint320(result.saliencyMap, options);
        float threshold = options != null ? options.threshold : 0.42f;
        this.contourPath = MaskRefiner.traceContourPath(
                result.saliencyMap, threshold, this.targetBounds.width(), this.targetBounds.height());
        invalidate();
    }

    public void hide() {
        stopAnimation();
        clearGraphicsOnly();
        setVisibility(GONE);
    }

    private void clearGraphicsOnly() {
        this.contourPath = null;
        if (this.tintBitmap != null && !this.tintBitmap.isRecycled()) {
            this.tintBitmap.recycle();
        }
        this.tintBitmap = null;
    }

    private void startAnimation() {
        stopAnimation();
        this.antsAnimator = ValueAnimator.ofFloat(0.0f, this.dashLength * 2.0f);
        this.antsAnimator.setDuration(650L);
        this.antsAnimator.setRepeatCount(ValueAnimator.INFINITE);
        this.antsAnimator.setInterpolator(new LinearInterpolator());
        this.antsAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            @Override
            public void onAnimationUpdate(ValueAnimator animation) {
                SelectionOverlayView.this.dashPhase = (Float) animation.getAnimatedValue();
                SelectionOverlayView.this.invalidate();
            }
        });
        this.antsAnimator.start();
    }

    private void stopAnimation() {
        if (this.antsAnimator != null) {
            this.antsAnimator.cancel();
            this.antsAnimator = null;
        }
    }

    @Override
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        stopAnimation();
        clearGraphicsOnly();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (getVisibility() != VISIBLE) {
            return;
        }

        canvas.save();
        if (this.hasTransform) {
            canvas.rotate(this.targetRotation, this.targetPivotX, this.targetPivotY);
        }

        if (this.tintBitmap != null && !this.tintBitmap.isRecycled()) {
            this.drawMatrix.reset();
            this.drawMatrix.postScale(
                    this.targetBounds.width() / (float) this.tintBitmap.getWidth(),
                    this.targetBounds.height() / (float) this.tintBitmap.getHeight());
            this.drawMatrix.postTranslate(this.targetBounds.left, this.targetBounds.top);
            canvas.drawBitmap(this.tintBitmap, this.drawMatrix, this.tintPaint);
        }

        if (this.contourPath != null && !this.contourPath.isEmpty()) {
            canvas.translate(this.targetBounds.left, this.targetBounds.top);
            canvas.drawPath(this.contourPath, this.darkStrokePaint);
            this.antsStrokePaint.setPathEffect(
                    new DashPathEffect(new float[]{this.dashLength, this.dashLength}, -this.dashPhase));
            canvas.drawPath(this.contourPath, this.antsStrokePaint);
        }

        canvas.restore();
    }
}
