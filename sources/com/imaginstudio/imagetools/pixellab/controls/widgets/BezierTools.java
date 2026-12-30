package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Paint;
import android.support.v4.content.ContextCompat;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.FillInfo;
import com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector;
import com.imaginstudio.imagetools.pixellab.controls.functions.uniformScale;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class BezierTools extends LinearLayout implements View.OnClickListener {
    SegmentedSelector bezierMode;
    SegmentedSelector capSelector;
    View closePathButton;
    colorButton currBezier;
    View divideButton;
    View fillOptions;
    unifiedColor_selector fill_color_selector;
    slider_ui fill_opacity;
    OnBezierToolsAction listener;
    boolean maskMode;
    ViewGroup navigationOptions;
    int oldScroll;
    View openPathButton;
    ViewGroup primaryOptions;
    View removePButton;
    View rotButton;
    slider_ui rotSlider;
    LinearLayout rotateOptions;
    View scaleButton;
    LinearLayout scaleOptions;
    slider_ui scaleSlider;
    ViewGroup secondaryOptions;
    View strokeOptions;
    unifiedColor_selector stroke_color_selector;
    slider_ui stroke_opacity;
    slider_ui stroke_width;

    public interface OnBezierToolsAction {
        void addNew();

        void closeSelected();

        void commitTransform(boolean z);

        void copySelected();

        void divideNext();

        void openSelected();

        void removeSelectedBezier();

        void removeSelectedPoint();

        void rotateBezier(int i);

        void scaleBezier(int i);

        void selectNextBezier();

        void selectPrevBezier();

        void setCurrMode(BezierPanel.BezierMode bezierMode);

        void setFill(int i, int i2, GradientMaker.GradientFill gradientFill);

        void setFillOpacity(int i);

        void setStroke(int i, int i2, GradientMaker.GradientFill gradientFill);

        void setStrokeCap(Paint.Cap cap);

        void setStrokeOpacity(int i);

        void setStrokeWidth(int i);
    }

    public BezierTools(Context context, final OnBezierToolsAction onBezierToolsAction, boolean z) {
        super(context);
        this.listener = null;
        this.oldScroll = 0;
        this.maskMode = z;
        inflate(context, R.layout.bezier_tools, this);
        this.listener = onBezierToolsAction;
        this.currBezier = new colorButton(context, 1, ContextCompat.getColor(context, R.color.blue_normal), null, false);
        this.currBezier.disableStroke();
        this.currBezier.toggleNumberView(true);
        ((ViewGroup) findViewById(R.id.bezier_cHolder)).addView(this.currBezier);
        ((ViewGroup) findViewById(R.id.mode_labelH)).addView(new option_label(context, getContext().getString(R.string.bezier_mode), false, 0, 3));
        ((ViewGroup) findViewById(R.id.actions_labelH)).addView(new option_label(context, getContext().getString(R.string.actions_option), false, 0, 3));
        this.bezierMode = (SegmentedSelector) findViewById(R.id.bezierModes);
        if (z) {
            this.bezierMode.addItems(R.drawable.drag, R.drawable.move24);
        } else {
            this.bezierMode.addItems(R.drawable.add_node, R.drawable.drag, R.drawable.move24);
        }
        this.bezierMode.setListener(new SegmentedSelector.OnSegmentedSelect() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.1
            @Override // com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector.OnSegmentedSelect
            public void selected(int i) {
                BezierPanel.BezierMode bezierMode;
                if (onBezierToolsAction != null) {
                    if (BezierTools.this.maskMode) {
                        onBezierToolsAction.setCurrMode(i == 1 ? BezierPanel.BezierMode.moveB : BezierPanel.BezierMode.dragP);
                        return;
                    }
                    OnBezierToolsAction onBezierToolsAction2 = onBezierToolsAction;
                    if (i == 2) {
                        bezierMode = BezierPanel.BezierMode.moveB;
                    } else {
                        bezierMode = i == 0 ? BezierPanel.BezierMode.addP : BezierPanel.BezierMode.dragP;
                    }
                    onBezierToolsAction2.setCurrMode(bezierMode);
                }
            }
        });
        if (!z) {
            addFillOptions((LinearLayout) findViewById(R.id.bezier_fillH));
            addStrokeOptions((LinearLayout) findViewById(R.id.bezier_strokeH));
        }
        this.openPathButton = findViewById(R.id.bezier_unclose);
        this.closePathButton = findViewById(R.id.bezier_close);
        if (z) {
            this.closePathButton.setVisibility(8);
        }
        this.fillOptions = findViewById(R.id.bezier_fillH);
        this.strokeOptions = findViewById(R.id.bezier_strokeH);
        this.navigationOptions = (ViewGroup) findViewById(R.id.bezier_navigationH);
        this.removePButton = findViewById(R.id.bezier_n_delete);
        this.divideButton = findViewById(R.id.bezier_divide);
        this.scaleButton = findViewById(R.id.bezier_scale);
        this.rotButton = findViewById(R.id.bezier_rotate);
        addButtonsListeners(this.navigationOptions, this.removePButton, this.divideButton, this.closePathButton, this.openPathButton, this.scaleButton, this.rotButton);
        ImageButton imageButton = (ImageButton) findViewById(R.id.bezierActionOK);
        ImageButton imageButton2 = (ImageButton) findViewById(R.id.bezierActionCancel);
        imageButton.setColorFilter(appDefault.blueHighlightColor);
        imageButton2.setColorFilter(appDefault.blueHighlightColor);
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BezierTools.this.primaryOptions.setVisibility(0);
                BezierTools.this.secondaryOptions.setVisibility(8);
                BezierTools.this.restoreScroll();
                OnBezierToolsAction onBezierToolsAction2 = onBezierToolsAction;
                if (onBezierToolsAction2 != null) {
                    onBezierToolsAction2.commitTransform(true);
                }
            }
        });
        imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.3
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                BezierTools.this.primaryOptions.setVisibility(0);
                BezierTools.this.secondaryOptions.setVisibility(8);
                BezierTools.this.restoreScroll();
                OnBezierToolsAction onBezierToolsAction2 = onBezierToolsAction;
                if (onBezierToolsAction2 != null) {
                    onBezierToolsAction2.commitTransform(false);
                }
            }
        });
        this.primaryOptions = (ViewGroup) findViewById(R.id.bezierMainControls);
        this.secondaryOptions = (ViewGroup) findViewById(R.id.bezierSecondControls);
        this.rotateOptions = (LinearLayout) findViewById(R.id.bezierRotateControls);
        this.scaleOptions = (LinearLayout) findViewById(R.id.bezierScaleControls);
    }

    private void addButtonsListeners(ViewGroup viewGroup, View... viewArr) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            if (viewGroup.getChildAt(i) instanceof ImageButton) {
                viewGroup.getChildAt(i).setOnClickListener(this);
            }
        }
        for (View view : viewArr) {
            view.setOnClickListener(this);
        }
    }

    private void addFillOptions(LinearLayout linearLayout) {
        linearLayout.setVisibility(0);
        final option_label option_labelVar = new option_label(getContext(), getContext().getString(R.string.controls_opacity), true, 0, 2);
        this.fill_opacity = new slider_ui(getContext(), 0, 100, 100);
        this.fill_color_selector = new unifiedColor_selector(getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
        this.fill_color_selector.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.5
            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    BezierTools.this.fill_opacity.setBarValue((int) ((Color.alpha(i2) / 255.0f) * 100.0f));
                } else {
                    BezierTools.this.fill_opacity.setBarValue(100);
                }
                if (BezierTools.this.listener != null) {
                    BezierTools.this.listener.setFill(i, i2, gradientFill);
                }
            }
        });
        this.fill_opacity.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.6
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_labelVar.setValue(i);
                if (z) {
                    BezierTools.this.listener.setFillOpacity((int) ((i / 100.0f) * 255.0f));
                }
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }
        });
        linearLayout.addView(option_labelVar);
        linearLayout.addView(this.fill_opacity);
        linearLayout.addView(new option_label(getContext(), getContext().getString(R.string.fill_color), false, 0, 3));
        linearLayout.addView(this.fill_color_selector);
    }

    private void addRotOptions(LinearLayout linearLayout) {
        slider_ui slider_uiVar = this.rotSlider;
        if (slider_uiVar != null) {
            slider_uiVar.setBarValue(0);
            return;
        }
        linearLayout.removeAllViews();
        final option_label option_labelVar = new option_label(getContext(), getContext().getString(R.string.controls_rotate), true, 0, 1);
        this.rotSlider = new slider_ui(getContext(), -180, 180, 0);
        this.rotSlider.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.8
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_labelVar.setValue(i);
                if (BezierTools.this.listener == null || !z) {
                    return;
                }
                BezierTools.this.listener.rotateBezier(i);
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }
        });
        linearLayout.addView(option_labelVar);
        linearLayout.addView(this.rotSlider);
    }

    private void addScaleOptions(LinearLayout linearLayout) {
        slider_ui slider_uiVar = this.scaleSlider;
        if (slider_uiVar != null) {
            slider_uiVar.setBarValue(45);
            return;
        }
        linearLayout.removeAllViews();
        final option_label option_labelVar = new option_label(getContext(), getContext().getString(R.string.action_resize), true, 100, 2);
        this.scaleSlider = new slider_ui(getContext(), 0, 95, 45);
        this.scaleSlider.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.7
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                int iScaleBezier = uniformScale.scaleBezier(i);
                option_labelVar.setValue(iScaleBezier);
                if (BezierTools.this.listener == null || !z) {
                    return;
                }
                BezierTools.this.listener.scaleBezier(iScaleBezier);
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }
        });
        linearLayout.addView(option_labelVar);
        linearLayout.addView(this.scaleSlider);
    }

    private void addStrokeOptions(LinearLayout linearLayout) {
        linearLayout.setVisibility(0);
        final option_label option_labelVar = new option_label(getContext(), getContext().getString(R.string.option_label_stroke_width), true, customBezier.defaultStrokeWidth, 3);
        this.stroke_width = new slider_ui(getContext(), 0, commonFuncs.dpToPxInt(20), customBezier.defaultStrokeWidth);
        final option_label option_labelVar2 = new option_label(getContext(), getContext().getString(R.string.controls_opacity), true, 100, 2);
        this.stroke_opacity = new slider_ui(getContext(), 0, 100, 100);
        this.stroke_color_selector = new unifiedColor_selector(getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
        this.stroke_width.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.9
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_labelVar.setValue(i);
                if (z) {
                    if (BezierTools.this.listener != null) {
                        BezierTools.this.listener.setStrokeWidth(i);
                    }
                }
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }
        });
        this.stroke_color_selector.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.10
            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
            public void colorChanged(int i, int i2, GradientMaker.GradientFill gradientFill) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    BezierTools.this.stroke_opacity.setBarValue((int) ((Color.alpha(i2) / 255.0f) * 100.0f));
                } else {
                    BezierTools.this.stroke_opacity.setBarValue(100);
                }
                if (BezierTools.this.listener != null) {
                    BezierTools.this.listener.setStroke(i, i2, gradientFill);
                }
            }
        });
        this.stroke_opacity.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.11
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_labelVar2.setValue(i);
                if (z && BezierTools.this.listener != null) {
                    BezierTools.this.listener.setStrokeOpacity((int) ((i / 100.0f) * 255.0f));
                }
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }
        });
        this.capSelector = new SegmentedSelector(getContext());
        this.capSelector.addItems(R.drawable.round_cap24, R.drawable.butt_cap24, R.drawable.square_cap24);
        this.capSelector.setListener(new SegmentedSelector.OnSegmentedSelect() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.12
            @Override // com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector.OnSegmentedSelect
            public void selected(int i) {
                Paint.Cap cap;
                if (BezierTools.this.listener != null) {
                    OnBezierToolsAction onBezierToolsAction = BezierTools.this.listener;
                    if (i == 2) {
                        cap = Paint.Cap.SQUARE;
                    } else {
                        cap = i == 1 ? Paint.Cap.BUTT : Paint.Cap.ROUND;
                    }
                    onBezierToolsAction.setStrokeCap(cap);
                }
            }
        });
        linearLayout.addView(option_labelVar);
        linearLayout.addView(this.stroke_width);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        layoutParams.gravity = 17;
        layoutParams.bottomMargin = commonFuncs.dpToPxInt(10);
        linearLayout.addView(this.capSelector, layoutParams);
        linearLayout.addView(option_labelVar2);
        linearLayout.addView(this.stroke_opacity);
        linearLayout.addView(new option_label(getContext(), getContext().getString(R.string.stroke_fill_color), false, 0, 3));
        linearLayout.addView(this.stroke_color_selector);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void restoreScroll() {
        ScrollView foundScrollView = null;
        try {
            foundScrollView = (ScrollView) getParent().getParent().getParent();
        } catch (Exception unused) {
            try {
                foundScrollView = (ScrollView) getParent().getParent().getParent().getParent();
            } catch (Exception unused2) {
            }
        }
        if (foundScrollView == null) {
            return;
        }
        final ScrollView scrollView = foundScrollView;
        scrollView.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.4
            @Override // java.lang.Runnable
            public void run() {
                scrollView.smoothScrollTo(0, BezierTools.this.oldScroll);
            }
        });
    }

    private void saveScroll() {
        try {
            try {
                this.oldScroll = ((ScrollView) getParent().getParent().getParent()).getScrollY();
            } catch (Exception unused) {
                this.oldScroll = ((ScrollView) getParent().getParent().getParent().getParent()).getScrollY();
            }
        } catch (Exception unused2) {
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (this.listener == null) {
        }
        switch (view.getId()) {
            case R.id.bezier_add /* 2131230820 */:
                this.listener.addNew();
                break;
            case R.id.bezier_close /* 2131230822 */:
                this.listener.closeSelected();
                break;
            case R.id.bezier_divide /* 2131230823 */:
                this.listener.divideNext();
                break;
            case R.id.bezier_duplicate /* 2131230824 */:
                this.listener.copySelected();
                break;
            case R.id.bezier_n_delete /* 2131230826 */:
                this.listener.removeSelectedPoint();
                break;
            case R.id.bezier_next /* 2131230828 */:
                this.listener.selectNextBezier();
                break;
            case R.id.bezier_prev /* 2131230829 */:
                this.listener.selectPrevBezier();
                break;
            case R.id.bezier_remove /* 2131230830 */:
                this.listener.removeSelectedBezier();
                break;
            case R.id.bezier_rotate /* 2131230831 */:
                saveScroll();
                this.scaleOptions.setVisibility(8);
                this.rotateOptions.setVisibility(0);
                this.primaryOptions.setVisibility(8);
                this.secondaryOptions.setVisibility(0);
                addRotOptions(this.rotateOptions);
                break;
            case R.id.bezier_scale /* 2131230832 */:
                saveScroll();
                this.scaleOptions.setVisibility(0);
                this.rotateOptions.setVisibility(8);
                this.primaryOptions.setVisibility(8);
                this.secondaryOptions.setVisibility(0);
                addScaleOptions(this.scaleOptions);
                break;
            case R.id.bezier_unclose /* 2131230834 */:
                this.listener.openSelected();
                break;
        }
    }

    public void setMode(BezierPanel.BezierMode bezierMode) {
        int i;
        SegmentedSelector segmentedSelector = this.bezierMode;
        if (bezierMode == BezierPanel.BezierMode.addP) {
            i = 0;
        } else {
            i = bezierMode == BezierPanel.BezierMode.dragP ? 1 : 2;
        }
        segmentedSelector.setSelected(i);
        OnBezierToolsAction onBezierToolsAction = this.listener;
        if (onBezierToolsAction != null) {
            onBezierToolsAction.setCurrMode(bezierMode);
        }
    }

    public void updateActionsVisibility(int i, boolean z, boolean z2, boolean z3) {
        this.divideButton.setVisibility((z3 || (z && !z2)) ? 8 : 0);
        this.rotButton.setVisibility(i > 1 ? 0 : 8);
        this.scaleButton.setVisibility(i > 1 ? 0 : 8);
        this.closePathButton.setVisibility((i <= 1 || z2 || this.maskMode) ? 8 : 0);
        this.openPathButton.setVisibility((i <= 1 || !z2 || this.maskMode) ? 8 : 0);
    }

    public void updateFor(int i, ArrayList<customBezier> arrayList) {
        if (i >= 0) {
            int i2 = 1;
            if (i > arrayList.size() - 1) {
                return;
            }
            customBezier custombezier = arrayList.get(i);
            this.currBezier.setNumberToView(i + 1);
            this.openPathButton.setVisibility((custombezier.actions.count() <= 1 || !custombezier.closedContour || this.maskMode) ? 8 : 0);
            this.closePathButton.setVisibility((custombezier.actions.count() <= 1 || custombezier.closedContour || this.maskMode) ? 8 : 0);
            this.fillOptions.setVisibility(custombezier.closedContour ? 0 : 8);
            FillInfo fillOptions = custombezier.getFillOptions();
            if (this.fillOptions.getVisibility() == 0) {
                unifiedColor_selector unifiedcolor_selector = this.fill_color_selector;
                if (unifiedcolor_selector != null) {
                    unifiedcolor_selector.setParamsQuietly(fillOptions.getFill_type(), fillOptions.getFill_color(), fillOptions.getFill_gradient());
                }
                slider_ui slider_uiVar = this.fill_opacity;
                if (slider_uiVar != null) {
                    slider_uiVar.setBarValue((int) ((custombezier.fillAlpha / 255.0f) * 100.0f));
                }
            }
            if (this.strokeOptions.getVisibility() == 0) {
                unifiedColor_selector unifiedcolor_selector2 = this.stroke_color_selector;
                if (unifiedcolor_selector2 != null) {
                    unifiedcolor_selector2.setParamsQuietly(fillOptions.getStroke_type(), fillOptions.getStroke_color(), fillOptions.getStroke_gradient());
                }
                slider_ui slider_uiVar2 = this.stroke_opacity;
                if (slider_uiVar2 != null) {
                    slider_uiVar2.setBarValue((int) ((custombezier.strokeAlpha / 255.0f) * 100.0f));
                }
                slider_ui slider_uiVar3 = this.stroke_width;
                if (slider_uiVar3 != null) {
                    slider_uiVar3.setBarValue(custombezier.getFillOptions().getStroke_width());
                }
                if (this.capSelector != null) {
                    Paint.Cap stroke_cap = custombezier.getFillOptions().getStroke_cap();
                    SegmentedSelector segmentedSelector = this.capSelector;
                    if (stroke_cap == Paint.Cap.SQUARE) {
                        i2 = 2;
                    } else if (stroke_cap != Paint.Cap.BUTT) {
                        i2 = 0;
                    }
                    segmentedSelector.setSelected(i2);
                }
            }
            slider_ui slider_uiVar4 = this.scaleSlider;
            if (slider_uiVar4 != null) {
                slider_uiVar4.setBarValue(uniformScale.scaleBezierInverse(custombezier.getCurrScale()));
            }
            slider_ui slider_uiVar5 = this.rotSlider;
            if (slider_uiVar5 != null) {
                slider_uiVar5.setBarValue(custombezier.getCurrRot());
            }
        }
    }
}
