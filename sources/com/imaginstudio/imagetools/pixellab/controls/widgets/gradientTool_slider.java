package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.support.v4.view.PointerIconCompat;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.widget.RelativeLayout;
import com.imaginstudio.imagetools.pixellab.R;
import java.util.ArrayList;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public class gradientTool_slider extends RelativeLayout implements colorHandle.OnHandleTouchListener {
    static final int handleHDp = 15;
    static final int handleWDp = 26;
    Drawable backgroundCheckers;
    backgroundDrawableHolder bgGradient;
    private ArrayList<colorHandle> colorHandles;
    int[] colors;
    private gradientTool_Preview gradientPreview;
    final int gridSquare;
    final int handleH;
    final int handleW;
    colorHandle lastSelectedHandle;
    Paint pnGridBlack;
    Paint pnGridWhite;
    float[] positions;
    private gradientTool_controls sliderControls;

    class backgroundDrawableHolder extends Drawable {
        float[] positions = null;
        int[] colors = null;
        LinearGradient linGrad = null;
        Paint pnGradient = new Paint(1);

        backgroundDrawableHolder() {
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect rect = new Rect(0, gradientTool_slider.this.dpToPixels(2), gradientTool_slider.this.getWidth() - gradientTool_slider.this.handleW, gradientTool_slider.this.getHeight() - gradientTool_slider.this.handleH);
            Rect rect2 = new Rect(rect);
            canvas.save();
            canvas.translate(gradientTool_slider.this.handleW / 2, 0.0f);
            Paint paint = new Paint(1);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(-12303292);
            canvas.drawRect(rect2, paint);
            rect2.inset(gradientTool_slider.this.dpToPixels(1), gradientTool_slider.this.dpToPixels(1));
            paint.setColor(-3355444);
            canvas.drawRect(rect2, paint);
            rect2.inset(gradientTool_slider.this.dpToPixels(1), gradientTool_slider.this.dpToPixels(1));
            gradientTool_slider.this.backgroundCheckers.setBounds(rect2);
            gradientTool_slider.this.backgroundCheckers.draw(canvas);
            if (this.positions != null && this.colors != null) {
                this.linGrad = new LinearGradient(rect.left, rect.top, rect.right, 0.0f, this.colors, this.positions, Shader.TileMode.CLAMP);
                this.pnGradient.setShader(this.linGrad);
                canvas.drawRect(rect2, this.pnGradient);
            }
            canvas.restore();
        }

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return 0;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
        }

        public void updateGradient(int[] iArr, float[] fArr) {
            this.colors = iArr;
            this.positions = fArr;
            gradientTool_slider.this.invalidate();
        }
    }

    public gradientTool_slider(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.handleW = dpToPixels(26);
        this.handleH = dpToPixels(15);
        this.gridSquare = dpToPixels(5);
        this.lastSelectedHandle = null;
        this.colorHandles = new ArrayList<>();
        this.gradientPreview = null;
        this.pnGridBlack = new Paint(1);
        this.pnGridBlack.setColor(Color.parseColor("#bdbdbd"));
        this.pnGridWhite = new Paint(1);
        this.pnGridWhite.setColor(-1);
        this.bgGradient = new backgroundDrawableHolder();
        setBackgroundDrawable(this.bgGradient);
        this.backgroundCheckers = getResources().getDrawable(R.drawable.checkered_bg);
    }

    public void addNewColor() {
        boolean z;
        int color;
        colorHandle colorhandle = this.lastSelectedHandle;
        if (colorhandle != null) {
            int position = colorhandle.getPosition();
            int color2 = this.lastSelectedHandle.getColor();
            int i = 0;
            boolean z2 = position <= 500;
            int i2 = z2 ? 1000 : 0;
            int iAbs = Math.abs(i2 - position);
            int childCount = getChildCount();
            if (z2) {
                int i3 = iAbs;
                z = false;
                color = 0;
                while (i < childCount) {
                    colorHandle colorhandle2 = (colorHandle) getChildAt(i);
                    if (colorhandle2.getPosition() > position && Math.abs(colorhandle2.getPosition() - position) <= i3) {
                        int position2 = colorhandle2.getPosition();
                        int iAbs2 = Math.abs(colorhandle2.getPosition() - position);
                        color = colorhandle2.getColor();
                        i3 = iAbs2;
                        i2 = position2;
                        z = true;
                    }
                    i++;
                }
            } else {
                int i4 = iAbs;
                z = false;
                color = 0;
                while (i < childCount) {
                    colorHandle colorhandle3 = (colorHandle) getChildAt(i);
                    if (colorhandle3.getPosition() < position && Math.abs(colorhandle3.getPosition() - position) <= i4) {
                        int position3 = colorhandle3.getPosition();
                        int iAbs3 = Math.abs(colorhandle3.getPosition() - position);
                        color = colorhandle3.getColor();
                        i4 = iAbs3;
                        i2 = position3;
                        z = true;
                    }
                    i++;
                }
            }
            int i5 = (i2 + position) / 2;
            if (z) {
                color2 = averageTwoColors(color2, color);
            }
            addNewColor(color2, i5);
        }
    }

    void addNewColor(int i, int i2) {
        colorHandle colorhandle = new colorHandle(getContext(), i, i2, getWidth(), getHeight(), this.backgroundCheckers);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(-2, -2);
        layoutParams.topMargin = 0;
        layoutParams.leftMargin = (int) (((getWidth() - this.handleW) * i2) / 1000.0f);
        layoutParams.rightMargin = -250;
        layoutParams.bottomMargin = -250;
        colorHandle colorhandle2 = this.lastSelectedHandle;
        if (colorhandle2 != null) {
            colorhandle2.toggleSelect(false);
        }
        this.lastSelectedHandle = colorhandle;
        colorhandle.setTouchListener(this);
        this.colorHandles.add(colorhandle);
        addView(colorhandle, layoutParams);
        gradientChanged();
    }

    int averageTwoColors(int i, int i2) {
        return Color.argb((Color.alpha(i) + Color.alpha(i2)) / 2, (Color.red(i) + Color.red(i2)) / 2, (Color.green(i) + Color.green(i2)) / 2, (Color.blue(i) + Color.blue(i2)) / 2);
    }

    public void connectControls(gradientTool_controls gradienttool_controls) {
        this.sliderControls = gradienttool_controls;
    }

    public void connectPreview(gradientTool_Preview gradienttool_preview) {
        this.gradientPreview = gradienttool_preview;
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    void drawGrid(Rect rect, Canvas canvas) {
        for (int i = 0; this.gridSquare * i < rect.height(); i++) {
            for (int i2 = 0; this.gridSquare * i2 < rect.width(); i2++) {
                int i3 = this.gridSquare;
                int i4 = i2 * i3;
                int i5 = i * i3;
                canvas.drawRect(new Rect(i4, i5, Math.min(i3 + i4, rect.right), Math.min(this.gridSquare + i5, rect.bottom)), (i2 % 2 == 0) == (i % 2 == 0) ? this.pnGridBlack : this.pnGridWhite);
            }
        }
    }

    public void flipPositions() {
        if (this.lastSelectedHandle != null) {
            for (colorHandle colorhandle : this.colorHandles) {
                RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) colorhandle.getLayoutParams();
                int position = 1000 - colorhandle.getPosition();
                colorhandle.setPosition(position);
                layoutParams.leftMargin = (int) (((getWidth() - this.handleW) * position) / 1000.0f);
                layoutParams.rightMargin = -250;
                colorhandle.setLayoutParams(layoutParams);
            }
            requestLayout();
            gradientChanged();
        }
    }

    void gradientChanged() {
        Collections.sort(this.colorHandles);
        this.colors = new int[this.colorHandles.size()];
        this.positions = new float[this.colorHandles.size()];
        int i = 0;
        for (colorHandle colorhandle : this.colorHandles) {
            this.colors[i] = colorhandle.getColor();
            this.positions[i] = colorhandle.getPosition() / 1000.0f;
            i++;
        }
        this.bgGradient.updateGradient(this.colors, this.positions);
        gradientTool_controls gradienttool_controls = this.sliderControls;
        if (gradienttool_controls != null) {
            gradienttool_controls.selectionChanged();
        }
        gradientDoneEditing();
    }

    void gradientColorsChanged() {
        this.colors = new int[this.colorHandles.size()];
        this.positions = new float[this.colorHandles.size()];
        int i = 0;
        for (colorHandle colorhandle : this.colorHandles) {
            this.colors[i] = colorhandle.getColor();
            this.positions[i] = colorhandle.getPosition() / 1000.0f;
            i++;
        }
        this.bgGradient.updateGradient(this.colors, this.positions);
        gradientDoneEditing();
    }

    public void gradientDoneEditing() {
        gradientTool_Preview gradienttool_preview = this.gradientPreview;
        if (gradienttool_preview != null) {
            gradienttool_preview.setColors(this.colors, this.positions);
            this.gradientPreview.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider.1
                @Override // java.lang.Runnable
                public void run() {
                    gradientTool_slider.this.gradientPreview.invalidate();
                }
            });
        }
    }

    public void initializeColors(final int[] iArr, final float[] fArr) {
        post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider.2
            @Override // java.lang.Runnable
            public void run() {
                if (iArr.length != fArr.length) {
                    return;
                }
                int i = 0;
                while (true) {
                    int[] iArr2 = iArr;
                    if (i >= iArr2.length) {
                        return;
                    }
                    gradientTool_slider.this.addNewColor(iArr2[i], (int) (fArr[i] * 1000.0f));
                    i++;
                }
            }
        });
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.colorHandle.OnHandleTouchListener
    public void onHandleDoneEvent() {
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.colorHandle.OnHandleTouchListener
    public void onHandleMoveEvent() {
        gradientChanged();
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.colorHandle.OnHandleTouchListener
    public void onHandleTouchEvent(colorHandle colorhandle) {
        if (colorhandle != null) {
            colorHandle colorhandle2 = this.lastSelectedHandle;
            if (colorhandle2 != null) {
                colorhandle2.toggleSelect(false);
            }
            colorhandle.toggleSelect(true);
            this.lastSelectedHandle = colorhandle;
            colorhandle.bringToFront();
            requestLayout();
            gradientTool_controls gradienttool_controls = this.sliderControls;
            if (gradienttool_controls != null) {
                gradienttool_controls.selectionChanged();
            }
        }
    }

    public void removeCurrentColor() {
        if (getChildCount() > 2) {
            this.colorHandles.remove(this.lastSelectedHandle);
            removeView(this.lastSelectedHandle);
            this.lastSelectedHandle = (colorHandle) getChildAt(getChildCount() - 1);
            this.lastSelectedHandle.toggleSelect(true);
            this.lastSelectedHandle.bringToFront();
            requestLayout();
            gradientChanged();
        }
    }

    void selectLeft() {
        colorHandle colorhandle = this.lastSelectedHandle;
        if (colorhandle != null) {
            int iAbs = PointerIconCompat.TYPE_CONTEXT_MENU;
            colorHandle colorhandle2 = null;
            int position = colorhandle.getPosition();
            for (colorHandle colorhandle3 : this.colorHandles) {
                if (colorhandle3.getPosition() < position && Math.abs(colorhandle3.getPosition() - position) <= iAbs && colorhandle3 != this.lastSelectedHandle) {
                    iAbs = Math.abs(colorhandle3.getPosition() - position);
                    colorhandle2 = colorhandle3;
                }
            }
            if (colorhandle2 != null) {
                this.lastSelectedHandle.toggleSelect(false);
                colorhandle2.toggleSelect(true);
                this.lastSelectedHandle = colorhandle2;
                this.lastSelectedHandle.bringToFront();
                requestLayout();
                gradientTool_controls gradienttool_controls = this.sliderControls;
                if (gradienttool_controls != null) {
                    gradienttool_controls.selectionChanged();
                }
            }
        }
    }

    void selectRight() {
        colorHandle colorhandle = this.lastSelectedHandle;
        if (colorhandle != null) {
            int iAbs = PointerIconCompat.TYPE_CONTEXT_MENU;
            colorHandle colorhandle2 = null;
            int position = colorhandle.getPosition();
            for (colorHandle colorhandle3 : this.colorHandles) {
                if (colorhandle3.getPosition() > position && Math.abs(colorhandle3.getPosition() - position) <= iAbs && colorhandle3 != this.lastSelectedHandle) {
                    iAbs = Math.abs(colorhandle3.getPosition() - position);
                    colorhandle2 = colorhandle3;
                }
            }
            if (colorhandle2 != null) {
                this.lastSelectedHandle.toggleSelect(false);
                colorhandle2.toggleSelect(true);
                this.lastSelectedHandle = colorhandle2;
                this.lastSelectedHandle.bringToFront();
                requestLayout();
                gradientTool_controls gradienttool_controls = this.sliderControls;
                if (gradienttool_controls != null) {
                    gradienttool_controls.selectionChanged();
                }
            }
        }
    }

    void setCurrentColorPosition(int i) {
        colorHandle colorhandle = this.lastSelectedHandle;
        if (colorhandle != null) {
            RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) colorhandle.getLayoutParams();
            this.lastSelectedHandle.setPosition(i);
            layoutParams.leftMargin = (int) (((getWidth() - this.handleW) * i) / 1000.0f);
            layoutParams.rightMargin = -250;
            this.lastSelectedHandle.setLayoutParams(layoutParams);
            requestLayout();
        }
    }
}
