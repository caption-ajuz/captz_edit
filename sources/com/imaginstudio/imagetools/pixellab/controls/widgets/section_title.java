package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.imaginstudio.imagetools.pixellab.R;

/* JADX INFO: loaded from: classes.dex */
public class section_title extends LinearLayout {
    public section_title(Context context, AttributeSet attributeSet) {
        String string;
        super(context, attributeSet);
        if (attributeSet != null) {
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.section_title);
            string = typedArrayObtainStyledAttributes.getString(0);
            typedArrayObtainStyledAttributes.recycle();
        } else {
            string = "";
        }
        init(string);
    }

    public section_title(Context context, String str) {
        super(context);
        init(str);
    }

    void init(String str) {
        inflate(getContext(), R.layout.section_title_ui, this);
        ((TextView) findViewById(R.id.section_name)).setText(str);
    }
}
