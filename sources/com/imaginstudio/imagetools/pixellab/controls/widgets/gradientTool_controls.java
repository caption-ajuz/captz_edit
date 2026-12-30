package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.colorPickerDialog;

/* JADX INFO: loaded from: classes.dex */
public class gradientTool_controls extends LinearLayout {
    ImageButton currentColorControl;
    gradientTool_slider sliderPreview;

    public gradientTool_controls(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        inflate(getContext(), R.layout.gradient_controls, this);
        View viewFindViewById = findViewById(R.id.select_left);
        View viewFindViewById2 = findViewById(R.id.select_right);
        View viewFindViewById3 = findViewById(R.id.addColor);
        View viewFindViewById4 = findViewById(R.id.removeColor);
        View viewFindViewById5 = findViewById(R.id.flipPos);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(dpToPixels(40), dpToPixels(40));
        layoutParams.gravity = 17;
        layoutParams.rightMargin = dpToPixels(3);
        layoutParams.leftMargin = dpToPixels(3);
        this.currentColorControl = (ImageButton) findViewById(R.id.select_color);
        this.currentColorControl.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                new colorPickerDialog(gradientTool_controls.this.getContext(), gradientTool_controls.this.sliderPreview.lastSelectedHandle.getColor(), new colorPickerDialog.OnColorSelectedListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.1.1
                    @Override // com.imaginstudio.imagetools.pixellab.colorPickerDialog.OnColorSelectedListener
                    public void onColorSelected(int i) {
                        gradientTool_controls.this.changeCurrentColor(i);
                    }
                }).show();
            }
        });
        viewFindViewById3.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                gradientTool_controls.this.sliderPreview.addNewColor();
            }
        });
        viewFindViewById4.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                gradientTool_controls.this.sliderPreview.removeCurrentColor();
            }
        });
        viewFindViewById.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                gradientTool_controls.this.sliderPreview.selectLeft();
            }
        });
        viewFindViewById2.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                gradientTool_controls.this.sliderPreview.selectRight();
            }
        });
        viewFindViewById5.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                gradientTool_controls.this.sliderPreview.flipPositions();
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void changeCurrentColor(int i) {
        gradientTool_slider gradienttool_slider = this.sliderPreview;
        if (gradienttool_slider == null || gradienttool_slider.lastSelectedHandle == null) {
            return;
        }
        this.sliderPreview.lastSelectedHandle.setColor(i);
        this.sliderPreview.gradientColorsChanged();
    }

    private void changeCurrentPosition(int i) {
        gradientTool_slider gradienttool_slider = this.sliderPreview;
        if (gradienttool_slider == null || gradienttool_slider.lastSelectedHandle == null) {
            return;
        }
        this.sliderPreview.setCurrentColorPosition(i);
        this.sliderPreview.gradientChanged();
    }

    public void connectSlider(gradientTool_slider gradienttool_slider) {
        this.sliderPreview = gradienttool_slider;
        gradienttool_slider.connectControls(this);
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    public void selectionChanged() {
        gradientTool_slider gradienttool_slider = this.sliderPreview;
        if (gradienttool_slider != null) {
            colorHandle colorhandle = gradienttool_slider.lastSelectedHandle;
        }
    }
}
