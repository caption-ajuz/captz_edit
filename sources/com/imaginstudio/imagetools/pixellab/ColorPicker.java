package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ComposeShader;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.support.v4.view.ViewCompat;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class ColorPicker extends View {
    private int alphaVal;
    private float[] colorHSV;
    private Paint colorPointerPaint;
    private int colorPointerRad;
    private Bitmap colorWheelBitmap;
    private Paint colorWheelPaint;
    private int colorWheelRadius;
    ColorChangedListener mColorChangedListener;
    private int padding;

    public interface ColorChangedListener {
        void colorChange();
    }

    public ColorPicker(Context context) {
        super(context);
        this.padding = dpToPixels(10);
        this.colorPointerRad = dpToPixels(5);
        this.colorHSV = new float[]{0.0f, 0.0f, 1.0f};
        this.alphaVal = 255;
        init();
    }

    public ColorPicker(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.padding = dpToPixels(10);
        this.colorPointerRad = dpToPixels(5);
        this.colorHSV = new float[]{0.0f, 0.0f, 1.0f};
        this.alphaVal = 255;
        init();
    }

    public ColorPicker(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.padding = dpToPixels(10);
        this.colorPointerRad = dpToPixels(5);
        this.colorHSV = new float[]{0.0f, 0.0f, 1.0f};
        this.alphaVal = 255;
        init();
    }

    private Bitmap createColorWheelBitmap(int i) {
        if (i < 1) {
            return Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(i, i, Bitmap.Config.ARGB_8888);
        int[] iArr = new int[13];
        float[] fArr = {0.0f, 1.0f, 1.0f};
        for (int i2 = 0; i2 < iArr.length; i2++) {
            fArr[0] = ((i2 * 30) + 180) % 360;
            iArr[i2] = Color.HSVToColor(fArr);
        }
        iArr[12] = iArr[0];
        float f = i / 2;
        this.colorWheelPaint.setShader(new ComposeShader(new SweepGradient(f, f, iArr, (float[]) null), new RadialGradient(f, f, this.colorWheelRadius, -1, ViewCompat.MEASURED_SIZE_MASK, Shader.TileMode.CLAMP), PorterDuff.Mode.SRC_OVER));
        new Canvas(bitmapCreateBitmap).drawCircle(f, f, this.colorWheelRadius, this.colorWheelPaint);
        return bitmapCreateBitmap;
    }

    private void init() {
        this.colorPointerPaint = new Paint(1);
        this.colorPointerPaint.setDither(true);
        this.colorPointerPaint.setStyle(Paint.Style.STROKE);
        this.colorPointerPaint.setStrokeWidth(dpToPixels(2));
        this.colorPointerPaint.setARGB(128, 0, 0, 0);
        this.colorWheelPaint = new Paint();
        this.colorWheelPaint.setAntiAlias(true);
        this.colorWheelPaint.setDither(true);
        this.colorWheelPaint.setFilterBitmap(true);
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    public int getAlphaVal() {
        return this.alphaVal;
    }

    public int getColor() {
        return Color.HSVToColor(this.alphaVal, this.colorHSV);
    }

    public float[] getColorHSV() {
        return this.colorHSV;
    }

    public float getSaturation() {
        return this.colorHSV[1];
    }

    public float getValue() {
        return this.colorHSV[2];
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        if (this.colorWheelBitmap.getWidth() < 4) {
            return;
        }
        float width = getWidth() / 2.0f;
        float height = getHeight() / 2.0f;
        Bitmap bitmap = this.colorWheelBitmap;
        int i = this.colorWheelRadius;
        canvas.drawBitmap(bitmap, width - i, height - i, this.colorWheelPaint);
        canvas.drawCircle(width, height, this.colorWheelRadius, this.colorPointerPaint);
        double radians = (float) Math.toRadians(this.colorHSV[0]);
        double d = -Math.cos(radians);
        double d2 = this.colorHSV[1];
        Double.isNaN(d2);
        double d3 = d * d2;
        double d4 = this.colorWheelRadius;
        Double.isNaN(d4);
        double d5 = width;
        Double.isNaN(d5);
        float f = (float) ((d3 * d4) + d5);
        double d6 = -Math.sin(radians);
        double d7 = this.colorHSV[1];
        Double.isNaN(d7);
        double d8 = d6 * d7;
        double d9 = this.colorWheelRadius;
        Double.isNaN(d9);
        double d10 = height;
        Double.isNaN(d10);
        canvas.drawCircle(f, (float) ((d8 * d9) + d10), this.colorPointerRad, this.colorPointerPaint);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int iMin = Math.min(View.MeasureSpec.getSize(i), View.MeasureSpec.getSize(i2));
        setMeasuredDimension(iMin, iMin);
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        this.colorWheelRadius = (i / 2) - this.padding;
        this.colorWheelBitmap = createColorWheelBitmap(this.colorWheelRadius * 2);
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        if (action != 0 && action != 2) {
            return super.onTouchEvent(motionEvent);
        }
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        float width = x - (getWidth() / 2);
        float height = y - (getHeight() / 2);
        double dSqrt = Math.sqrt((width * width) + (height * height));
        if (dSqrt <= this.colorWheelRadius) {
            this.colorHSV[0] = (float) (Math.toDegrees(Math.atan2(height, width)) + 180.0d);
            float[] fArr = this.colorHSV;
            double d = this.colorWheelRadius;
            Double.isNaN(d);
            fArr[1] = Math.max(0.0f, Math.min(1.0f, (float) (dSqrt / d)));
            ColorChangedListener colorChangedListener = this.mColorChangedListener;
            if (colorChangedListener != null) {
                colorChangedListener.colorChange();
            }
            invalidate();
        }
        return true;
    }

    public void setAlphaVal(int i) {
        this.alphaVal = i;
        ColorChangedListener colorChangedListener = this.mColorChangedListener;
        if (colorChangedListener != null) {
            colorChangedListener.colorChange();
        }
        invalidate();
    }

    public void setBlue(int i) {
        int color = getColor();
        setColor(Color.rgb(Color.red(color), Color.green(color), i));
    }

    public void setColor(int i) {
        setColor(i, this.alphaVal);
    }

    public void setColor(int i, int i2) {
        Color.colorToHSV(i, this.colorHSV);
        setAlphaVal(i2);
        ColorChangedListener colorChangedListener = this.mColorChangedListener;
        if (colorChangedListener != null) {
            colorChangedListener.colorChange();
        }
        invalidate();
    }

    public void setGreen(int i) {
        int color = getColor();
        setColor(Color.rgb(Color.red(color), i, Color.blue(color)));
    }

    public void setOnColorChangedListener(ColorChangedListener colorChangedListener) {
        this.mColorChangedListener = colorChangedListener;
    }

    public void setRed(int i) {
        int color = getColor();
        setColor(Color.rgb(i, Color.green(color), Color.blue(color)));
    }

    public void setSaturation(float f) {
        this.colorHSV[1] = f;
        ColorChangedListener colorChangedListener = this.mColorChangedListener;
        if (colorChangedListener != null) {
            colorChangedListener.colorChange();
        }
        invalidate();
    }

    public void setValue(float f) {
        this.colorHSV[2] = f;
        ColorChangedListener colorChangedListener = this.mColorChangedListener;
        if (colorChangedListener != null) {
            colorChangedListener.colorChange();
        }
        invalidate();
    }
}
