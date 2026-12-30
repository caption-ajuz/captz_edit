package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat;

import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.support.v4.graphics.drawable.DrawableCompat;
import android.view.View;
import android.view.ViewParent;
import android.widget.TextView;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.AlmostRippleDrawable;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.MarkerDrawable;

/* JADX INFO: loaded from: classes.dex */
public class SeekBarCompat {
    public static Drawable getRipple(ColorStateList colorStateList) {
        return Build.VERSION.SDK_INT >= 21 ? SeekBarCompatDontCrash.getRipple(colorStateList) : new AlmostRippleDrawable(colorStateList);
    }

    public static boolean isHardwareAccelerated(View view) {
        if (Build.VERSION.SDK_INT >= 11) {
            return SeekBarCompatDontCrash.isHardwareAccelerated(view);
        }
        return false;
    }

    public static boolean isInScrollingContainer(ViewParent viewParent) {
        if (Build.VERSION.SDK_INT >= 14) {
            return SeekBarCompatDontCrash.isInScrollingContainer(viewParent);
        }
        return false;
    }

    public static void setBackground(View view, Drawable drawable) {
        if (Build.VERSION.SDK_INT >= 16) {
            SeekBarCompatDontCrash.setBackground(view, drawable);
        } else {
            view.setBackgroundDrawable(drawable);
        }
    }

    public static void setHotspotBounds(Drawable drawable, int i, int i2, int i3, int i4) {
        if (Build.VERSION.SDK_INT < 21) {
            drawable.setBounds(i, i2, i3, i4);
        } else {
            int i5 = (i3 - i) / 8;
            DrawableCompat.setHotspotBounds(drawable, i + i5, i2 + i5, i3 - i5, i4 - i5);
        }
    }

    public static void setOutlineProvider(View view, MarkerDrawable markerDrawable) {
        if (Build.VERSION.SDK_INT >= 21) {
            SeekBarCompatDontCrash.setOutlineProvider(view, markerDrawable);
        }
    }

    public static void setTextDirection(TextView textView, int i) {
        if (Build.VERSION.SDK_INT >= 17) {
            SeekBarCompatDontCrash.setTextDirection(textView, i);
        }
    }
}
