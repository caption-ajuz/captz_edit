package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.support.v4.view.ViewCompat;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.ZoomWidget;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class BezierPanel extends View implements customBezier.OnBezierListener, BezierTools.OnBezierToolsAction, ZoomWidget.OnZoomListener {
    BezierMode currMode;
    public ArrayList<customBezier> customBeziers;
    float defaultOffset;
    float dx;
    float dy;
    public ShapeComponent editShapeReference;
    PointF fingerPos;
    boolean isMotionMove;
    OnBezierPanelAction listener;
    boolean maskMode;
    int maskOffsetCounter;
    boolean needNotifyMaskedObject;
    float objectAngle;
    PointF objectPivot;
    Paint pntBezier;
    Paint pntBezierSelected;
    float prevX;
    float prevY;
    private boolean renderMode;
    ShapeComponent shapeReference;
    TextComponent textReference;
    float zoomF;

    public enum BezierMode {
        addP,
        dragP,
        moveB
    }

    public interface OnBezierPanelAction {
        void pathChanged(int i, boolean z, boolean z2, boolean z3);

        void selectionChanged(int i);

        void updateMode(BezierMode bezierMode);
    }

    interface SelectedBezierAction {
        void doOnBezier(customBezier custombezier);
    }

    public BezierPanel(Context context) {
        super(context);
        this.defaultOffset = commonFuncs.dpToPx(5);
        this.maskMode = false;
        this.isMotionMove = false;
        this.objectAngle = 0.0f;
        this.objectPivot = new PointF();
        this.renderMode = false;
        this.zoomF = 1.0f;
        this.editShapeReference = null;
        this.currMode = BezierMode.addP;
        this.listener = null;
        this.customBeziers = new ArrayList<>();
        this.prevX = 0.0f;
        this.prevY = 0.0f;
        this.dx = 0.0f;
        this.dy = 0.0f;
        this.fingerPos = new PointF();
        this.maskOffsetCounter = 0;
        this.needNotifyMaskedObject = false;
        this.pntBezier = new Paint(1);
        this.pntBezier.setColor(-1);
        this.pntBezier.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntBezier.setStyle(Paint.Style.STROKE);
        this.pntBezierSelected = new Paint(this.pntBezier);
        this.pntBezierSelected.setColor(ViewCompat.MEASURED_STATE_MASK);
        setLayerType(1, null);
    }

    private customBezier getSelectedBezier() {
        return getSelectedBezierAndDo(null);
    }

    private customBezier getSelectedBezierAndDo(SelectedBezierAction selectedBezierAction) {
        customBezier next;
        Iterator<customBezier> it = this.customBeziers.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (next.selected == null);
        if (next != null && selectedBezierAction != null) {
            selectedBezierAction.doOnBezier(next);
        }
        return next;
    }

    private void notifyMaskedObject() {
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent != null) {
            shapeComponent.setBezierMaskPath(getAllPaths());
        }
        TextComponent textComponent = this.textReference;
        if (textComponent != null) {
            textComponent.setBezierMaskPath(getAllPaths());
        }
        this.needNotifyMaskedObject = false;
    }

    private customBezier startEmpty() {
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            it.next().selected = null;
        }
        customBezier custombezier = new customBezier(this);
        this.customBeziers.add(custombezier);
        return custombezier;
    }

    private void startNew(float f, float f2) {
        startEmpty().addPointLast(new PointF(f, f2));
        notifySelectionChanged();
    }

    public void addAfterSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.2
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.addPointAfterSelected();
            }
        });
    }

    public void addFromStringArrayList(ArrayList<String> arrayList, RectF rectF, RectF rectF2, Bundle bundle) {
        if (arrayList != null && rectF != null && rectF2 != null && commonFuncs.isValidRect(rectF) && commonFuncs.isValidRect(rectF2)) {
            customBezier custombezierStartEmpty = startEmpty();
            if (bundle != null) {
                custombezierStartEmpty.setStyleFromBundle(bundle);
            } else {
                custombezierStartEmpty.setStyleForMask();
            }
            custombezierStartEmpty.dataFromStringArrayList(arrayList, -rectF.left, -rectF.top, rectF2.left, rectF2.top, rectF2.width() / rectF.width(), rectF2.height() / rectF.height());
            notifySelectionChanged();
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void addNew() {
        if (!this.maskMode || (this.shapeReference == null && this.textReference == null)) {
            startNewDefault(false);
        } else {
            ShapeComponent shapeComponent = this.shapeReference;
            startNewDefaultForMask(shapeComponent != null ? shapeComponent.getBoundsRect() : this.textReference.getBoundsRect());
        }
    }

    public void clearMe() {
        this.customBeziers.clear();
        this.maskOffsetCounter = 0;
        this.currMode = BezierMode.addP;
        this.listener = null;
        TextComponent textComponent = this.textReference;
        if (textComponent != null) {
            textComponent.restoreRotations();
        }
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent != null) {
            shapeComponent.restoreRotations();
        }
        this.shapeReference = null;
        this.textReference = null;
        ShapeComponent shapeComponent2 = this.editShapeReference;
        if (shapeComponent2 != null) {
            shapeComponent2.unhideTemp();
        }
        this.editShapeReference = null;
        this.objectAngle = 0.0f;
        this.objectPivot.set(0.0f, 0.0f);
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void closeSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.5
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.close(true);
            }
        });
        reportActionability();
        notifySelectionChanged();
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void commitTransform(boolean z) {
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            it.next().commitTransforms(z);
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void copySelected() {
        customBezier selectedBezier = getSelectedBezier();
        if (selectedBezier == null) {
            return;
        }
        customBezier custombezierCopy = selectedBezier.copy(this, this.defaultOffset * 2.0f);
        getSelectedBezier().selected = null;
        custombezierCopy.selectMe();
        this.customBeziers.add(custombezierCopy);
        custombezierCopy.updatePath();
        notifySelectionChanged();
    }

    public void defaultOnSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.3
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.doDefaultPreset(new PointF(BezierPanel.this.getWidth() * 0.5f, BezierPanel.this.getHeight() * 0.5f), BezierPanel.this.getWidth());
            }
        });
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void divideNext() {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.4
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.addPointAfterSelected();
            }
        });
    }

    ArrayList<Path> getAllPaths() {
        ArrayList<Path> arrayList = new ArrayList<>(this.customBeziers.size());
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getPath());
        }
        return arrayList;
    }

    public Bitmap getBitmapFromBezierPanel(int i) {
        Rect rect = new Rect(0, 0, getWidth(), getHeight());
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(rect.width() * i, rect.height() * i, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        float f = i;
        canvas.scale(f, f);
        canvas.translate(rect.left * (-1), rect.top * (-1));
        toggleRenderMode(true);
        draw(canvas);
        toggleRenderMode(false);
        return bitmapCreateBitmap;
    }

    public void initiate() {
        this.objectAngle = 0.0f;
        this.objectPivot.set(0.0f, 0.0f);
        setVisibility(0);
        post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.1
            @Override // java.lang.Runnable
            public void run() {
                BezierPanel.this.startNewDefault(true);
            }
        });
    }

    public void initiateMaskMode(TextComponent textComponent, ShapeComponent shapeComponent) {
        if (textComponent == null && shapeComponent == null) {
            return;
        }
        this.objectAngle = 0.0f;
        this.objectPivot.set(0.0f, 0.0f);
        setVisibility(0);
        this.shapeReference = shapeComponent;
        this.textReference = textComponent;
        if (shapeComponent != null) {
            shapeComponent.tempDisableRotations(false, true, true);
            this.objectAngle = shapeComponent.angle;
            this.objectPivot.set(shapeComponent.getX() + (shapeComponent.width_f * 0.5f), shapeComponent.getY() + (shapeComponent.height_f * 0.5f));
        }
        if (textComponent != null) {
            textComponent.tempDisableRotations(false, true, true);
            this.objectAngle = textComponent.angle;
            this.objectPivot.set(textComponent.getX() + (textComponent.textWidth * 0.5f), textComponent.getY() + (textComponent.textHeight * 0.5f));
        }
        this.currMode = BezierMode.dragP;
        this.maskMode = true;
        RectF boundsRect = shapeComponent != null ? shapeComponent.getBoundsRect() : textComponent.getBoundsRect();
        Bundle bundle = shapeComponent != null ? shapeComponent.bezierMaskBundle : textComponent.bezierMaskBundle;
        if (bundle == null || bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT) == null || bundle.size() < 2) {
            startNewDefaultForMask(boundsRect);
        } else {
            RectF rectFArrToRectF = commonFuncs.arrToRectF(bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT));
            for (String str : bundle.keySet()) {
                if (!appStateConstants.BEZIER_CURVE_RECT.equals(str) && !str.endsWith("st")) {
                    addFromStringArrayList(bundle.getStringArrayList(str), rectFArrToRectF, boundsRect, null);
                }
            }
        }
        if (this.customBeziers.isEmpty()) {
            return;
        }
        selectBezier(this.customBeziers.get(0));
    }

    public boolean isCurrBezierClosed() {
        customBezier selectedBezier = getSelectedBezier();
        return selectedBezier != null && selectedBezier.closedContour;
    }

    public void notifySelectionChanged() {
        customBezier selectedBezier = getSelectedBezier();
        OnBezierPanelAction onBezierPanelAction = this.listener;
        if (onBezierPanelAction != null && selectedBezier != null) {
            onBezierPanelAction.selectionChanged(this.customBeziers.indexOf(selectedBezier));
        }
        invalidate();
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.objectAngle != 0.0f) {
            canvas.save();
            canvas.rotate(this.objectAngle, this.objectPivot.x, this.objectPivot.y);
        }
        for (customBezier custombezier : this.customBeziers) {
            custombezier.drawPath(canvas);
            if (!this.renderMode) {
                custombezier.drawPathPoints(canvas, this.currMode == BezierMode.dragP, false, this.zoomF);
            }
            if (!this.renderMode) {
                custombezier.drawPathPoints(canvas, this.currMode == BezierMode.dragP, true, this.zoomF);
            }
        }
        if (this.objectAngle != 0.0f) {
            canvas.restore();
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x007c  */
    /* JADX WARN: Code duplicated, block: B:26:0x0090  */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        customBezier next;
        this.isMotionMove = motionEvent.getActionMasked() == 2;
        this.fingerPos.set(motionEvent.getX(), motionEvent.getY());
        float f = this.objectAngle;
        if (f != 0.0f) {
            this.fingerPos = commonFuncs.rotateAroundDegrees(this.fingerPos, this.objectPivot, f * (-1.0f));
        }
        float f2 = this.fingerPos.x;
        float f3 = this.fingerPos.y;
        if (this.customBeziers.isEmpty()) {
            startNew(f2, f3);
        }
        customBezier selectedBezier = getSelectedBezier();
        if (selectedBezier == null) {
            return true;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            if (this.currMode == BezierMode.moveB) {
                Iterator<customBezier> it = this.customBeziers.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        next = selectedBezier;
                        break;
                    }
                    next = it.next();
                    if (next.selectPoint(f2, f3, this.zoomF) && next != selectedBezier) {
                        selectedBezier.selected = null;
                        OnBezierPanelAction onBezierPanelAction = this.listener;
                        if (onBezierPanelAction == null) {
                            break;
                        }
                        onBezierPanelAction.selectionChanged(this.customBeziers.indexOf(next));
                        break;
                    }
                }
                next.setDragWhole();
            } else if (this.currMode == BezierMode.dragP) {
                selectedBezier.selectPoint(f2, f3, this.zoomF);
                selectedBezier.setDragTarget(f2, f3, this.zoomF);
                reportActionability();
            } else {
                if (selectedBezier.addPointLast(new PointF(f2, f3))) {
                    reportActionability();
                } else {
                    startNew(f2, f3);
                }
                selectedBezier.setDragTarget(customBezier.DragTarget.currP);
            }
            this.prevX = f2;
            this.prevY = f3;
            this.dx = 0.0f;
            this.dy = 0.0f;
        } else if (actionMasked == 1) {
            setX(0.0f);
            setY(0.0f);
            selectedBezier.resetDragTarget();
            MainActivity.helperClass.motionActionUp();
            if (this.needNotifyMaskedObject) {
                notifyMaskedObject();
            }
        } else if (actionMasked == 2) {
            this.dx = f2 - this.prevX;
            this.dy = f3 - this.prevY;
            this.prevX = f2;
            this.prevY = f3;
            selectedBezier.dragCurrent(this.dx, this.dy);
        } else if (actionMasked == 3) {
            setX(0.0f);
            setY(0.0f);
            selectedBezier.resetDragTarget();
            MainActivity.helperClass.motionActionUp();
            if (this.needNotifyMaskedObject) {
                notifyMaskedObject();
            }
        }
        return true;
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void openSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.6
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.close(false);
            }
        });
        reportActionability();
        notifySelectionChanged();
    }

    @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.OnBezierListener
    public void pathChanged(customBezier custombezier) {
        invalidate();
        if (this.isMotionMove) {
            this.needNotifyMaskedObject = true;
        } else {
            notifyMaskedObject();
        }
    }

    public Bundle pathsToBundle(boolean z) {
        ArrayList<customBezier> arrayList = this.customBeziers;
        if (arrayList == null || arrayList.isEmpty()) {
            return null;
        }
        Bundle bundle = new Bundle(this.customBeziers.size());
        int i = 0;
        for (customBezier custombezier : this.customBeziers) {
            ArrayList<String> arrayList2 = new ArrayList<>();
            custombezier.addToArrayList(arrayList2, z);
            if (z) {
                bundle.putBundle(String.valueOf(i) + "st", custombezier.styleToBundle());
            }
            bundle.putStringArrayList(String.valueOf(i), arrayList2);
            i++;
        }
        return bundle;
    }

    public void prepareEdit(ShapeComponent shapeComponent) {
        this.editShapeReference = shapeComponent;
    }

    public void removeSelected() {
        customBezier selectedBezier = getSelectedBezier();
        if (selectedBezier == null) {
            return;
        }
        if (!this.maskMode || selectedBezier.getCount() >= 3) {
            if ((this.customBeziers.size() >= 2 || selectedBezier.actions.count() >= 2) && !selectedBezier.removeSelected()) {
                this.customBeziers.remove(selectedBezier);
                if (!this.customBeziers.isEmpty()) {
                    ArrayList<customBezier> arrayList = this.customBeziers;
                    selectBezier(arrayList.get(arrayList.size() - 1));
                }
                notifySelectionChanged();
                invalidate();
            }
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void removeSelectedBezier() {
        int iIndexOf;
        if (this.customBeziers.size() >= 2 && (iIndexOf = this.customBeziers.indexOf(getSelectedBezier())) != -1) {
            int iMin = iIndexOf - 1;
            if (iMin < 0) {
                iMin = Math.min(this.customBeziers.size() - 1, iIndexOf + 1);
            }
            this.customBeziers.get(iMin).selectMe();
            this.customBeziers.remove(iIndexOf);
            notifySelectionChanged();
            notifyMaskedObject();
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void removeSelectedPoint() {
        removeSelected();
        reportActionability();
    }

    void reportActionability() {
        customBezier selectedBezier = getSelectedBezier();
        OnBezierPanelAction onBezierPanelAction = this.listener;
        if (onBezierPanelAction == null || selectedBezier == null) {
            return;
        }
        int count = selectedBezier.getCount();
        boolean z = true;
        boolean z2 = selectedBezier.selected == selectedBezier.actions.tail;
        boolean z3 = selectedBezier.closedContour;
        if (this.currMode != BezierMode.moveB) {
            z = false;
        }
        onBezierPanelAction.pathChanged(count, z2, z3, z);
    }

    public void restoreOptions() {
        clearMe();
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void rotateBezier(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.14
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.rotate(i);
            }
        });
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void scaleBezier(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.13
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.scale(i);
            }
        });
    }

    void selectBezier(customBezier custombezier) {
        for (customBezier custombezier2 : this.customBeziers) {
            if (custombezier2 != custombezier) {
                custombezier2.selected = null;
            } else {
                custombezier2.selectMe();
            }
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void selectNextBezier() {
        boolean z = false;
        for (int i = 0; i < this.customBeziers.size() - 1; i++) {
            if (this.customBeziers.get(i).selected != null) {
                this.customBeziers.get(i).selected = null;
                this.customBeziers.get(i + 1).selectMe();
                z = true;
                break;
            }
        }
        if (z) {
            notifySelectionChanged();
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void selectPrevBezier() {
        boolean z = true;
        int size = this.customBeziers.size() - 1;
        while (true) {
            if (size <= 0) {
                z = false;
                break;
            } else {
                if (this.customBeziers.get(size).selected != null) {
                    this.customBeziers.get(size).selected = null;
                    this.customBeziers.get(size - 1).selectMe();
                    break;
                }
                size--;
            }
        }
        if (z) {
            notifySelectionChanged();
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void setCurrMode(BezierMode bezierMode) {
        this.currMode = bezierMode;
        reportActionability();
        invalidate();
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void setFill(final int i, final int i2, final GradientMaker.GradientFill gradientFill) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.8
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    custombezier.fillAlpha = Color.alpha(i2);
                } else {
                    custombezier.fillAlpha = 255;
                }
                custombezier.getFillOptions().setFill_color(i2);
                custombezier.getFillOptions().setFill_gradient(gradientFill);
                custombezier.getFillOptions().setFill_type(i);
                BezierPanel.this.invalidate();
            }
        });
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void setFillOpacity(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.7
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.fillAlpha = i;
                BezierPanel.this.invalidate();
            }
        });
    }

    public void setListener(OnBezierPanelAction onBezierPanelAction) {
        this.listener = onBezierPanelAction;
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void setStroke(final int i, final int i2, final GradientMaker.GradientFill gradientFill) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.11
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    custombezier.strokeAlpha = Color.alpha(i2);
                } else {
                    custombezier.strokeAlpha = 255;
                }
                custombezier.getFillOptions().setStroke_color(i2);
                custombezier.getFillOptions().setStroke_gradient(gradientFill);
                custombezier.getFillOptions().setStroke_type(i);
                BezierPanel.this.invalidate();
            }
        });
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void setStrokeCap(final Paint.Cap cap) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.12
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.getFillOptions().setStroke_cap(cap);
                BezierPanel.this.invalidate();
            }
        });
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void setStrokeOpacity(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.10
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.strokeAlpha = i;
                BezierPanel.this.invalidate();
            }
        });
    }

    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction
    public void setStrokeWidth(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.9
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction
            public void doOnBezier(customBezier custombezier) {
                custombezier.getFillOptions().setStroke_width(i);
                custombezier.updatedGeometry = true;
                BezierPanel.this.invalidate();
            }
        });
    }

    public void startNewDefault(boolean z) {
        ShapeComponent shapeComponent;
        if (z && (shapeComponent = this.editShapeReference) != null && shapeComponent.bezierShapeBundle != null) {
            RectF rectF = new RectF(0.0f, 0.0f, MainActivity.helperClass.getContainerWidth(), MainActivity.helperClass.getContainerHeight());
            Bundle bundle = this.editShapeReference.bezierShapeBundle;
            if (bundle != null && bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT) != null && bundle.size() >= 2) {
                RectF rectFArrToRectF = commonFuncs.arrToRectF(bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT));
                for (String str : bundle.keySet()) {
                    if (!appStateConstants.BEZIER_CURVE_RECT.equals(str) && !str.endsWith("st")) {
                        addFromStringArrayList(bundle.getStringArrayList(str), rectFArrToRectF, rectF, bundle.getBundle(str + "st"));
                    }
                }
                if (!this.customBeziers.isEmpty()) {
                    selectBezier(this.customBeziers.get(0));
                }
                OnBezierPanelAction onBezierPanelAction = this.listener;
                if (onBezierPanelAction != null) {
                    onBezierPanelAction.updateMode(BezierMode.dragP);
                }
                notifySelectionChanged();
                return;
            }
        }
        float width = getWidth();
        PointF pointF = new PointF(width * 0.5f, getHeight() * 0.5f);
        int i = 0;
        boolean z2 = false;
        while (true) {
            int i2 = i + 1;
            if (i >= 100 || z2) {
                break;
            }
            Iterator<customBezier> it = this.customBeziers.iterator();
            while (true) {
                if (it.hasNext()) {
                    if (it.next().isStillDefault(pointF, width)) {
                        pointF.set((pointF.x + this.defaultOffset) % getWidth(), (pointF.y + (this.defaultOffset * 3.0f)) % getHeight());
                        z2 = false;
                        break;
                    }
                } else {
                    z2 = true;
                    break;
                }
            }
            i = i2;
        }
        startEmpty().doDefaultPreset(pointF, width);
        notifySelectionChanged();
    }

    public void startNewDefaultForMask(RectF rectF) {
        if (rectF == null) {
            return;
        }
        customBezier styleForMask = startEmpty().setStyleForMask();
        float f = this.defaultOffset;
        int i = this.maskOffsetCounter;
        this.maskOffsetCounter = i + 1;
        styleForMask.doDefaultPresetMask(rectF, f * i);
        notifySelectionChanged();
    }

    public void toggleRenderMode(boolean z) {
        this.renderMode = z;
    }

    @Override // com.imaginstudio.imagetools.pixellab.ZoomWidget.OnZoomListener
    public void zoomChanged(float f) {
        this.zoomF = f;
        invalidate();
    }
}
