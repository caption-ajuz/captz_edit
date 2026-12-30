package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.graphics.Path;
import android.graphics.Point;
import android.graphics.RectF;

/* JADX INFO: loaded from: classes.dex */
public class BoundedShape {
    public ShapeLabel currShapeLabel;
    Path currentPath;
    boolean isPreview;
    public int rect_roundedCorners = 0;
    public int aspectX = 1;
    public int aspectY = 1;
    public handlesToggle activeHandles = new handlesToggle();

    public enum ShapeLabel {
        rect,
        oval,
        arc,
        arrow,
        tri1,
        tri2,
        star,
        heart,
        lightning,
        diamond,
        pent,
        hex,
        bubble1,
        bubble2,
        bubble3,
        darrow,
        varrow,
        oct,
        exit,
        post,
        cpost,
        drop
    }

    class handlesToggle {
        boolean active_00 = true;
        boolean active_10 = true;
        boolean active_11 = true;
        boolean active_01 = true;
        boolean active_H0 = true;
        boolean active_1H = true;
        boolean active_H1 = true;
        boolean active_0H = true;

        handlesToggle() {
        }

        public void applyPreset1() {
            this.active_11 = true;
            this.active_0H = true;
            this.active_H0 = true;
            this.active_01 = false;
            this.active_10 = false;
            this.active_00 = false;
            this.active_H1 = false;
            this.active_1H = false;
        }

        void toggleAll(boolean z) {
            this.active_01 = z;
            this.active_11 = z;
            this.active_10 = z;
            this.active_00 = z;
            this.active_0H = z;
            this.active_H1 = z;
            this.active_1H = z;
            this.active_H0 = z;
        }

        void toggleMain(boolean z) {
            this.active_01 = z;
            this.active_11 = z;
            this.active_10 = z;
            this.active_00 = z;
        }

        void toggleSecondary(boolean z) {
            this.active_0H = z;
            this.active_H1 = z;
            this.active_1H = z;
            this.active_H0 = z;
        }
    }

    public BoundedShape(ShapeLabel shapeLabel, boolean z) {
        this.currShapeLabel = ShapeLabel.rect;
        this.isPreview = false;
        this.currShapeLabel = shapeLabel;
        this.isPreview = z;
        setAspect();
        setHandles();
        this.currentPath = new Path();
    }

    private void addPointsToPath(float[] fArr, float[] fArr2, float f, float f2) {
        addPointsToPath(fArr, fArr2, f, f2, true);
    }

    private void addPointsToPath(float[] fArr, float[] fArr2, float f, float f2, boolean z) {
        int iMin = Math.min(fArr.length, fArr2.length);
        if (iMin > 1) {
            for (int i = 0; i < iMin; i++) {
                if (i == 0) {
                    this.currentPath.moveTo(fArr[i] * f, fArr2[i] * f2);
                } else {
                    this.currentPath.lineTo(fArr[i] * f, fArr2[i] * f2);
                }
            }
            if (z) {
                this.currentPath.close();
            }
        }
    }

    private void setAspect() {
        this.aspectX = 1;
        this.aspectY = 1;
        switch (this.currShapeLabel) {
            case arrow:
            case darrow:
                this.aspectX = 26;
                this.aspectY = 5;
                break;
            case varrow:
                this.aspectX = 5;
                this.aspectY = 26;
                break;
            case bubble1:
                this.aspectX = 9;
                this.aspectY = 7;
                break;
            case bubble2:
                this.aspectX = 19;
                this.aspectY = 17;
                break;
            case post:
            case cpost:
                this.aspectX = 3;
                this.aspectY = 1;
                break;
            case arc:
                this.aspectX = 2;
                this.aspectY = 1;
                break;
        }
    }

    private void setHandles() {
        int i = AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel[this.currShapeLabel.ordinal()];
        if (i != 1 && i != 2 && i != 3) {
            switch (i) {
                case 8:
                case 9:
                case 10:
                case 11:
                case 12:
                    handlesToggle handlestoggle = this.activeHandles;
                    handlestoggle.active_00 = false;
                    handlestoggle.active_01 = false;
                    handlestoggle.active_10 = false;
                    break;
                default:
                    this.activeHandles.applyPreset1();
                    break;
            }
        } else {
            this.activeHandles.toggleAll(false);
            handlesToggle handlestoggle2 = this.activeHandles;
            handlestoggle2.active_1H = true;
            handlestoggle2.active_H1 = true;
        }
    }

    public RectF getInitialArea(int i, int i2, boolean z) {
        if (i == 0 || i2 == 0) {
            i = 1;
            i2 = 1;
        }
        float fMin = Math.min(i / this.aspectX, i2 / this.aspectY);
        RectF rectF = new RectF(0.0f, 0.0f, this.aspectX * fMin, this.aspectY * fMin);
        if (z) {
            rectF.right /= 2.0f;
            rectF.bottom /= 2.0f;
        }
        Point point = new Point(i / 2, i2 / 2);
        rectF.offset(point.x - rectF.centerX(), point.y - rectF.centerY());
        return rectF;
    }

    public Path getPath(RectF rectF) {
        RectF rectF2;
        this.currentPath.reset();
        if (this.isPreview) {
            float fMin = Math.min(rectF.width() / this.aspectX, rectF.height() / this.aspectY);
            RectF rectF3 = new RectF(0.0f, 0.0f, this.aspectX * fMin, fMin * this.aspectY);
            rectF3.offset(rectF.centerX() - rectF3.centerX(), rectF.centerY() - rectF3.centerY());
            rectF2 = rectF3;
        } else {
            rectF2 = rectF;
        }
        float fWidth = rectF2.width();
        float fHeight = rectF2.height();
        boolean z = false;
        switch (this.currShapeLabel) {
            case arrow:
                float fMax = Math.max(fWidth - fHeight, fWidth / 2.0f);
                float f = fHeight * 0.25f;
                this.currentPath.moveTo(0.0f, f);
                this.currentPath.lineTo(fMax, f);
                this.currentPath.lineTo(fMax, 0.0f);
                this.currentPath.lineTo(fWidth, fHeight * 0.5f);
                this.currentPath.lineTo(fMax, fHeight);
                float f2 = fHeight * 0.75f;
                this.currentPath.lineTo(fMax, f2);
                this.currentPath.lineTo(0.0f, f2);
                this.currentPath.close();
                z = true;
                break;
            case darrow:
                float fMin2 = Math.min(fHeight, 0.375f * fWidth);
                float f3 = fHeight * 0.5f;
                this.currentPath.moveTo(0.0f, f3);
                this.currentPath.lineTo(fMin2, 0.0f);
                float f4 = fHeight * 0.25f;
                this.currentPath.lineTo(fMin2, f4);
                float f5 = fWidth - fMin2;
                this.currentPath.lineTo(f5, f4);
                this.currentPath.lineTo(f5, 0.0f);
                this.currentPath.lineTo(fWidth, f3);
                this.currentPath.lineTo(f5, fHeight);
                float f6 = fHeight * 0.75f;
                this.currentPath.lineTo(f5, f6);
                this.currentPath.lineTo(fMin2, f6);
                this.currentPath.lineTo(fMin2, fHeight);
                this.currentPath.close();
                z = true;
                break;
            case varrow:
                float fMax2 = Math.max(fHeight - fWidth, fHeight / 2.0f);
                float f7 = 0.25f * fWidth;
                this.currentPath.moveTo(f7, 0.0f);
                this.currentPath.lineTo(f7, fMax2);
                this.currentPath.lineTo(0.0f, fMax2);
                this.currentPath.lineTo(fWidth * 0.5f, fHeight);
                this.currentPath.lineTo(fWidth, fMax2);
                float f8 = fWidth * 0.75f;
                this.currentPath.lineTo(f8, fMax2);
                this.currentPath.lineTo(f8, 0.0f);
                this.currentPath.close();
                z = true;
                break;
            case bubble1:
                addPointsToPath(new float[]{0.0f, 1.0f, 1.0f, 0.41f, 0.13f, 0.17f, 0.0f}, new float[]{0.0f, 0.0f, 0.8f, 0.8f, 1.0f, 0.8f, 0.8f}, fWidth, fHeight);
                z = true;
                break;
            case bubble2:
                float f9 = 0.1f * fWidth;
                float f10 = 0.8f * fHeight;
                this.currentPath.moveTo(f9, f10);
                float f11 = 0.67f * fHeight;
                this.currentPath.cubicTo(f9, fHeight * 0.73f, fWidth * 0.05f, f11, fWidth * 0.03f, fHeight * 0.6f);
                float f12 = fHeight * 0.47f;
                float f13 = fWidth * 0.02f;
                this.currentPath.cubicTo(fWidth * (-0.02f), f12, f13, fHeight * 0.3f, fWidth * 0.08f, fHeight * 0.21f);
                float f14 = fWidth * 0.23f;
                this.currentPath.cubicTo(f14, fHeight * 0.0f, fWidth * 0.56f, fHeight * (-0.04f), fWidth * 0.73f, fHeight * 0.05f);
                float f15 = fWidth * 1.0f;
                this.currentPath.cubicTo(fWidth * 0.88f, fHeight * 0.12f, f15, fHeight * 0.27f, f15, f12);
                this.currentPath.cubicTo(f15, f11, fWidth * 0.86f, fHeight * 0.83f, fWidth * 0.69f, fHeight * 0.89f);
                this.currentPath.cubicTo(fWidth * 0.51f, fHeight * 0.95f, fWidth * 0.34f, fHeight * 0.9f, f14, fHeight * 0.92f);
                this.currentPath.cubicTo(fWidth * 0.14f, fHeight * 0.93f, fWidth * 0.09f, fHeight * 0.97f, f13, fHeight * 0.99f);
                this.currentPath.cubicTo(fWidth * 0.04f, fHeight * 0.94f, f9, fHeight * 0.86f, f9, f10);
                z = true;
                break;
            case post:
                float fMin3 = 1.0f - Math.min(fHeight / (2.0f * fWidth), 0.375f);
                addPointsToPath(new float[]{0.0f, fMin3, 1.0f, fMin3, 0.0f}, new float[]{0.0f, 0.0f, 0.5f, 1.0f, 1.0f}, fWidth, fHeight);
                z = true;
                break;
            case cpost:
                float fMin4 = Math.min(fHeight / (fWidth * 2.0f), 0.375f);
                float f16 = 1.0f - fMin4;
                addPointsToPath(new float[]{fMin4, f16, 1.0f, f16, fMin4}, new float[]{0.0f, 0.0f, 0.5f, 1.0f, 1.0f}, fWidth, fHeight, false);
                this.currentPath.addArc(new RectF(0.0f, 0.0f, fMin4 * 2.0f * fWidth, fHeight), 90.0f, 180.0f);
                this.currentPath.close();
                z = true;
                break;
            case arc:
                this.currentPath.addArc(new RectF(rectF2.left, rectF2.top, rectF2.right, rectF2.top + (rectF2.height() * 2.0f)), 180.0f, 180.0f);
                break;
            case tri1:
                this.currentPath.moveTo(fWidth * 0.5f, 0.0f);
                this.currentPath.lineTo(fWidth, fHeight);
                this.currentPath.lineTo(0.0f, fHeight);
                this.currentPath.close();
                z = true;
                break;
            case tri2:
                this.currentPath.moveTo(0.0f, 0.0f);
                this.currentPath.lineTo(0.0f, fHeight);
                this.currentPath.lineTo(fWidth, fHeight);
                this.currentPath.close();
                z = true;
                break;
            case oval:
                this.currentPath.addOval(rectF2, Path.Direction.CW);
                break;
            case rect:
                float fMax3 = Math.max(rectF2.width(), rectF2.height()) * (this.rect_roundedCorners / 100.0f) * 0.5f;
                this.currentPath.addRoundRect(rectF2, fMax3, fMax3, Path.Direction.CW);
                break;
            case star:
                addPointsToPath(new float[]{0.5f, 0.61f, 1.0f, 0.7f, 0.8f, 0.5f, 0.2f, 0.3f, 0.0f, 0.39f}, new float[]{0.0f, 0.38f, 0.38f, 0.61f, 1.0f, 0.76f, 1.0f, 0.61f, 0.38f, 0.38f}, fWidth, fHeight);
                z = true;
                break;
            case heart:
                float f17 = fWidth * 0.5f;
                this.currentPath.moveTo(f17, fHeight);
                float f18 = fWidth * 0.75f;
                float f19 = 0.875f * fHeight;
                this.currentPath.cubicTo(f18, f19, fWidth * 1.3199999f, 0.0f, f18, 0.0f);
                float f20 = 0.1f * fHeight;
                this.currentPath.cubicTo(fWidth * 0.625f, 0.0f, f17, f20, f17, fHeight * 0.2f);
                float f21 = fWidth * 0.25f;
                this.currentPath.cubicTo(f17, f20, fWidth * 0.375f, 0.0f, f21, 0.0f);
                this.currentPath.cubicTo(fWidth * (-0.32f), 0.0f, f21, f19, f17, fHeight);
                this.currentPath.close();
                z = true;
                break;
            case lightning:
                addPointsToPath(new float[]{0.0f, 0.39f, 0.58f, 0.52f, 0.76f, 0.67f, 1.0f, 0.48f, 0.57f, 0.24f, 0.37f, 0.0f}, new float[]{0.18f, 0.0f, 0.28f, 0.32f, 0.55f, 0.6f, 1.0f, 0.69f, 0.65f, 0.45f, 0.39f, 0.18f}, fWidth, fHeight);
                z = true;
                break;
            case diamond:
                addPointsToPath(new float[]{0.5f, 1.0f, 0.5f, 0.0f}, new float[]{0.0f, 0.5f, 1.0f, 0.5f}, fWidth, fHeight);
                z = true;
                break;
            case pent:
                addPointsToPath(new float[]{0.5f, 1.0f, 0.8f, 0.2f, 0.0f}, new float[]{0.0f, 0.38f, 1.0f, 1.0f, 0.38f}, fWidth, fHeight);
                z = true;
                break;
            case hex:
                addPointsToPath(new float[]{0.25f, 0.75f, 1.0f, 0.75f, 0.25f, 0.0f}, new float[]{0.0f, 0.0f, 0.5f, 1.0f, 1.0f, 0.5f}, fWidth, fHeight);
                z = true;
                break;
            case bubble3:
                this.currentPath.addOval(new RectF(0.0f, 0.0f, fWidth, 0.66f * fHeight), Path.Direction.CW);
                this.currentPath.addCircle(0.75f * fWidth, 0.8f * fHeight, 0.09f * fWidth, Path.Direction.CW);
                this.currentPath.addCircle(fWidth * 0.92f, fHeight * 0.92f, fWidth * 0.051f, Path.Direction.CW);
                z = true;
                break;
            case oct:
                addPointsToPath(new float[]{0.3f, 0.7f, 1.0f, 1.0f, 0.7f, 0.3f, 0.0f, 0.0f}, new float[]{0.0f, 0.0f, 0.3f, 0.7f, 1.0f, 1.0f, 0.7f, 0.3f}, fWidth, fHeight);
                z = true;
                break;
            case exit:
                addPointsToPath(new float[]{0.1f, 0.5f, 0.9f, 1.0f, 0.6f, 1.0f, 0.9f, 0.5f, 0.1f, 0.0f, 0.4f, 0.0f}, new float[]{0.0f, 0.4f, 0.0f, 0.1f, 0.5f, 0.9f, 1.0f, 0.6f, 1.0f, 0.9f, 0.5f, 0.1f}, fWidth, fHeight);
                z = true;
                break;
            case drop:
                addPointsToPath(new float[]{1.0f, 1.0f, 0.5f}, new float[]{0.0f, 0.5f, 0.0f}, fWidth, fHeight, false);
                this.currentPath.addOval(new RectF(0.0f, 0.0f, fWidth, fHeight), Path.Direction.CW);
                this.currentPath.close();
                z = true;
                break;
            default:
                this.currentPath.addRect(rectF2, Path.Direction.CW);
                break;
        }
        if (z) {
            this.currentPath.offset(rectF2.left, rectF2.top);
        }
        return this.currentPath;
    }

    public void setShape(ShapeLabel shapeLabel) {
        this.currShapeLabel = shapeLabel;
        setAspect();
        this.activeHandles.toggleAll(true);
        setHandles();
        this.currentPath.reset();
    }
}
