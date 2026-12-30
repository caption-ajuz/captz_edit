package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import com.imaginstudio.imagetools.pixellab.R;

/* JADX INFO: loaded from: classes.dex */
public class seekArc_ui extends LinearLayout {
    SeekArc arc;

    public seekArc_ui(Context context, int i, SeekArc.OnSeekArcChangeListener onSeekArcChangeListener) {
        super(context);
        inflate(getContext(), R.layout.arcseek_ui, this);
        this.arc = (SeekArc) findViewById(R.id.seeker);
        this.arc.setProgress(i);
        this.arc.setmProgressShow(false);
        this.arc.setOnSeekArcChangeListener(onSeekArcChangeListener);
        this.arc.setTouchInSide(false);
    }

    public void ignoreInterceptTouchFor(ScrollView scrollView) {
        this.arc.setIgnoreTouchFor(scrollView);
    }
}
