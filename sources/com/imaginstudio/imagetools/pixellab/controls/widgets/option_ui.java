package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;
import android.widget.ImageButton;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.imaginstudio.imagetools.pixellab.R;

/* JADX INFO: loaded from: classes.dex */
public class option_ui extends RelativeLayout {
    public int actionDo;
    ImageButton iconShow;
    TextView labelShow;
    boolean square;

    public option_ui(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.square = false;
        inflate(getContext(), R.layout.option_ui, this);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.option_ui);
        this.iconShow = (ImageButton) findViewById(R.id.option_ui_icon);
        this.iconShow.setColorFilter(Color.parseColor("#6f6f6f"));
        this.labelShow = (TextView) findViewById(R.id.option_ui_label);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(1);
        this.square = typedArrayObtainStyledAttributes.getBoolean(3, false);
        if (this.square) {
            this.iconShow.setBackgroundDrawable(getResources().getDrawable(R.drawable.dark_flat_button_style));
        }
        if (drawable != null) {
            this.iconShow.setImageDrawable(drawable);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(2, false) || typedArrayObtainStyledAttributes.getText(4) == null) {
            this.labelShow.setVisibility(8);
        } else {
            this.labelShow.setText(typedArrayObtainStyledAttributes.getText(4));
        }
        this.actionDo = typedArrayObtainStyledAttributes.getInt(0, 0);
        typedArrayObtainStyledAttributes.recycle();
    }

    @Override // android.view.ViewGroup, android.view.View
    protected void dispatchDraw(Canvas canvas) {
        super.dispatchDraw(canvas);
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    public void setActionEvent(View.OnClickListener onClickListener) {
        this.iconShow.setOnClickListener(onClickListener);
    }

    public void setClickEnabled(boolean z) {
        setAlpha(z ? 1.0f : 0.5f);
        this.iconShow.setEnabled(z);
    }
}
