package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;

/* JADX INFO: loaded from: classes.dex */
public class TrackOvalDrawable extends StateDrawable {
    private RectF mRectF;

    public TrackOvalDrawable(ColorStateList colorStateList) {
        super(colorStateList);
        this.mRectF = new RectF();
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.StateDrawable
    void doDraw(Canvas canvas, Paint paint) {
        this.mRectF.set(getBounds());
        canvas.drawOval(this.mRectF, paint);
    }
}
