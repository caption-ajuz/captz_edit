package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.HorizontalScrollView;
import android.widget.LinearLayout;
import com.imaginstudio.imagetools.pixellab.R;

/* JADX INFO: loaded from: classes.dex */
public class scrollableLinearLayout extends HorizontalScrollView {
    LinearLayout addHere;

    public scrollableLinearLayout(Context context) {
        super(context);
        init();
    }

    public scrollableLinearLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    public void add(View view, LinearLayout.LayoutParams layoutParams) {
        this.addHere.addView(view, layoutParams);
    }

    void init() {
        inflate(getContext(), R.layout.linear_scrollview, this);
        this.addHere = (LinearLayout) findViewById(R.id.addHere);
    }
}
