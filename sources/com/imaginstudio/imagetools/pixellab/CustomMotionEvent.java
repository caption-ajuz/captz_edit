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

    public static void transformPointToLocal(float x, float y, View view, float[] out) {
        float lx = x - view.getX();
        float ly = y - view.getY();
        double rotation = view.getRotation();
        if (rotation != 0.0d) {
            double radians = Math.toRadians(-rotation);
            double dCos = Math.cos(radians);
            double dSin = Math.sin(radians);
            float pivotX = view.getPivotX();
            float pivotY = view.getPivotY();
            double dx = lx - pivotX;
            double dy = ly - pivotY;
            lx = (float) (((dx * dCos) - (dy * dSin)) + pivotX);
            ly = (float) ((dx * dSin) + (dy * dCos) + pivotY);
        }
        out[0] = lx;
        out[1] = ly;
    }

    public void updateWith(MotionEvent motionEvent, View view) {
        this.rawX = motionEvent.getRawX();
        this.rawY = motionEvent.getRawY();
        this.action = motionEvent.getAction();
        this.actionMasked = motionEvent.getActionMasked();
        float[] pt = new float[2];
        transformPointToLocal(motionEvent.getX(), motionEvent.getY(), view, pt);
        this.relX = pt[0];
        this.relY = pt[1];
    }
}
