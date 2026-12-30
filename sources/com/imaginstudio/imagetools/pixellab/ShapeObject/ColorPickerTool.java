package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.RectF;
import android.graphics.Region;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class ColorPickerTool extends View {
    int currPickedColor;
    Paint drawingPaint;
    int handleRad;
    int margin;
    Point pickedColorCoordinates;
    int previewRad;
    RectF shapeArea;
    ShapeComponent shapeReference;

    public ColorPickerTool(Context context) {
        super(context);
        this.pickedColorCoordinates = new Point(0, 0);
        this.handleRad = dpToPixels(10);
        this.previewRad = dpToPixels(25);
        this.margin = dpToPixels(10);
        this.currPickedColor = -1;
        this.drawingPaint = new Paint(1);
        setLayerType(1, null);
    }

    Point clipPointToShapeArea(float f, float f2) {
        RectF rectF = this.shapeArea;
        return rectF == null ? new Point(0, 0) : new Point((int) Math.max(rectF.left, Math.min(this.shapeArea.left + this.shapeArea.width(), f)), (int) Math.max(this.shapeArea.top, Math.min(this.shapeArea.top + this.shapeArea.height(), f2)));
    }

    public void disable() {
        this.shapeArea = null;
        setVisibility(8);
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent != null) {
            shapeComponent.restoreRotations();
        }
        this.shapeReference = null;
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    boolean drawToBottom() {
        return ((this.pickedColorCoordinates.y - this.handleRad) - this.margin) - (this.previewRad * 2) < 0;
    }

    public void enable(RectF rectF, ShapeComponent shapeComponent) {
        this.shapeArea = new RectF();
        this.shapeArea.set(rectF);
        this.shapeReference = shapeComponent;
        this.pickedColorCoordinates.set((int) rectF.centerX(), (int) rectF.centerY());
        this.currPickedColor = getPixelColor(this.pickedColorCoordinates.x, this.pickedColorCoordinates.y);
        setVisibility(0);
        ShapeComponent shapeComponent2 = this.shapeReference;
        if (shapeComponent2 != null) {
            shapeComponent2.tempDisableRotations(true, true, true);
        }
    }

    public int getPickedColor() {
        return this.currPickedColor;
    }

    int getPixelColor(int i, int i2) {
        RectF rectF;
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent == null || (rectF = this.shapeArea) == null) {
            return 0;
        }
        return shapeComponent.getColorAt(i - ((int) rectF.left), i2 - ((int) this.shapeArea.top));
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.save();
        Paint paint = new Paint();
        paint.setColor(-1);
        paint.setAlpha(100);
        canvas.clipRect(this.shapeArea, Region.Op.DIFFERENCE);
        canvas.drawRect(0.0f, 0.0f, getWidth(), getHeight(), paint);
        canvas.restore();
        this.drawingPaint.setDither(true);
        if (this.shapeReference != null) {
            this.drawingPaint.setColor(Color.argb(150, 0, 0, 0));
            canvas.drawPoint(this.pickedColorCoordinates.x, this.pickedColorCoordinates.y, this.drawingPaint);
            this.drawingPaint.setStyle(Paint.Style.STROKE);
            this.drawingPaint.setStrokeWidth(dpToPixels(3));
            canvas.drawCircle(this.pickedColorCoordinates.x, this.pickedColorCoordinates.y, this.handleRad, this.drawingPaint);
            this.drawingPaint.setColor(Color.argb(150, 255, 255, 255));
            this.drawingPaint.setStrokeWidth(dpToPixels(2));
            canvas.drawCircle(this.pickedColorCoordinates.x, this.pickedColorCoordinates.y, this.handleRad, this.drawingPaint);
            this.drawingPaint.setStyle(Paint.Style.FILL);
            this.drawingPaint.setColor(Color.argb(100, 255, 255, 255));
            canvas.drawCircle(this.pickedColorCoordinates.x, this.pickedColorCoordinates.y, this.handleRad, this.drawingPaint);
            if (drawToBottom()) {
                this.drawingPaint.setStyle(Paint.Style.STROKE);
                this.drawingPaint.setColor(Color.argb(100, 0, 0, 0));
                this.drawingPaint.setStrokeWidth(dpToPixels(5));
                float f = this.pickedColorCoordinates.x;
                int i = this.pickedColorCoordinates.y + this.handleRad + this.margin;
                int i2 = this.previewRad;
                canvas.drawCircle(f, i + i2, i2, this.drawingPaint);
                this.drawingPaint.setColor(Color.argb(150, 255, 255, 255));
                this.drawingPaint.setStrokeWidth(dpToPixels(2));
                float f2 = this.pickedColorCoordinates.x;
                int i3 = this.pickedColorCoordinates.y + this.handleRad + this.margin;
                int i4 = this.previewRad;
                canvas.drawCircle(f2, i3 + i4, i4, this.drawingPaint);
                this.drawingPaint.setStyle(Paint.Style.FILL);
                this.drawingPaint.setColor(this.currPickedColor);
                float f3 = this.pickedColorCoordinates.x;
                int i5 = this.pickedColorCoordinates.y + this.handleRad + this.margin;
                int i6 = this.previewRad;
                canvas.drawCircle(f3, i5 + i6, i6, this.drawingPaint);
                return;
            }
            this.drawingPaint.setColor(Color.argb(100, 0, 0, 0));
            this.drawingPaint.setStyle(Paint.Style.STROKE);
            this.drawingPaint.setStrokeWidth(dpToPixels(5));
            float f4 = this.pickedColorCoordinates.x;
            int i7 = (this.pickedColorCoordinates.y - this.handleRad) - this.margin;
            int i8 = this.previewRad;
            canvas.drawCircle(f4, i7 - i8, i8, this.drawingPaint);
            this.drawingPaint.setColor(Color.argb(150, 255, 255, 255));
            this.drawingPaint.setStrokeWidth(dpToPixels(2));
            float f5 = this.pickedColorCoordinates.x;
            int i9 = (this.pickedColorCoordinates.y - this.handleRad) - this.margin;
            int i10 = this.previewRad;
            canvas.drawCircle(f5, i9 - i10, i10, this.drawingPaint);
            this.drawingPaint.setStyle(Paint.Style.FILL);
            this.drawingPaint.setColor(this.currPickedColor);
            float f6 = this.pickedColorCoordinates.x;
            int i11 = (this.pickedColorCoordinates.y - this.handleRad) - this.margin;
            int i12 = this.previewRad;
            canvas.drawCircle(f6, i11 - i12, i12, this.drawingPaint);
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        Point pointClipPointToShapeArea = clipPointToShapeArea(motionEvent.getX(), motionEvent.getY());
        int action = motionEvent.getAction();
        if (action == 0 || action == 2) {
            this.pickedColorCoordinates.set(pointClipPointToShapeArea.x, pointClipPointToShapeArea.y);
            this.currPickedColor = getPixelColor(pointClipPointToShapeArea.x, pointClipPointToShapeArea.y);
            invalidate();
        }
        return true;
    }
}
