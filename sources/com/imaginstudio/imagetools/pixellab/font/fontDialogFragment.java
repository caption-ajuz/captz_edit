package com.imaginstudio.imagetools.pixellab.font;

import android.os.Bundle;
import android.support.v4.app.DialogFragment;
import android.support.v4.view.ViewPager;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ScrollView;
import com.imaginstudio.imagetools.pixellab.GoogleTabStrip.SlidingTabLayout;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;

/* JADX INFO: loaded from: classes.dex */
public class fontDialogFragment extends DialogFragment {
    fontDialogInterface fo = null;
    private int initSelEnd = -1;
    private int initSelStart = -1;
    private spansIntervals previewFonts;
    private String previewText;
    private SlidingTabLayout titleStrip;
    private View view;
    private ViewPager viewPager;

    public interface fontDialogInterface {
        void onOkButton(spansIntervals spansintervals);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public spansIntervals getResultingFonts() {
        return ((textSelector) this.view.findViewById(R.id.textFont)).getFontsIds();
    }

    @Override // android.support.v4.app.DialogFragment, android.support.v4.app.Fragment
    public void onActivityCreated(Bundle bundle) {
        super.onActivityCreated(bundle);
        if (this.previewFonts == null || this.previewText == null) {
            dismiss();
        }
        this.viewPager = (ViewPager) this.view.findViewById(R.id.fonts_pager);
        this.titleStrip = (SlidingTabLayout) this.view.findViewById(R.id.fonts_titleStrip);
        ((textSelector) this.view.findViewById(R.id.textFont)).setFonts(this.previewFonts);
        textSelector textselector = (textSelector) this.view.findViewById(R.id.textFont);
        textselector.updateText(this.previewText);
        if (this.initSelStart >= 0 && this.initSelEnd > this.initSelStart) {
            textselector.setSelection(this.initSelStart, this.initSelEnd);
        }
        this.viewPager.setAdapter(new FontDialogPagerAdapter(getChildFragmentManager(), getActivity().getApplicationContext(), (textSelector) this.view.findViewById(R.id.textFont)));
        this.titleStrip.setDistributeEvenly(true);
        this.titleStrip.setViewPager(this.viewPager);
    }

    @Override // android.support.v4.app.DialogFragment, android.support.v4.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // android.support.v4.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.view = layoutInflater.inflate(R.layout.font_dialog, viewGroup);
        getDialog().requestWindowFeature(1);
        getDialog().getWindow().setFlags(1024, 1024);
        ((textSelector) this.view.findViewById(R.id.textFont)).setParentTouchInterceptor((ScrollView) this.view.findViewById(R.id.textFontScroll));
        Button button = (Button) this.view.findViewById(R.id.font_dialog_ok);
        Button button2 = (Button) this.view.findViewById(R.id.font_dialog_cancel);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontDialogFragment.1
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (fontDialogFragment.this.fo != null) {
                    fontDialogFragment.this.fo.onOkButton(fontDialogFragment.this.getResultingFonts());
                }
                fontDialogFragment.this.dismiss();
            }
        });
        button2.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.font.fontDialogFragment.2
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                fontDialogFragment.this.dismiss();
            }
        });
        return this.view;
    }

    @Override // android.support.v4.app.DialogFragment, android.support.v4.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
    }

    @Override // android.support.v4.app.DialogFragment, android.support.v4.app.Fragment
    public void onSaveInstanceState(Bundle bundle) {
    }

    @Override // android.support.v4.app.DialogFragment, android.support.v4.app.Fragment
    public void onStart() {
        super.onStart();
        try {
            getDialog().getWindow().setLayout(-1, -1);
            getDialog().getWindow().setFlags(1024, 1024);
        } catch (Exception unused) {
        }
    }

    @Override // android.support.v4.app.Fragment
    public void onViewCreated(View view, Bundle bundle) {
        super.onViewCreated(view, bundle);
    }

    public void setInitParams(String str, spansIntervals spansintervals) {
        this.previewText = str;
        this.previewFonts = spansintervals;
    }

    public void setInitialSelection(int i, int i2) {
        this.initSelStart = i;
        this.initSelEnd = i2;
    }

    public void setInterface(fontDialogInterface fontdialoginterface) {
        this.fo = fontdialoginterface;
    }
}
