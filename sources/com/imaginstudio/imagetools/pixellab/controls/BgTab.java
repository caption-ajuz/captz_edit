package com.imaginstudio.imagetools.pixellab.controls;

import android.os.Bundle;
import android.support.v4.app.Fragment;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.undo.History;

/* JADX INFO: loaded from: classes.dex */
public class BgTab extends Fragment {
    View v;

    void addClickListenersTo(ViewGroup viewGroup) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof option_ui) {
                final option_ui option_uiVar = (option_ui) childAt;
                option_uiVar.setActionEvent(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.BgTab.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        ((MainActivity) BgTab.this.getActivity()).doActionFor(option_uiVar.actionDo, History.ComponentType.bg);
                    }
                });
            }
        }
    }

    @Override // android.support.v4.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.v = layoutInflater.inflate(R.layout.fragment_bg_tab, viewGroup, false);
        addClickListenersTo((ViewGroup) this.v.findViewById(R.id.bg_controls));
        boolean hasBitmapBg = (getActivity() instanceof MainActivity) && ((MainActivity) getActivity()).hasBitmapBg();
        toggleCropButton(hasBitmapBg);
        return this.v;
    }

    public void toggleCropButton(boolean z) {
        option_ui option_uiVar;
        View view = this.v;
        if (view == null) {
            return;
        }
        option_uiVar = (option_ui) view.findViewById(R.id.ui_bg_crop);
        if (option_uiVar != null) {
            option_uiVar.setClickEnabled(z);
        }
        option_ui selectSubjectBtn = (option_ui) this.v.findViewById(R.id.ui_bg_select_subject);
        if (selectSubjectBtn != null) {
            selectSubjectBtn.setVisibility(View.GONE);
            selectSubjectBtn.setClickEnabled(false);
        }
    }
}
