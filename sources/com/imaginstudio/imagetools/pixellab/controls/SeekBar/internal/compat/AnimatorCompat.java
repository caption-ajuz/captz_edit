package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat;

import android.os.Build;

/* JADX INFO: loaded from: classes.dex */
public abstract class AnimatorCompat {

    public interface AnimationFrameUpdateListener {
        void onAnimationFrame(float f);
    }

    private static class AnimatorCompatBase extends AnimatorCompat {
        private final float mEndValue;
        private final AnimationFrameUpdateListener mListener;

        public AnimatorCompatBase(float f, float f2, AnimationFrameUpdateListener animationFrameUpdateListener) {
            this.mListener = animationFrameUpdateListener;
            this.mEndValue = f2;
        }

        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat
        public void cancel() {
        }

        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat
        public boolean isRunning() {
            return false;
        }

        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat
        public void setDuration(int i) {
        }

        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat
        public void start() {
            this.mListener.onAnimationFrame(this.mEndValue);
        }
    }

    AnimatorCompat() {
    }

    public static final AnimatorCompat create(float f, float f2, AnimationFrameUpdateListener animationFrameUpdateListener) {
        return Build.VERSION.SDK_INT >= 11 ? new AnimatorCompatV11(f, f2, animationFrameUpdateListener) : new AnimatorCompatBase(f, f2, animationFrameUpdateListener);
    }

    public abstract void cancel();

    public abstract boolean isRunning();

    public abstract void setDuration(int i);

    public abstract void start();
}
