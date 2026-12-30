package com.imaginstudio.imagetools.pixellab.controls;

import android.os.Bundle;
import android.support.v4.app.Fragment;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.undo.History;

/* JADX INFO: loaded from: classes.dex */
public class ShapesTab extends Fragment {
    View v;

    void addClickListenersTo(ViewGroup viewGroup) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof option_ui) {
                final option_ui option_uiVar = (option_ui) childAt;
                option_uiVar.setActionEvent(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.ShapesTab.1
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        ((MainActivity) ShapesTab.this.getActivity()).doActionFor(option_uiVar.actionDo, History.ComponentType.shape);
                    }
                });
            }
        }
    }

    @Override // android.support.v4.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
    }

    @Override // android.support.v4.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        this.v = layoutInflater.inflate(R.layout.fragment_shapes_tab, viewGroup, false);
        ViewGroup viewGroup2 = (ViewGroup) this.v.findViewById(R.id.shape_unselected);
        ViewGroup viewGroup3 = (ViewGroup) this.v.findViewById(R.id.shape_selected);
        addClickListenersTo(viewGroup2);
        addClickListenersTo(viewGroup3);
        if (getActivity() instanceof MainActivity) {
            MainActivity activity = (MainActivity) getActivity();
            ShapeComponent currentShape = activity.textContain != null ? activity.textContain.getCurrentShape() : null;
            togglePanels(currentShape != null, currentShape != null ? currentShape.getShapeType() : -1);
        } else {
            togglePanels(false, -1);
        }
        return this.v;
    }

    public void togglePanels(boolean z, int i) {
        View view = this.v;
        if (view != null) {
            View viewFindViewById = view.findViewById(R.id.shape_unselected);
            View viewFindViewById2 = this.v.findViewById(R.id.shape_selected);
            this.v.findViewById(R.id.ui_shape_reselect).setVisibility((i == ShapeComponent.SHAPE_TYPE_GALLERY || i == ShapeComponent.SHAPE_TYPE_STICKER) ? 0 : 8);
            View selectSubjectView = this.v.findViewById(R.id.ui_shape_select_subject);
            if (selectSubjectView != null) {
                boolean isGalleryImage = z && i == ShapeComponent.SHAPE_TYPE_GALLERY;
                selectSubjectView.setVisibility(isGalleryImage ? View.VISIBLE : View.GONE);
                if (selectSubjectView instanceof option_ui) {
                    ((option_ui) selectSubjectView).setClickEnabled(isGalleryImage);
                }
            }
            this.v.findViewById(R.id.ui_shape_edit_bezier).setVisibility(i == ShapeComponent.SHAPE_TYPE_BEZIER ? 0 : 8);
            this.v.findViewById(R.id.ui_shape_edit_shape).setVisibility(i == ShapeComponent.SHAPE_TYPE_SHAPE ? 0 : 8);
            this.v.findViewById(R.id.ui_shape_edit_arrow).setVisibility(i == ShapeComponent.SHAPE_TYPE_ARROW ? 0 : 8);
            viewFindViewById.setVisibility(!z ? 0 : 8);
            viewFindViewById2.setVisibility(z ? 0 : 8);
        }
    }
}
