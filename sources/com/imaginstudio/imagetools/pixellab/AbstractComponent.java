package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public abstract class AbstractComponent extends View {
    static final int[] snapNear = {0, 90, 180, -180, -90};
    public boolean isClipped = false;
    public String groupId = null;
    public boolean shadowOnlyForClip = false;
    public boolean suppressSelectionOverlay = false;
    public boolean suppressShadowForClip = false;
    protected OnHandleResize resizeListener;
    protected OnHandleRotate rotationListener;

    public interface OnHandleResize {
        void resized();
    }

    public interface OnHandleRotate {
        void rotated(int i);
    }

    public AbstractComponent(Context context) {
        super(context);
    }

    public abstract boolean OnCustomTouchEvent(CustomMotionEvent customMotionEvent);

    public void clearListeners() {
        this.resizeListener = null;
        this.rotationListener = null;
    }

    public void drawSelectionOverlay(android.graphics.Canvas canvas) {
    }

    public String getGroupId() {
        return this.groupId;
    }

    public void getLocalRenderBounds(android.graphics.RectF rectF, boolean includeOuterShadow) {
        rectF.set(0.0f, 0.0f, getWidth(), getHeight());
    }

    public boolean hasOuterShadowForClip() {
        return false;
    }

    public boolean isClipped() {
        return this.isClipped;
    }

    public boolean isLayerHidden() {
        return false;
    }

    public boolean isLayerLocked() {
        return false;
    }

    public boolean isHandleHit(CustomMotionEvent customMotionEvent) {
        return false;
    }

    public boolean isOpaqueAtLocalPoint(float relX, float relY) {
        return true;
    }

    public boolean isOpaqueAtCanvasPoint(float canvasX, float canvasY) {
        float[] pt = new float[2];
        CustomMotionEvent.transformPointToLocal(canvasX, canvasY, this, pt);
        return isOpaqueAtLocalPoint(pt[0], pt[1]);
    }

    public void setClipped(boolean z) {
        if (this.isClipped != z) {
            this.isClipped = z;
            invalidate();
            if (getParent() instanceof View) {
                ((View) getParent()).invalidate();
            }
        }
    }

    public void setGroupId(String str) {
        this.groupId = (str != null && !str.isEmpty()) ? str : null;
    }

    public void setResizeListener(OnHandleResize onHandleResize) {
        this.resizeListener = onHandleResize;
    }

    public void setRotationListener(OnHandleRotate onHandleRotate) {
        this.rotationListener = onHandleRotate;
    }

    protected int snapAngle(int i) {
        for (int i2 : snapNear) {
            if (Math.abs(i - i2) <= 3) {
                return i2;
            }
        }
        return i;
    }
}
