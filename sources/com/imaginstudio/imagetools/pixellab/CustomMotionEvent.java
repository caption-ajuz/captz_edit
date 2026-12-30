package com.imaginstudio.imagetools.pixellab;

import android.view.MotionEvent;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public class CustomMotionEvent {
    private int action;
    private int actionMasked;
    private float rawX;
    private float rawY;
    private float relX;
    private float relY;

    public CustomMotionEvent() {
    }

    public CustomMotionEvent(MotionEvent motionEvent, View view) {
        updateWith(motionEvent, view);
    }

    public int getAction() {
        return this.action;
    }

    public int getActionMasked() {
        return this.actionMasked;
    }

    public float getRawX() {
        return this.rawX;
    }

    public float getRawY() {
        return this.rawY;
    }

    public float getRelX() {
        return this.relX;
    }

    public float getRelY() {
        return this.relY;
    }

    public void updateWith(MotionEvent motionEvent, View view) {
        this.rawX = motionEvent.getRawX();
        this.rawY = motionEvent.getRawY();
        this.action = motionEvent.getAction();
        this.actionMasked = motionEvent.getActionMasked();
        this.relX = motionEvent.getX() - view.getX();
        this.relY = motionEvent.getY() - view.getY();
        double rotation = view.getRotation();
        if (rotation != 0.0d) {
            Double.isNaN(rotation);
            double radians = Math.toRadians(-rotation);
            double dCos = Math.cos(radians);
            double dSin = Math.sin(radians);
            float pivotX = view.getPivotX();
            float pivotY = view.getPivotY();
            float f = this.relX - pivotX;
            float f2 = this.relY - pivotY;
            double d = f;
            Double.isNaN(d);
            double d2 = f2;
            Double.isNaN(d2);
            double d3 = pivotX;
            Double.isNaN(d3);
            this.relX = (float) (((d * dCos) - (d2 * dSin)) + d3);
            Double.isNaN(d);
            Double.isNaN(d2);
            double d4 = pivotY;
            Double.isNaN(d4);
            this.relY = (float) ((d * dSin) + (d2 * dCos) + d4);
        }
    }
}
