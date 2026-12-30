package com.imaginstudio.imagetools.pixellab.controls.SeekBar;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Parcel;
import android.os.Parcelable;
import android.support.v4.graphics.drawable.DrawableCompat;
import android.support.v4.view.MotionEventCompat;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.PopupIndicator;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.SeekBarCompat;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.MarkerDrawable;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.ThumbDrawable;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.TrackRectDrawable;
import java.util.Formatter;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class DiscreteSeekBar extends View {
    private static final String DEFAULT_FORMATTER = "%d";
    private static final int FOCUSED_STATE = 16842908;
    private static final int INDICATOR_DELAY_FOR_TAPS = 150;
    private static final int PRESSED_STATE = 16842919;
    private static final int PROGRESS_ANIMATION_DURATION = 250;
    private static final boolean isLollipopOrGreater;
    private boolean bubbleEnabled;
    private int mAddedTouchBounds;
    private boolean mAllowTrackClick;
    private float mAnimationPosition;
    private int mAnimationTarget;
    private float mDownX;
    private int mDragOffset;
    private MarkerDrawable.MarkerAnimationListener mFloaterListener;
    private StringBuilder mFormatBuilder;
    Formatter mFormatter;
    private PopupIndicator mIndicator;
    private String mIndicatorFormatter;
    private Rect mInvalidateRect;
    private boolean mIsDragging;
    private int mKeyProgressIncrement;
    private int mMax;
    private int mMin;
    private boolean mMirrorForRtl;
    private NumericTransformer mNumericTransformer;
    private AnimatorCompat mPositionAnimator;
    private OnProgressChangeListener mPublicChangeListener;
    private Drawable mRipple;
    private Drawable mScrubber;
    private int mScrubberHeight;
    private Runnable mShowIndicatorRunnable;
    private Rect mTempRect;
    private ThumbDrawable mThumb;
    private float mTouchSlop;
    private Drawable mTrack;
    private int mTrackHeight;
    private int mValue;
    private boolean notifyButtonAsStopTrack;

    static class CustomState extends View.BaseSavedState {
        public static final Parcelable.Creator<CustomState> CREATOR = new Parcelable.Creator<CustomState>() { // from class: com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.CustomState.1
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public CustomState createFromParcel(Parcel parcel) {
                return new CustomState(parcel);
            }

            /* JADX WARN: Can't rename method to resolve collision */
            @Override // android.os.Parcelable.Creator
            public CustomState[] newArray(int i) {
                return new CustomState[i];
            }
        };
        private int max;
        private int min;
        private int progress;

        public CustomState(Parcel parcel) {
            super(parcel);
            this.progress = parcel.readInt();
            this.max = parcel.readInt();
            this.min = parcel.readInt();
        }

        public CustomState(Parcelable parcelable) {
            super(parcelable);
        }

        @Override // android.view.View.BaseSavedState, android.view.AbsSavedState, android.os.Parcelable
        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.progress);
            parcel.writeInt(this.max);
            parcel.writeInt(this.min);
        }
    }

    private static class DefaultNumericTransformer extends NumericTransformer {
        private DefaultNumericTransformer() {
        }

        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.NumericTransformer
        public int transform(int i) {
            return i;
        }
    }

    public static abstract class NumericTransformer {
        public abstract int transform(int i);

        public String transformToString(int i) {
            return String.valueOf(i);
        }

        public boolean useStringTransform() {
            return false;
        }
    }

    public interface OnProgressChangeListener {

        /* JADX INFO: renamed from: com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar$OnProgressChangeListener$-CC, reason: invalid class name */
        public final /* synthetic */ class CC {
            public static void $default$onStartTrackingTouch(OnProgressChangeListener onProgressChangeListener, DiscreteSeekBar discreteSeekBar) {
            }

            public static void $default$onStopTrackingTouch(OnProgressChangeListener onProgressChangeListener, DiscreteSeekBar discreteSeekBar) {
            }
        }

        void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z);

        void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar);

        void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar);
    }

    static {
        isLollipopOrGreater = Build.VERSION.SDK_INT >= 21;
    }

    public DiscreteSeekBar(Context context) {
        this(context, null);
    }

    public DiscreteSeekBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.style.DefaultSeekBar);
    }

    public DiscreteSeekBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        this.mKeyProgressIncrement = 1;
        this.mMirrorForRtl = false;
        this.mAllowTrackClick = true;
        this.bubbleEnabled = false;
        this.mInvalidateRect = new Rect();
        this.mTempRect = new Rect();
        this.mShowIndicatorRunnable = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.2
            @Override // java.lang.Runnable
            public void run() {
                DiscreteSeekBar.this.showFloater();
            }
        };
        this.mFloaterListener = new MarkerDrawable.MarkerAnimationListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.3
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.MarkerDrawable.MarkerAnimationListener
            public void onClosingComplete() {
                DiscreteSeekBar.this.mThumb.animateToNormal();
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.MarkerDrawable.MarkerAnimationListener
            public void onOpeningComplete() {
            }
        };
        setFocusable(true);
        setWillNotDraw(false);
        this.mTouchSlop = ViewConfiguration.get(context).getScaledTouchSlop();
        float f = context.getResources().getDisplayMetrics().density;
        this.mTrackHeight = (int) (1.0f * f);
        this.mScrubberHeight = (int) (4.0f * f);
        int i2 = (int) (12.0f * f);
        this.mAddedTouchBounds = (((int) (f * 32.0f)) - i2) / 2;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.DiscreteSeekBar, R.attr.discreteSeekBarStyle, i);
        this.mMirrorForRtl = typedArrayObtainStyledAttributes.getBoolean(8, this.mMirrorForRtl);
        this.mAllowTrackClick = typedArrayObtainStyledAttributes.getBoolean(0, this.mAllowTrackClick);
        TypedValue typedValue = new TypedValue();
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getValue(6, typedValue) ? typedValue.type == 5 ? typedArrayObtainStyledAttributes.getDimensionPixelSize(6, 100) : typedArrayObtainStyledAttributes.getInteger(6, 100) : 100;
        int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getValue(7, typedValue) ? typedValue.type == 5 ? typedArrayObtainStyledAttributes.getDimensionPixelSize(7, 0) : typedArrayObtainStyledAttributes.getInteger(7, 0) : 0;
        int dimensionPixelSize3 = typedArrayObtainStyledAttributes.getValue(12, typedValue) ? typedValue.type == 5 ? typedArrayObtainStyledAttributes.getDimensionPixelSize(12, 0) : typedArrayObtainStyledAttributes.getInteger(12, 0) : 0;
        this.mMin = dimensionPixelSize2;
        this.mMax = Math.max(dimensionPixelSize2 + 1, dimensionPixelSize);
        this.mValue = Math.max(dimensionPixelSize2, Math.min(dimensionPixelSize, dimensionPixelSize3));
        updateKeyboardRange();
        this.mIndicatorFormatter = typedArrayObtainStyledAttributes.getString(4);
        ColorStateList colorStateList = typedArrayObtainStyledAttributes.getColorStateList(11);
        ColorStateList colorStateList2 = typedArrayObtainStyledAttributes.getColorStateList(9);
        ColorStateList colorStateList3 = typedArrayObtainStyledAttributes.getColorStateList(10);
        boolean zIsInEditMode = isInEditMode();
        if (zIsInEditMode && colorStateList3 == null) {
            colorStateList3 = new ColorStateList(new int[][]{new int[0]}, new int[]{-12303292});
        }
        if (zIsInEditMode && colorStateList == null) {
            colorStateList = new ColorStateList(new int[][]{new int[0]}, new int[]{-7829368});
        }
        if (zIsInEditMode && colorStateList2 == null) {
            colorStateList2 = new ColorStateList(new int[][]{new int[0]}, new int[]{-16738680});
        }
        this.mRipple = SeekBarCompat.getRipple(colorStateList3);
        if (isLollipopOrGreater) {
            SeekBarCompat.setBackground(this, this.mRipple);
        } else {
            this.mRipple.setCallback(this);
        }
        this.mTrack = new TrackRectDrawable(colorStateList);
        this.mTrack.setCallback(this);
        this.mScrubber = new TrackRectDrawable(colorStateList2);
        this.mScrubber.setCallback(this);
        this.mThumb = new ThumbDrawable(colorStateList2, i2);
        this.mThumb.setCallback(this);
        ThumbDrawable thumbDrawable = this.mThumb;
        thumbDrawable.setBounds(0, 0, thumbDrawable.getIntrinsicWidth(), this.mThumb.getIntrinsicHeight());
        if (!zIsInEditMode) {
            this.mIndicator = new PopupIndicator(context, attributeSet, i, convertValueToMessage(this.mMax));
            this.mIndicator.setListener(this.mFloaterListener);
        }
        setBubbleEnabled(typedArrayObtainStyledAttributes.getBoolean(3, true));
        typedArrayObtainStyledAttributes.recycle();
        setNumericTransformer(new DefaultNumericTransformer());
    }

    private void attemptClaimDrag() {
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(true);
        }
    }

    private String convertValueToMessage(int i) {
        String str = this.mIndicatorFormatter;
        if (str == null) {
            str = DEFAULT_FORMATTER;
        }
        Formatter formatter = this.mFormatter;
        if (formatter == null || !formatter.locale().equals(Locale.getDefault())) {
            int length = str.length() + String.valueOf(this.mMax).length();
            StringBuilder sb = this.mFormatBuilder;
            if (sb == null) {
                this.mFormatBuilder = new StringBuilder(length);
            } else {
                sb.ensureCapacity(length);
            }
            this.mFormatter = new Formatter(this.mFormatBuilder, Locale.getDefault());
        } else {
            this.mFormatBuilder.setLength(0);
        }
        return this.mFormatter.format(str, Integer.valueOf(i)).toString();
    }

    private int getAnimatedProgress() {
        return isAnimationRunning() ? getAnimationTarget() : this.mValue;
    }

    private int getAnimationTarget() {
        return this.mAnimationTarget;
    }

    private void hideFloater() {
        removeCallbacks(this.mShowIndicatorRunnable);
        if (!isInEditMode()) {
            this.mIndicator.dismiss();
            notifyBubble(false);
        }
    }

    private boolean isDragging() {
        return this.mIsDragging;
    }

    private boolean isInScrollingContainer() {
        return SeekBarCompat.isInScrollingContainer(getParent());
    }

    private void notifyBubble(boolean z) {
        if (z) {
            onShowBubble();
        } else {
            onHideBubble();
        }
    }

    private void notifyProgress(int i, boolean z) {
        OnProgressChangeListener onProgressChangeListener = this.mPublicChangeListener;
        if (onProgressChangeListener != null) {
            onProgressChangeListener.onProgressChanged(this, i, z);
        }
        onValueChanged(i);
    }

    private void setHotspot(float f, float f2) {
        DrawableCompat.setHotspot(this.mRipple, f, f2);
    }

    private void setProgress(int i, boolean z) {
        int iMax = Math.max(this.mMin, Math.min(this.mMax, i));
        if (isAnimationRunning()) {
            this.mPositionAnimator.cancel();
        }
        if (this.mValue != iMax) {
            this.mValue = iMax;
            notifyProgress(iMax, z);
            updateProgressMessage(iMax);
            updateThumbPosFromCurrentProgress();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void showFloater() {
        if (!isBubbleEnabled() || isInEditMode()) {
            return;
        }
        this.mThumb.animateToPressed();
        this.mIndicator.showIndicator(this, this.mThumb.getBounds());
        notifyBubble(true);
    }

    private boolean startDragging(MotionEvent motionEvent, boolean z) {
        Rect rect = this.mTempRect;
        this.mThumb.copyBounds(rect);
        int i = this.mAddedTouchBounds;
        rect.inset(-i, -i);
        this.mIsDragging = rect.contains((int) motionEvent.getX(), (int) motionEvent.getY());
        if (!this.mIsDragging && this.mAllowTrackClick && !z) {
            this.mIsDragging = true;
            this.mDragOffset = (rect.width() / 2) - this.mAddedTouchBounds;
            updateDragging(motionEvent);
            this.mThumb.copyBounds(rect);
            int i2 = this.mAddedTouchBounds;
            rect.inset(-i2, -i2);
        }
        if (this.mIsDragging) {
            setPressed(true);
            attemptClaimDrag();
            setHotspot(motionEvent.getX(), motionEvent.getY());
            this.mDragOffset = (int) ((motionEvent.getX() - rect.left) - this.mAddedTouchBounds);
            OnProgressChangeListener onProgressChangeListener = this.mPublicChangeListener;
            if (onProgressChangeListener != null) {
                onProgressChangeListener.onStartTrackingTouch(this);
            }
        }
        return this.mIsDragging;
    }

    private void stopDragging() {
        OnProgressChangeListener onProgressChangeListener = this.mPublicChangeListener;
        if (onProgressChangeListener != null) {
            onProgressChangeListener.onStopTrackingTouch(this);
        }
        this.mIsDragging = false;
        setPressed(false);
    }

    private void updateDragging(MotionEvent motionEvent) {
        setHotspot(motionEvent.getX(), motionEvent.getY());
        int x = (int) motionEvent.getX();
        int iWidth = this.mThumb.getBounds().width() / 2;
        int i = this.mAddedTouchBounds;
        int i2 = (x - this.mDragOffset) + iWidth;
        int paddingLeft = getPaddingLeft() + iWidth + i;
        int width = getWidth() - ((getPaddingRight() + iWidth) + i);
        if (i2 < paddingLeft) {
            i2 = paddingLeft;
        } else if (i2 > width) {
            i2 = width;
        }
        int span = width - paddingLeft;
        float f = span > 0 ? (i2 - paddingLeft) / (float) span : 0.0f;
        if (isRtl()) {
            f = 1.0f - f;
        }
        int i3 = this.mMax;
        int i4 = this.mMin;
        setProgress(Math.round((f * (i3 - i4)) + i4), true);
    }

    private void updateFromDrawableState() {
        int[] drawableState = getDrawableState();
        boolean z = false;
        boolean z2 = false;
        for (int i : drawableState) {
            if (i == 16842908) {
                z = true;
            } else if (i == 16842919) {
                z2 = true;
            }
        }
        if (isEnabled() && (z || z2)) {
            removeCallbacks(this.mShowIndicatorRunnable);
            postDelayed(this.mShowIndicatorRunnable, 150L);
        } else {
            hideFloater();
        }
        this.mThumb.setState(drawableState);
        this.mTrack.setState(drawableState);
        this.mScrubber.setState(drawableState);
        this.mRipple.setState(drawableState);
    }

    private void updateKeyboardRange() {
        int i = this.mMax - this.mMin;
        int i2 = this.mKeyProgressIncrement;
        if (i2 == 0 || i / i2 > 20) {
            this.mKeyProgressIncrement = Math.max(1, Math.round(i / 20.0f));
        }
    }

    private void updateProgressFromAnimation(float f) {
        int iWidth = this.mThumb.getBounds().width() / 2;
        int i = this.mAddedTouchBounds;
        int width = (getWidth() - ((getPaddingRight() + iWidth) + i)) - ((getPaddingLeft() + iWidth) + i);
        int i2 = this.mMax;
        int i3 = this.mMin;
        int iRound = Math.round(((i2 - i3) * f) + i3);
        if (iRound != getProgress()) {
            this.mValue = iRound;
            notifyProgress(this.mValue, true);
            updateProgressMessage(iRound);
        }
        updateThumbPos((int) ((f * width) + 0.5f));
    }

    private void updateProgressMessage(int i) {
        if (isInEditMode()) {
            return;
        }
        if (this.mNumericTransformer.useStringTransform()) {
            this.mIndicator.setValue(this.mNumericTransformer.transformToString(i));
        } else {
            this.mIndicator.setValue(convertValueToMessage(this.mNumericTransformer.transform(i)));
        }
    }

    private void updateThumbPos(int i) {
        int paddingLeft;
        int i2;
        int intrinsicWidth = this.mThumb.getIntrinsicWidth();
        int i3 = intrinsicWidth / 2;
        if (isRtl()) {
            paddingLeft = (getWidth() - getPaddingRight()) - this.mAddedTouchBounds;
            i2 = (paddingLeft - i) - intrinsicWidth;
        } else {
            paddingLeft = getPaddingLeft() + this.mAddedTouchBounds;
            i2 = i + paddingLeft;
        }
        this.mThumb.copyBounds(this.mInvalidateRect);
        this.mThumb.setBounds(i2, this.mInvalidateRect.top, intrinsicWidth + i2, this.mInvalidateRect.bottom);
        if (isRtl()) {
            this.mScrubber.getBounds().right = paddingLeft - i3;
            this.mScrubber.getBounds().left = i2 + i3;
        } else {
            this.mScrubber.getBounds().left = paddingLeft + i3;
            this.mScrubber.getBounds().right = i2 + i3;
        }
        Rect rect = this.mTempRect;
        this.mThumb.copyBounds(rect);
        if (!isInEditMode()) {
            this.mIndicator.move(rect.centerX());
        }
        Rect rect2 = this.mInvalidateRect;
        int i4 = this.mAddedTouchBounds;
        rect2.inset(-i4, -i4);
        int i5 = this.mAddedTouchBounds;
        rect.inset(-i5, -i5);
        this.mInvalidateRect.union(rect);
        SeekBarCompat.setHotspotBounds(this.mRipple, rect.left, rect.top, rect.right, rect.bottom);
        invalidate(this.mInvalidateRect);
    }

    private void updateThumbPosFromCurrentProgress() {
        int intrinsicWidth = this.mThumb.getIntrinsicWidth();
        int i = this.mAddedTouchBounds;
        int i2 = intrinsicWidth / 2;
        int i3 = this.mValue;
        int i4 = this.mMin;
        int range = this.mMax - i4;
        float ratio = range > 0 ? (i3 - i4) / (float) range : 0.0f;
        updateThumbPos((int) ((ratio * ((getWidth() - ((getPaddingRight() + i2) + i)) - ((getPaddingLeft() + i2) + i))) + 0.5f));
    }

    void animateSetProgress(int i) {
        float animationPosition = isAnimationRunning() ? getAnimationPosition() : getProgress();
        int i2 = this.mMin;
        if (i >= i2 && i <= (i2 = this.mMax)) {
            i2 = i;
        }
        AnimatorCompat animatorCompat = this.mPositionAnimator;
        if (animatorCompat != null) {
            animatorCompat.cancel();
        }
        this.mAnimationTarget = i2;
        this.mPositionAnimator = AnimatorCompat.create(animationPosition, i2, new AnimatorCompat.AnimationFrameUpdateListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.1
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat.AnimationFrameUpdateListener
            public void onAnimationFrame(float f) {
                DiscreteSeekBar.this.setAnimationPosition(f);
            }
        });
        this.mPositionAnimator.setDuration(250);
        this.mPositionAnimator.start();
    }

    @Override // android.view.View
    protected void drawableStateChanged() {
        super.drawableStateChanged();
        updateFromDrawableState();
    }

    float getAnimationPosition() {
        return this.mAnimationPosition;
    }

    public int getMax() {
        return this.mMax;
    }

    public int getMin() {
        return this.mMin;
    }

    public NumericTransformer getNumericTransformer() {
        return this.mNumericTransformer;
    }

    public int getProgress() {
        return this.mValue;
    }

    boolean isAnimationRunning() {
        AnimatorCompat animatorCompat = this.mPositionAnimator;
        return animatorCompat != null && animatorCompat.isRunning();
    }

    public boolean isBubbleEnabled() {
        return this.bubbleEnabled;
    }

    public boolean isRtl() {
        return false;
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(this.mShowIndicatorRunnable);
        if (isInEditMode()) {
            return;
        }
        this.mIndicator.dismissComplete();
    }

    @Override // android.view.View
    protected synchronized void onDraw(Canvas canvas) {
        try {
            if (!isLollipopOrGreater) {
                this.mRipple.draw(canvas);
            }
            super.onDraw(canvas);
            this.mTrack.draw(canvas);
            this.mScrubber.draw(canvas);
            this.mThumb.draw(canvas);
        } catch (Throwable th) {
            throw th;
        }
    }

    protected void onHideBubble() {
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0034  */
    @Override // android.view.View, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        boolean z;
        if (isEnabled()) {
            int animatedProgress = getAnimatedProgress();
            if (i != 21) {
                if (i != 22) {
                    z = false;
                } else if (animatedProgress < this.mMax) {
                    animateSetProgress(animatedProgress + this.mKeyProgressIncrement);
                }
            } else if (animatedProgress > this.mMin) {
                animateSetProgress(animatedProgress - this.mKeyProgressIncrement);
            }
            z = true;
        } else {
            z = false;
        }
        return z || super.onKeyDown(i, keyEvent);
    }

    @Override // android.view.View
    protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        if (z) {
            removeCallbacks(this.mShowIndicatorRunnable);
            if (!isInEditMode()) {
                this.mIndicator.dismissComplete();
            }
            updateFromDrawableState();
        }
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        setMeasuredDimension(View.MeasureSpec.getSize(i), this.mThumb.getIntrinsicHeight() + getPaddingTop() + getPaddingBottom() + (this.mAddedTouchBounds * 2));
    }

    @Override // android.view.View
    protected void onRestoreInstanceState(Parcelable parcelable) {
        if (parcelable == null || !parcelable.getClass().equals(CustomState.class)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        CustomState customState = (CustomState) parcelable;
        setMin(customState.min);
        setMax(customState.max);
        setProgress(customState.progress, false);
        super.onRestoreInstanceState(customState.getSuperState());
    }

    @Override // android.view.View
    protected Parcelable onSaveInstanceState() {
        CustomState customState = new CustomState(super.onSaveInstanceState());
        customState.progress = getProgress();
        customState.max = this.mMax;
        customState.min = this.mMin;
        return customState;
    }

    protected void onShowBubble() {
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        int intrinsicWidth = this.mThumb.getIntrinsicWidth();
        int intrinsicHeight = this.mThumb.getIntrinsicHeight();
        int i5 = this.mAddedTouchBounds;
        int i6 = intrinsicWidth / 2;
        int paddingLeft = getPaddingLeft() + i5;
        int paddingRight = getPaddingRight();
        int height = (getHeight() - getPaddingBottom()) - i5;
        this.mThumb.setBounds(paddingLeft, height - intrinsicHeight, intrinsicWidth + paddingLeft, height);
        int iMax = Math.max(this.mTrackHeight / 2, 1);
        int i7 = paddingLeft + i6;
        int i8 = height - i6;
        this.mTrack.setBounds(i7, i8 - iMax, ((getWidth() - i6) - paddingRight) - i5, iMax + i8);
        int iMax2 = Math.max(this.mScrubberHeight / 2, 2);
        this.mScrubber.setBounds(i7, i8 - iMax2, i7, i8 + iMax2);
        updateThumbPosFromCurrentProgress();
    }

    /* JADX WARN: Code duplicated, block: B:20:0x003e  */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled()) {
            return false;
        }
        int actionMasked = MotionEventCompat.getActionMasked(motionEvent);
        if (actionMasked == 0) {
            this.mDownX = motionEvent.getX();
            startDragging(motionEvent, isInScrollingContainer());
        } else if (actionMasked == 1) {
            if (!isDragging() && this.mAllowTrackClick) {
                startDragging(motionEvent, false);
                updateDragging(motionEvent);
            }
            stopDragging();
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                stopDragging();
            }
        } else if (isDragging()) {
            updateDragging(motionEvent);
        } else if (Math.abs(motionEvent.getX() - this.mDownX) > this.mTouchSlop) {
            startDragging(motionEvent, false);
        }
        return true;
    }

    protected void onValueChanged(int i) {
    }

    @Override // android.view.View, android.graphics.drawable.Drawable.Callback
    public void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
        super.scheduleDrawable(drawable, runnable, j);
    }

    void setAnimationPosition(float f) {
        this.mAnimationPosition = f;
        int i = this.mMin;
        updateProgressFromAnimation((f - i) / (this.mMax - i));
    }

    public void setBubbleEnabled(boolean z) {
        this.bubbleEnabled = z;
    }

    public void setIndicatorFormatter(String str) {
        this.mIndicatorFormatter = str;
        updateProgressMessage(this.mValue);
    }

    public void setMax(int i) {
        this.mMax = i;
        int i2 = this.mMax;
        if (i2 < this.mMin) {
            setMin(i2 - 1);
        }
        updateKeyboardRange();
        int i3 = this.mValue;
        if (i3 < this.mMin || i3 > this.mMax) {
            setProgress(this.mMin);
        } else {
            updateProgressMessage(this.mValue);
            updateThumbPosFromCurrentProgress();
        }
    }

    public void setMin(int i) {
        this.mMin = i;
        int i2 = this.mMin;
        if (i2 > this.mMax) {
            setMax(i2 + 1);
        }
        updateKeyboardRange();
        int i3 = this.mValue;
        if (i3 < this.mMin || i3 > this.mMax) {
            setProgress(this.mMin);
        } else {
            updateProgressMessage(this.mValue);
            updateThumbPosFromCurrentProgress();
        }
    }

    public void setNotifyButtonAsStopTrack(boolean z) {
        this.notifyButtonAsStopTrack = z;
    }

    public void setNumericTransformer(NumericTransformer numericTransformer) {
        if (numericTransformer == null) {
            numericTransformer = new DefaultNumericTransformer();
        }
        this.mNumericTransformer = numericTransformer;
        if (!isInEditMode()) {
            if (this.mNumericTransformer.useStringTransform()) {
                this.mIndicator.updateSizes(this.mNumericTransformer.transformToString(this.mMax));
            } else {
                this.mIndicator.updateSizes(convertValueToMessage(this.mNumericTransformer.transform(this.mMax)));
            }
        }
        updateProgressMessage(this.mValue);
    }

    public void setOnProgressChangeListener(OnProgressChangeListener onProgressChangeListener) {
        this.mPublicChangeListener = onProgressChangeListener;
    }

    public void setProgress(int i) {
        setProgress(i, false);
    }

    public void setProgressAsIfTheUserHadDoneSo(int i) {
        OnProgressChangeListener onProgressChangeListener;
        setProgress(i, true);
        if (!this.notifyButtonAsStopTrack || (onProgressChangeListener = this.mPublicChangeListener) == null) {
            return;
        }
        onProgressChangeListener.onStopTrackingTouch(this);
    }

    public void setScrubberColor(int i) {
        this.mScrubber.setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    public void setThumbColor(int i, int i2) {
        this.mThumb.setColorStateList(ColorStateList.valueOf(i));
        this.mIndicator.setColors(i, i2);
    }

    @Override // android.view.View
    protected boolean verifyDrawable(Drawable drawable) {
        return drawable == this.mThumb || drawable == this.mTrack || drawable == this.mScrubber || drawable == this.mRipple || super.verifyDrawable(drawable);
    }
}
