package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.undo.History;
import java.io.File;
import java.security.SecureRandom;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class textContainer extends RelativeLayout implements TextComponent.OnSelectEventListener, ShapeComponent.OnSelectEventListener_shape {
    public static final String AB = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz";
    public int curr_id;
    public int curr_id_shape;
    int lastInserted;
    int lastInserted_shape;
    OnLayersListener layersListener;
    OnSelectionChangedListener mSelectionListener;
    public Map<Integer, ShapeComponent> shapes;
    public Map<Integer, TextComponent> texts;
    int touchDownId;
    public boolean willResize;
    private boolean renderModeActive = false;
    private final Paint clipLayerPaint = new Paint();
    private final RectF tmpBaseBounds = new RectF();
    private final RectF tmpClipBounds = new RectF();
    private final RectF tmpIntersect = new RectF();
    private final Rect tmpCanvasClip = new Rect();
    private final RectF tmpLocalBounds = new RectF();
    private final HashMap<AbstractComponent, Bundle> groupMovePreBundles = new HashMap<>();
    static SecureRandom rnd = new SecureRandom();
    static final int abLength = 62;

    /**
     * Hybrid Clipping Relationship Engine enforcing Photoshop-style group rules
     * over flat {@code isClipped} flags stored on each layer component.
     */
    public static class ClippingRelationshipEngine {
        public static boolean isClippedView(View view) {
            return (view instanceof AbstractComponent) && ((AbstractComponent) view).isClipped;
        }

        public static boolean isHiddenView(View view) {
            return (view instanceof AbstractComponent) && ((AbstractComponent) view).isLayerHidden();
        }

        public static String getGroupId(View view) {
            if (view instanceof AbstractComponent) {
                String gid = ((AbstractComponent) view).groupId;
                return (gid != null && !gid.isEmpty()) ? gid : null;
            }
            return null;
        }

        public static boolean hasAnyClipping(textContainer container) {
            if (container == null) {
                return false;
            }
            int count = container.getChildCount();
            for (int i = 1; i < count; i++) {
                if (isClippedView(container.getChildAt(i))) {
                    return true;
                }
            }
            return false;
        }

        /**
         * Returns the nearest layer index at or below {@code idx} with {@code isClipped == false}.
         */
        public static int getBaseIndex(textContainer container, int idx) {
            if (container == null) {
                return -1;
            }
            int count = container.getChildCount();
            if (idx < 0 || idx >= count) {
                return -1;
            }
            for (int i = idx; i >= 0; i--) {
                if (!isClippedView(container.getChildAt(i))) {
                    return i;
                }
            }
            return 0;
        }

        /**
         * Returns inclusive range {@code [baseIdx, lastContiguousClippedIdx]} for the clipping group.
         */
        public static int[] getClippedGroupRange(textContainer container, int baseIdx) {
            if (container == null) {
                return null;
            }
            int count = container.getChildCount();
            if (baseIdx < 0 || baseIdx >= count) {
                return null;
            }
            int resolvedBase = isClippedView(container.getChildAt(baseIdx)) ? getBaseIndex(container, baseIdx) : baseIdx;
            if (resolvedBase < 0) {
                return null;
            }
            int end = resolvedBase;
            while (end + 1 < count && isClippedView(container.getChildAt(end + 1))) {
                end++;
            }
            return new int[]{resolvedBase, end};
        }

        public static boolean isBaseWithClipped(textContainer container, int idx) {
            if (container == null) {
                return false;
            }
            int count = container.getChildCount();
            return idx >= 0 && idx + 1 < count && !isClippedView(container.getChildAt(idx)) && isClippedView(container.getChildAt(idx + 1));
        }

        /**
         * Hiding a Base Layer hides its entire clipped group; hiding a single clipped layer hides only that layer.
         */
        public static boolean isEffectivelyHidden(textContainer container, int idx) {
            if (container == null || idx < 0 || idx >= container.getChildCount()) {
                return true;
            }
            if (isHiddenView(container.getChildAt(idx))) {
                return true;
            }
            if (isClippedView(container.getChildAt(idx))) {
                int baseIdx = getBaseIndex(container, idx);
                if (baseIdx >= 0 && isHiddenView(container.getChildAt(baseIdx))) {
                    return true;
                }
            }
            return false;
        }

        /**
         * Enforces core invariant: bottom-most layer (index 0) can never be clipped.
         */
        public static void enforceInvariants(textContainer container) {
            if (container == null || container.getChildCount() == 0) {
                return;
            }
            View bottom = container.getChildAt(0);
            if (bottom instanceof AbstractComponent) {
                ((AbstractComponent) bottom).isClipped = false;
            }
        }

        /**
         * Ensures no phantom 1-member groups exist after deletions or undo.
         */
        public static void enforceGroupInvariants(textContainer container) {
            if (container == null || container.getChildCount() == 0) {
                return;
            }
            HashMap<String, Integer> counts = new HashMap<>();
            int count = container.getChildCount();
            for (int i = 0; i < count; i++) {
                String gid = getGroupId(container.getChildAt(i));
                if (gid != null) {
                    Integer cur = counts.get(gid);
                    counts.put(gid, cur == null ? 1 : cur + 1);
                }
            }
            for (int i = 0; i < count; i++) {
                View child = container.getChildAt(i);
                String gid = getGroupId(child);
                if (gid != null) {
                    Integer c = counts.get(gid);
                    if (c == null || c < 2) {
                        ((AbstractComponent) child).groupId = null;
                    }
                }
            }
        }

        public static ArrayList<AbstractComponent> collectDirectClippedChildren(textContainer container, int baseIdx) {
            ArrayList<AbstractComponent> list = new ArrayList<>();
            if (container == null || baseIdx < 0 || baseIdx >= container.getChildCount()) {
                return list;
            }
            if (isClippedView(container.getChildAt(baseIdx))) {
                return list;
            }
            int count = container.getChildCount();
            for (int i = baseIdx + 1; i < count; i++) {
                View child = container.getChildAt(i);
                if (!isClippedView(child)) {
                    break;
                }
                list.add((AbstractComponent) child);
            }
            return list;
        }

        private static int snapOutsideGroup(ArrayList<View> list, int pos, boolean movingUp) {
            if (pos <= 0 || pos >= list.size()) {
                return pos;
            }
            if (isClippedView(list.get(pos))) {
                int gStart = pos;
                while (gStart > 0 && isClippedView(list.get(gStart))) {
                    gStart--;
                }
                int gEnd = pos;
                while (gEnd + 1 < list.size() && isClippedView(list.get(gEnd + 1))) {
                    gEnd++;
                }
                int distBelow = pos - gStart;
                int distAbove = (gEnd + 1) - pos;
                if (distBelow < distAbove) {
                    return gStart;
                }
                if (distAbove < distBelow) {
                    return gEnd + 1;
                }
                return movingUp ? (gEnd + 1) : gStart;
            }
            // Also avoid splitting a contiguous non-destructive groupId block
            String prevGid = getGroupId(list.get(pos - 1));
            String curGid = getGroupId(list.get(pos));
            if (prevGid != null && prevGid.equals(curGid)) {
                int gStart = pos - 1;
                while (gStart > 0 && prevGid.equals(getGroupId(list.get(gStart - 1)))) {
                    gStart--;
                }
                int gEnd = pos;
                while (gEnd + 1 < list.size() && prevGid.equals(getGroupId(list.get(gEnd + 1)))) {
                    gEnd++;
                }
                int distBelow = pos - gStart;
                int distAbove = (gEnd + 1) - pos;
                if (distBelow < distAbove) {
                    return gStart;
                }
                if (distAbove < distBelow) {
                    return gEnd + 1;
                }
                return movingUp ? (gEnd + 1) : gStart;
            }
            return pos;
        }

        /**
         * Reorders a single clipped layer, a base+clipped chain, or a whole non-destructive group
         * while preventing group/clipping splitting and auto-releasing invalid clips.
         */
        public static void moveLayerOrGroup(textContainer container, View movedView, int requestedIndex, boolean recordHistory) {
            if (container == null || movedView == null) {
                return;
            }
            int count = container.getChildCount();
            if (count <= 1) {
                enforceInvariants(container);
                return;
            }
            int fromIdx = container.indexOfChild(movedView);
            if (fromIdx < 0) {
                return;
            }
            int clampedReq = Math.max(0, Math.min(count - 1, requestedIndex));

            ArrayList<View> all = new ArrayList<>(count);
            for (int i = 0; i < count; i++) {
                all.add(container.getChildAt(i));
            }

            String movedGid = getGroupId(movedView);
            boolean moveWholeGroupId = false;
            int grpMinIdx = -1;
            int grpMaxIdx = -1;
            if (movedGid != null) {
                for (int i = 0; i < count; i++) {
                    if (movedGid.equals(getGroupId(all.get(i)))) {
                        if (grpMinIdx == -1) {
                            grpMinIdx = i;
                        }
                        grpMaxIdx = i;
                    }
                }
                // Move whole group block when dragged outside the group's span
                if (grpMinIdx != -1 && (clampedReq < grpMinIdx || clampedReq > grpMaxIdx)) {
                    moveWholeGroupId = true;
                }
            }

            ArrayList<View> result = new ArrayList<>(count);
            boolean movedIsClipped = isClippedView(movedView);
            boolean releasedByMove = false;
            Bundle preReleaseBundle = null;

            if (moveWholeGroupId) {
                ArrayList<View> block = new ArrayList<>();
                ArrayList<View> remaining = new ArrayList<>();
                int firstBlockIdx = -1;
                int removedBeforeReq = 0;
                int scanIdx = 0;
                while (scanIdx < count) {
                    int[] unitRange = getClippedGroupRange(container, scanIdx);
                    int uStart = unitRange[0];
                    int uEnd = unitRange[1];
                    boolean unitBelongsToGroup = false;
                    for (int c = uStart; c <= uEnd; c++) {
                        if (movedGid.equals(getGroupId(all.get(c)))) {
                            unitBelongsToGroup = true;
                            break;
                        }
                    }
                    for (int c = uStart; c <= uEnd; c++) {
                        View v = all.get(c);
                        if (unitBelongsToGroup) {
                            if (firstBlockIdx == -1) {
                                firstBlockIdx = c;
                            }
                            block.add(v);
                            if (c <= clampedReq) {
                                removedBeforeReq++;
                            }
                        } else {
                            remaining.add(v);
                        }
                    }
                    scanIdx = uEnd + 1;
                }
                int rawPos = clampedReq > firstBlockIdx ? ((clampedReq - removedBeforeReq) + 1) : clampedReq;
                int insertPos = Math.max(0, Math.min(remaining.size(), rawPos));
                insertPos = snapOutsideGroup(remaining, insertPos, clampedReq > firstBlockIdx);
                result.addAll(remaining);
                result.addAll(insertPos, block);
            } else if (movedIsClipped) {
                int baseIdx = getBaseIndex(container, fromIdx);
                View baseView = container.getChildAt(baseIdx);
                ArrayList<View> remaining = new ArrayList<>(all);
                remaining.remove(fromIdx);

                int newBaseIdx = remaining.indexOf(baseView);
                int newEndIdx = newBaseIdx;
                while (newEndIdx + 1 < remaining.size() && isClippedView(remaining.get(newEndIdx + 1))) {
                    newEndIdx++;
                }

                int insertPos = Math.max(0, Math.min(remaining.size(), clampedReq));
                boolean staysInOwnGroup = newBaseIdx >= 0 && insertPos >= newBaseIdx + 1 && insertPos <= newEndIdx + 1;
                if (!staysInOwnGroup || insertPos == 0) {
                    releasedByMove = true;
                    if (recordHistory && movedView instanceof AbstractComponent) {
                        preReleaseBundle = saveComponentBundle(movedView);
                    }
                    insertPos = snapOutsideGroup(remaining, insertPos, clampedReq > fromIdx);
                }

                result.addAll(remaining);
                result.add(insertPos, movedView);
            } else {
                int[] range = getClippedGroupRange(container, fromIdx);
                int groupStart = range[0];
                int groupEnd = range[1];
                int groupSize = (groupEnd - groupStart) + 1;

                ArrayList<View> block = new ArrayList<>(groupSize);
                ArrayList<View> remaining = new ArrayList<>(count - groupSize);
                for (int i = 0; i < count; i++) {
                    if (i >= groupStart && i <= groupEnd) {
                        block.add(all.get(i));
                    } else {
                        remaining.add(all.get(i));
                    }
                }

                int rawPos = clampedReq > groupStart ? ((clampedReq - groupSize) + 1) : clampedReq;
                int insertPos = Math.max(0, Math.min(remaining.size(), rawPos));
                insertPos = snapOutsideGroup(remaining, insertPos, clampedReq > groupStart);

                result.addAll(remaining);
                result.addAll(insertPos, block);
            }

            if (releasedByMove && movedView instanceof AbstractComponent) {
                if (preReleaseBundle != null && container.mSelectionListener != null) {
                    if (movedView instanceof TextComponent) {
                        container.mSelectionListener.onTextGeometryChanged(preReleaseBundle, ((TextComponent) movedView).reference);
                    } else if (movedView instanceof ShapeComponent) {
                        container.mSelectionListener.onShapeGeometryChanged(preReleaseBundle, ((ShapeComponent) movedView).reference);
                    }
                }
                ((AbstractComponent) movedView).isClipped = false;
            }

            boolean orderChanged = false;
            for (int i = 0; i < count; i++) {
                if (result.get(i) != all.get(i)) {
                    orderChanged = true;
                    break;
                }
            }

            if (recordHistory && orderChanged && container.mSelectionListener != null) {
                String ref = getComponentReference(movedView);
                if (ref != null) {
                    container.mSelectionListener.onObjectZChanged(ref, fromIdx);
                }
            }

            if (orderChanged) {
                for (int i = count - 1; i >= 0; i--) {
                    container.detachViewFromParent(i);
                }
                for (int i = 0; i < count; i++) {
                    View v = result.get(i);
                    container.attachViewToParent(v, i, v.getLayoutParams());
                }
            }

            enforceInvariants(container);
            container.invalidate();
            container.notifyLayersOrderChanged();
        }
    }

    private static Bundle saveComponentBundle(View view) {
        if (view instanceof TextComponent) {
            return ((TextComponent) view).saveToBundle();
        }
        if (view instanceof ShapeComponent) {
            return ((ShapeComponent) view).saveToBundle();
        }
        return null;
    }

    private static String getComponentReference(View view) {
        if (view instanceof TextComponent) {
            return ((TextComponent) view).reference;
        }
        if (view instanceof ShapeComponent) {
            return ((ShapeComponent) view).reference;
        }
        return null;
    }

    public interface OnLayersListener {
        void objectCountChanged();

        void objectZChange();
    }

    public interface OnSelectionChangedListener {
        void objectTouch();

        void onObjectZChanged(String str, int i);

        void onShapeCreate(String str);

        void onShapeDelete(Bundle bundle, int i, String str);

        void onShapeGeometryChanged(Bundle bundle, String str);

        void onShapeSelectionChanged(boolean z, int i);

        void onTextCreate(String str);

        void onTextDelete(Bundle bundle, int i, String str);

        void onTextDoubleTap();

        void onTextGeometryChanged(Bundle bundle, String str);

        void onTextSelectionChanged(boolean z);
    }

    public enum floatObject {
        left,
        right,
        bottom,
        top,
        center_hor,
        center_ver
    }

    public textContainer(Context context) {
        super(context);
        this.texts = new HashMap();
        this.shapes = new HashMap();
        this.lastInserted = -1;
        this.curr_id = -1;
        this.lastInserted_shape = -1;
        this.curr_id_shape = -1;
        this.touchDownId = -1;
        setClipChildren(false);
        setLayerType(0, null);
        setDrawingCacheEnabled(true);
        this.clipLayerPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
    }

    private void clickedNothing() {
        selectTextId(-1);
        selectShapeId(-1);
    }

    private ShapeComponent getCurrentOrFirstShape() {
        if (this.shapes.size() <= 0) {
            return null;
        }
        int i = this.curr_id_shape;
        return i != -1 ? this.shapes.get(Integer.valueOf(i)) : this.shapes.get(0);
    }

    private TextComponent getCurrentOrFirstText() {
        if (this.texts.size() <= 0) {
            return null;
        }
        int i = this.curr_id;
        return i != -1 ? this.texts.get(Integer.valueOf(i)) : this.texts.get(0);
    }

    private RectF getObjectsBoundingBox(ArrayList<String> arrayList) {
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        float x = 2.1474836E9f;
        float y = 2.1474836E9f;
        float x2 = -2.1474836E9f;
        float y2 = -2.1474836E9f;
        while (it.hasNext()) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(it.next().getKey().intValue()));
            if (arrayList.contains(shapeComponent.reference)) {
                if (shapeComponent.getX() < x) {
                    x = shapeComponent.getX();
                }
                if (shapeComponent.getY() < y) {
                    y = shapeComponent.getY();
                }
                if (shapeComponent.getX() + shapeComponent.width_f > x2) {
                    x2 = shapeComponent.getX() + shapeComponent.width_f;
                }
                if (shapeComponent.getY() + shapeComponent.height_f > y2) {
                    y2 = shapeComponent.getY() + shapeComponent.height_f;
                }
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(it2.next().getKey().intValue()));
            if (arrayList.contains(textComponent.reference)) {
                if (textComponent.getX() < x) {
                    x = textComponent.getX();
                }
                if (textComponent.getY() < y) {
                    y = textComponent.getY();
                }
                if (textComponent.getX() + textComponent.textWidth > x2) {
                    x2 = textComponent.getX() + textComponent.textWidth;
                }
                if (textComponent.getY() + textComponent.textHeight > y2) {
                    y2 = textComponent.getY() + textComponent.textHeight;
                }
            }
        }
        return new RectF(x, y, x2, y2);
    }

    static String getRandomString(int i) {
        StringBuilder sb = new StringBuilder(i);
        for (int i2 = 0; i2 < i; i2++) {
            sb.append(AB.charAt(rnd.nextInt(abLength)));
        }
        return sb.toString();
    }

    private void msg(String str) {
        Toast.makeText(getContext(), str, 0).show();
    }

    private void passEventTo(MotionEvent motionEvent, int i) {
        if (i < 0 || i >= getChildCount()) {
            return;
        }
        ((AbstractComponent) getChildAt(i)).OnCustomTouchEvent(new CustomMotionEvent(motionEvent, getChildAt(i)));
    }

    private int passEventToAll(MotionEvent motionEvent) {
        CustomMotionEvent customMotionEvent = new CustomMotionEvent();
        int count = getChildCount();
        // Pass 1: Selected-layer resize/rotate handles always win, even under an opaque upper layer.
        for (int childCount = count - 1; childCount >= 0; childCount--) {
            View child = getChildAt(childCount);
            if (child instanceof AbstractComponent && child.isSelected()) {
                AbstractComponent comp = (AbstractComponent) child;
                if (!comp.isLayerLocked()) {
                    customMotionEvent.updateWith(motionEvent, child);
                    if (comp.isHandleHit(customMotionEvent) && comp.OnCustomTouchEvent(customMotionEvent)) {
                        return childCount;
                    }
                }
            }
        }
        // Pass 2: Topmost visible, unlocked layer with an opaque pixel at this touch point.
        // Clipped layers only accept hits where their base layer is also opaque.
        float canvasX = motionEvent.getX();
        float canvasY = motionEvent.getY();
        for (int childCount = count - 1; childCount >= 0; childCount--) {
            View child = getChildAt(childCount);
            if (child instanceof AbstractComponent) {
                if (ClippingRelationshipEngine.isEffectivelyHidden(this, childCount) && !child.isSelected()) {
                    continue;
                }
                AbstractComponent comp = (AbstractComponent) child;
                if (comp.isLayerLocked()) {
                    continue;
                }
                customMotionEvent.updateWith(motionEvent, child);
                if (!comp.isOpaqueAtLocalPoint(customMotionEvent.getRelX(), customMotionEvent.getRelY())) {
                    continue;
                }
                if (ClippingRelationshipEngine.isClippedView(child)) {
                    int baseIdx = ClippingRelationshipEngine.getBaseIndex(this, childCount);
                    if (baseIdx >= 0 && baseIdx != childCount) {
                        View baseView = getChildAt(baseIdx);
                        if (baseView instanceof AbstractComponent
                                && !((AbstractComponent) baseView).isOpaqueAtCanvasPoint(canvasX, canvasY)) {
                            continue;
                        }
                    }
                }
                if (comp.OnCustomTouchEvent(customMotionEvent)) {
                    return childCount;
                }
            }
        }
        return -1;
    }

    private void computeTransformedBounds(View view, boolean includeOuterShadow, RectF out) {
        if (view instanceof AbstractComponent) {
            ((AbstractComponent) view).getLocalRenderBounds(this.tmpLocalBounds, includeOuterShadow);
        } else {
            this.tmpLocalBounds.set(0.0f, 0.0f, view.getWidth(), view.getHeight());
        }
        out.set(this.tmpLocalBounds);
        Matrix m = view.getMatrix();
        if (m != null && !m.isIdentity()) {
            m.mapRect(out);
        }
        out.offset(view.getLeft(), view.getTop());
        out.inset(-2.0f, -2.0f);
    }

    private void drawSelectionOverlayForChild(Canvas canvas, View view) {
        if (!(view instanceof AbstractComponent) || !view.isSelected()) {
            return;
        }
        int save = canvas.save();
        canvas.translate(view.getLeft(), view.getTop());
        Matrix m = view.getMatrix();
        if (m != null && !m.isIdentity()) {
            canvas.concat(m);
        }
        ((AbstractComponent) view).drawSelectionOverlay(canvas);
        canvas.restoreToCount(save);
    }

    /**
     * Draws a child view directly into {@code canvas} with its layout offset and transform matrix,
     * bypassing {@link #drawChild} hardware RenderNode caching so multi-pass clip flags
     * ({@code shadowOnlyForClip}, {@code suppressShadowForClip}, {@code suppressSelectionOverlay})
     * never poison a cached DisplayList.
     */
    private void drawTransformedView(Canvas canvas, View view) {
        int save = canvas.save();
        canvas.translate(view.getLeft(), view.getTop());
        Matrix m = view.getMatrix();
        if (m != null && !m.isIdentity()) {
            canvas.concat(m);
        }
        view.draw(canvas);
        canvas.restoreToCount(save);
    }

    @Override // android.view.ViewGroup
    protected void dispatchDraw(Canvas canvas) {
        int count = getChildCount();
        if (count == 0 || !ClippingRelationshipEngine.hasAnyClipping(this)) {
            super.dispatchDraw(canvas);
            return;
        }
        if (!canvas.getClipBounds(this.tmpCanvasClip) || this.tmpCanvasClip.isEmpty()) {
            return;
        }
        float clipLeft = this.tmpCanvasClip.left;
        float clipTop = this.tmpCanvasClip.top;
        float clipRight = this.tmpCanvasClip.right;
        float clipBottom = this.tmpCanvasClip.bottom;
        long drawingTime = getDrawingTime();

        int i = 0;
        while (i < count) {
            int[] range = ClippingRelationshipEngine.getClippedGroupRange(this, i);
            int baseIdx = range[0];
            int endIdx = range[1];
            View baseView = getChildAt(baseIdx);
            boolean baseHidden = ClippingRelationshipEngine.isHiddenView(baseView);

            if (endIdx == baseIdx) {
                // Fast path: standalone unclipped layer (zero extra saveLayer calls)
                if (!baseHidden || (!this.renderModeActive && (baseView instanceof TextComponent) && baseView.isSelected())) {
                    drawChild(canvas, baseView, drawingTime);
                }
                i = endIdx + 1;
                continue;
            }

            if (baseHidden) {
                // Hiding a Base Layer hides its entire clipped group on canvas
                if (!this.renderModeActive && (baseView instanceof TextComponent) && baseView.isSelected()) {
                    drawChild(canvas, baseView, drawingTime);
                }
                i = endIdx + 1;
                continue;
            }

            boolean hasVisibleClipped = false;
            for (int c = baseIdx + 1; c <= endIdx; c++) {
                if (!ClippingRelationshipEngine.isHiddenView(getChildAt(c))) {
                    hasVisibleClipped = true;
                    break;
                }
            }
            if (!hasVisibleClipped) {
                // Fast path: no visible clipped layers above this base (zero extra saveLayer calls)
                drawChild(canvas, baseView, drawingTime);
                i = endIdx + 1;
                continue;
            }

            AbstractComponent baseComp = baseView instanceof AbstractComponent ? (AbstractComponent) baseView : null;
            // Draw outer shadow behind the base layer BEFORE opening the clipping saveLayer
            // only when the base actually has an outer shadow, using drawTransformedView so RenderNode stays clean.
            if (baseComp != null && baseComp.hasOuterShadowForClip()) {
                try {
                    baseComp.shadowOnlyForClip = true;
                    baseComp.suppressSelectionOverlay = true;
                    drawTransformedView(canvas, baseView);
                } finally {
                    baseComp.shadowOnlyForClip = false;
                    baseComp.suppressSelectionOverlay = false;
                }
            }

            computeTransformedBounds(baseView, false, this.tmpBaseBounds);
            boolean baseOnScreen = this.tmpBaseBounds.width() > 0.0f
                    && this.tmpBaseBounds.height() > 0.0f
                    && this.tmpBaseBounds.intersect(clipLeft, clipTop, clipRight, clipBottom);

            if (baseOnScreen) {
                int outerSave = canvas.saveLayer(this.tmpBaseBounds, null);
                try {
                    if (baseComp != null) {
                        baseComp.suppressShadowForClip = true;
                        baseComp.suppressSelectionOverlay = true;
                    }
                    try {
                        drawTransformedView(canvas, baseView);
                    } finally {
                        if (baseComp != null) {
                            baseComp.suppressShadowForClip = false;
                            baseComp.suppressSelectionOverlay = false;
                        }
                    }
                    for (int c = baseIdx + 1; c <= endIdx; c++) {
                        View clipView = getChildAt(c);
                        if (ClippingRelationshipEngine.isHiddenView(clipView)) {
                            continue;
                        }
                        computeTransformedBounds(clipView, true, this.tmpClipBounds);
                        if (!this.tmpIntersect.setIntersect(this.tmpBaseBounds, this.tmpClipBounds)) {
                            // Fast culling: clipped layer does not overlap base layer
                            continue;
                        }
                        AbstractComponent clipComp = clipView instanceof AbstractComponent ? (AbstractComponent) clipView : null;
                        int innerSave = canvas.saveLayer(this.tmpIntersect, this.clipLayerPaint);
                        try {
                            if (clipComp != null) {
                                clipComp.suppressSelectionOverlay = true;
                            }
                            drawTransformedView(canvas, clipView);
                        } finally {
                            if (clipComp != null) {
                                clipComp.suppressSelectionOverlay = false;
                            }
                            canvas.restoreToCount(innerSave);
                        }
                    }
                } finally {
                    canvas.restoreToCount(outerSave);
                }
            }

            if (!this.renderModeActive) {
                for (int c = baseIdx; c <= endIdx; c++) {
                    View v = getChildAt(c);
                    if (v.isSelected() && !ClippingRelationshipEngine.isHiddenView(v)) {
                        drawSelectionOverlayForChild(canvas, v);
                    }
                }
            }
            i = endIdx + 1;
        }
    }

    public void notifyLayersOrderChanged() {
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectZChange();
        }
    }

    public void moveLayerWithClippingRules(View view, int targetIdx, boolean recordHistory) {
        ClippingRelationshipEngine.moveLayerOrGroup(this, view, targetIdx, recordHistory);
    }

    public void toggleClipping(AbstractComponent target) {
        if (target == null) {
            return;
        }
        int idx = indexOfChild(target);
        if (idx <= 0) {
            target.setClipped(false);
        } else {
            target.setClipped(!target.isClipped);
        }
        ClippingRelationshipEngine.enforceInvariants(this);
        invalidate();
        notifyLayersOrderChanged();
    }

    private void removeCurrent() {
        removeText(this.curr_id, true);
    }

    private void removeCurrentShape() {
        removeShape(this.curr_id_shape, true);
    }

    private void removeShape(int i, boolean z) {
        if (i != -1) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(i));
            if (shapeComponent == null) {
                return;
            }
            int idx = indexOfChild(shapeComponent);
            ArrayList<AbstractComponent> released = ClippingRelationshipEngine.collectDirectClippedChildren(this, idx);
            if (!released.isEmpty() && this.mSelectionListener instanceof MainActivity) {
                MainActivity ma = (MainActivity) this.mSelectionListener;
                boolean startedGroup = !ma.history.isGrouping();
                if (startedGroup) {
                    ma.history.startGrouping();
                }
                ma.onShapeDelete(shapeComponent.saveToBundle(), idx, shapeComponent.reference);
                for (AbstractComponent child : released) {
                    if (child instanceof TextComponent) {
                        ma.history.addAction(((TextComponent) child).saveToBundle(), com.imaginstudio.imagetools.pixellab.undo.HistoryType.text_action, ((TextComponent) child).reference);
                    } else if (child instanceof ShapeComponent) {
                        ma.history.addAction(((ShapeComponent) child).saveToBundle(), com.imaginstudio.imagetools.pixellab.undo.HistoryType.shape_action, ((ShapeComponent) child).reference);
                    }
                    child.isClipped = false;
                }
                if (startedGroup) {
                    ma.history.endGrouping();
                }
            } else {
                if (this.mSelectionListener != null) {
                    this.mSelectionListener.onShapeDelete(shapeComponent.saveToBundle(), idx, shapeComponent.reference);
                }
                for (AbstractComponent child : released) {
                    child.isClipped = false;
                }
            }
            removeView(shapeComponent, z);
            this.shapes.remove(Integer.valueOf(i));
            ClippingRelationshipEngine.enforceInvariants(this);
            if (i == this.curr_id_shape) {
                selectShapeId(-1);
            }
            if (!released.isEmpty()) {
                invalidate();
                if (z) {
                    notifyLayersOrderChanged();
                }
            }
        }
    }

    private void removeText(int i, boolean z) {
        if (i != -1) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(i));
            if (textComponent == null) {
                return;
            }
            int idx = indexOfChild(textComponent);
            ArrayList<AbstractComponent> released = ClippingRelationshipEngine.collectDirectClippedChildren(this, idx);
            if (!released.isEmpty() && this.mSelectionListener instanceof MainActivity) {
                MainActivity ma = (MainActivity) this.mSelectionListener;
                boolean startedGroup = !ma.history.isGrouping();
                if (startedGroup) {
                    ma.history.startGrouping();
                }
                ma.onTextDelete(textComponent.saveToBundle(), idx, textComponent.reference);
                for (AbstractComponent child : released) {
                    if (child instanceof TextComponent) {
                        ma.history.addAction(((TextComponent) child).saveToBundle(), com.imaginstudio.imagetools.pixellab.undo.HistoryType.text_action, ((TextComponent) child).reference);
                    } else if (child instanceof ShapeComponent) {
                        ma.history.addAction(((ShapeComponent) child).saveToBundle(), com.imaginstudio.imagetools.pixellab.undo.HistoryType.shape_action, ((ShapeComponent) child).reference);
                    }
                    child.isClipped = false;
                }
                if (startedGroup) {
                    ma.history.endGrouping();
                }
            } else {
                if (this.mSelectionListener != null) {
                    this.mSelectionListener.onTextDelete(textComponent.saveToBundle(), idx, textComponent.reference);
                }
                for (AbstractComponent child : released) {
                    child.isClipped = false;
                }
            }
            removeView(textComponent, z);
            this.texts.remove(Integer.valueOf(i));
            ClippingRelationshipEngine.enforceInvariants(this);
            if (i == this.curr_id) {
                selectTextId(-1);
            }
            if (!released.isEmpty()) {
                invalidate();
                if (z) {
                    notifyLayersOrderChanged();
                }
            }
        }
    }

    public String addNewShape(int i, ImageSource imageSource, boolean z, float f, float f2, float f3, float f4) {
        this.lastInserted_shape++;
        String randomString = getRandomString(5);
        ShapeComponent shapeComponent = new ShapeComponent(getContext(), i, imageSource, f3, f4, randomString);
        this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
        shapeComponent.assigned_id_shape = this.lastInserted_shape;
        selectTextId(-1);
        selectShapeId(this.lastInserted_shape);
        shapeComponent.setTouchEventListener(this);
        if (z) {
            PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
            shapeComponent.setX(viewOrigin.x);
            shapeComponent.setY(viewOrigin.y);
        } else {
            shapeComponent.setX(f);
            shapeComponent.setY(f2);
        }
        addView(shapeComponent, new RelativeLayout.LayoutParams(-2, -2));
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onShapeCreate(randomString);
        }
        return randomString;
    }

    public String addNewText(int i) {
        this.lastInserted++;
        String randomString = getRandomString(5);
        TextComponent textComponent = new TextComponent(getContext(), i, randomString);
        this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
        textComponent.assigned_id = this.lastInserted;
        selectShapeId(-1);
        selectTextId(this.lastInserted);
        textComponent.setTouchEventListener(this);
        PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
        textComponent.setX(viewOrigin.x);
        textComponent.setY(viewOrigin.y);
        addView(textComponent);
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextCreate(randomString);
        }
        return randomString;
    }

    @Override // android.view.ViewGroup
    public void addView(View view, int i, ViewGroup.LayoutParams layoutParams) {
        super.addView(view, i, layoutParams);
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectCountChanged();
        }
    }

    public void bundleObjects(Bundle bundle) {
        Bundle bundle2 = new Bundle();
        ArrayList<String> arrayList = new ArrayList<>();
        for (int i = 0; i < getChildCount(); i++) {
            if (getChildAt(i) instanceof TextComponent) {
                bundle2.putBundle("text" + String.valueOf(i), ((TextComponent) getChildAt(i)).saveToBundle());
                arrayList.add("text" + String.valueOf(i));
            } else if (getChildAt(i) instanceof ShapeComponent) {
                bundle2.putBundle("shape" + String.valueOf(i), ((ShapeComponent) getChildAt(i)).saveToBundle());
                arrayList.add("shape" + String.valueOf(i));
            }
        }
        if (arrayList.isEmpty()) {
            bundle2.putBoolean(appStateConstants.OBJECTS_SKIP_EMPTY, true);
        }
        bundle.putBundle(appStateConstants.OBJECTS_BUNDLE, bundle2);
        bundle.putStringArrayList(appStateConstants.OBJECTS_IDS, arrayList);
    }

    public PointF computeObjectsCenter(ArrayList<String> arrayList) {
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        float pivotX = 0.0f;
        float pivotY = 0.0f;
        int i = 0;
        while (it.hasNext()) {
            int iIntValue = it.next().getKey().intValue();
            if (arrayList.contains(this.shapes.get(Integer.valueOf(iIntValue)).reference)) {
                pivotX += this.shapes.get(Integer.valueOf(iIntValue)).getPivotX() + this.shapes.get(Integer.valueOf(iIntValue)).getX();
                pivotY += this.shapes.get(Integer.valueOf(iIntValue)).getPivotY() + this.shapes.get(Integer.valueOf(iIntValue)).getY();
                i++;
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            int iIntValue2 = it2.next().getKey().intValue();
            if (arrayList.contains(this.texts.get(Integer.valueOf(iIntValue2)).reference)) {
                pivotX += this.texts.get(Integer.valueOf(iIntValue2)).getPivotX() + this.texts.get(Integer.valueOf(iIntValue2)).getX();
                pivotY += this.texts.get(Integer.valueOf(iIntValue2)).getPivotY() + this.texts.get(Integer.valueOf(iIntValue2)).getY();
                i++;
            }
        }
        float f = i;
        return new PointF(pivotX / f, pivotY / f);
    }

    public void copyCurrentShape() {
        ShapeComponent src = this.shapes.get(Integer.valueOf(this.curr_id_shape));
        if (src == null) {
            return;
        }
        int srcIdx = indexOfChild(src);
        this.lastInserted_shape++;
        String randomString = getRandomString(5);
        ShapeComponent shapeComponent = new ShapeComponent(getContext(), src.saveToBundle(), true, randomString);
        this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
        shapeComponent.assigned_id_shape = this.lastInserted_shape;
        selectTextId(-1);
        selectShapeId(this.lastInserted_shape);
        shapeComponent.setTouchEventListener(this);
        PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
        shapeComponent.setX(viewOrigin.x);
        shapeComponent.setY(viewOrigin.y);
        if (src.isClipped && srcIdx > 0) {
            shapeComponent.isClipped = true;
            shapeComponent.groupId = src.groupId;
            addView(shapeComponent, srcIdx + 1);
        } else {
            shapeComponent.isClipped = false;
            shapeComponent.groupId = null;
            addView(shapeComponent);
        }
        ClippingRelationshipEngine.enforceInvariants(this);
        ClippingRelationshipEngine.enforceGroupInvariants(this);
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onShapeCreate(randomString);
        }
    }

    public void copyCurrentText() {
        TextComponent src = this.texts.get(Integer.valueOf(this.curr_id));
        if (src == null) {
            return;
        }
        int srcIdx = indexOfChild(src);
        this.lastInserted++;
        String randomString = getRandomString(5);
        TextComponent textComponent = new TextComponent(getContext(), src.saveToBundle(), true, randomString);
        this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
        textComponent.assigned_id = this.lastInserted;
        selectShapeId(-1);
        selectTextId(this.lastInserted);
        textComponent.setTouchEventListener(this);
        PointF viewOrigin = MainActivity.helperClass.getViewOrigin();
        textComponent.setX(viewOrigin.x);
        textComponent.setY(viewOrigin.y);
        if (src.isClipped && srcIdx > 0) {
            textComponent.isClipped = true;
            textComponent.groupId = src.groupId;
            addView(textComponent, srcIdx + 1);
        } else {
            textComponent.isClipped = false;
            textComponent.groupId = null;
            addView(textComponent);
        }
        ClippingRelationshipEngine.enforceInvariants(this);
        ClippingRelationshipEngine.enforceGroupInvariants(this);
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextCreate(randomString);
        }
    }

    public void editCurrShape(int i, ImageSource imageSource, boolean z, int i2, int i3) {
        if (imageSource.checkValid() && this.curr_id_shape != -1) {
            if (!z) {
                i2 = 1;
                i3 = 1;
            }
            this.shapes.get(Integer.valueOf(this.curr_id_shape)).resetCropPortion();
            this.shapes.get(Integer.valueOf(this.curr_id_shape)).editSrc(i, imageSource, z, i2, i3);
        }
    }

    public void editCurrentText(String str) {
        int i = this.curr_id;
        if (i != -1 && !this.texts.get(Integer.valueOf(i)).returnText().equals(str)) {
            this.texts.get(Integer.valueOf(this.curr_id)).setText(str, true);
        }
    }

    public History.ComponentType getCurrentSelectedType() {
        if (this.curr_id != -1) {
            return History.ComponentType.text;
        }
        if (this.curr_id_shape != -1) {
            return History.ComponentType.shape;
        }
        return null;
    }

    public ShapeComponent getCurrentShape() {
        int i = this.curr_id_shape;
        if (i != -1) {
            return this.shapes.get(Integer.valueOf(i));
        }
        return null;
    }

    public TextComponent getCurrentText() {
        int i = this.curr_id;
        if (i != -1) {
            return this.texts.get(Integer.valueOf(i));
        }
        return null;
    }

    PointF getGlobalCenter(View view) {
        return new PointF(view.getX() + view.getPivotX(), view.getY() + view.getPivotY());
    }

    public View getObjectByRef(String str) {
        View textByRef = getTextByRef(str);
        if (textByRef == null) {
            textByRef = getShapeByRef(str);
        }
        return textByRef;
    }

    public AbstractComponent getSelectedComponent() {
        int i = this.curr_id;
        return i != -1 ? this.texts.get(Integer.valueOf(i)) : getCurrentShape();
    }

    public String getSelectedReference() {
        int i = this.curr_id;
        if (i != -1) {
            return this.texts.get(Integer.valueOf(i)).reference;
        }
        int i2 = this.curr_id_shape;
        return i2 != -1 ? this.shapes.get(Integer.valueOf(i2)).reference : "0";
    }

    public ShapeComponent getShapeByRef(String str) {
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            int iIntValue = it.next().getKey().intValue();
            if (commonFuncs.compareStrings(this.shapes.get(Integer.valueOf(iIntValue)).reference, str)) {
                return this.shapes.get(Integer.valueOf(iIntValue));
            }
        }
        return null;
    }

    public TextComponent getTextByRef(String str) {
        Iterator<Map.Entry<Integer, TextComponent>> it = this.texts.entrySet().iterator();
        while (it.hasNext()) {
            int iIntValue = it.next().getKey().intValue();
            if (commonFuncs.compareStrings(this.texts.get(Integer.valueOf(iIntValue)).reference, str)) {
                return this.texts.get(Integer.valueOf(iIntValue));
            }
        }
        return null;
    }

    void hideAllBut(ArrayList<String> arrayList, boolean z) {
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(it.next().getKey().intValue()));
            if (arrayList == null || !arrayList.contains(shapeComponent.reference)) {
                if (z) {
                    shapeComponent.hideTemp();
                } else {
                    shapeComponent.unhideTemp();
                }
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(it2.next().getKey().intValue()));
            if (arrayList == null || !arrayList.contains(textComponent.reference)) {
                if (z) {
                    textComponent.hideTemp();
                } else {
                    textComponent.unhideTemp();
                }
            }
        }
    }

    public void hideLockObjects(ArrayList<String> arrayList, boolean z) {
        ArrayList<String> expanded = expandWithGroupMembers(arrayList);
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(it.next().getKey().intValue()));
            if (expanded.contains(shapeComponent.reference)) {
                if (z) {
                    shapeComponent.setHidden(!shapeComponent.isHidden());
                } else {
                    shapeComponent.setLocked(!shapeComponent.isLocked());
                }
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(it2.next().getKey().intValue()));
            if (expanded.contains(textComponent.reference)) {
                if (z) {
                    textComponent.setHidden(!textComponent.isHidden());
                } else {
                    textComponent.setLocked(!textComponent.isLocked());
                }
            }
        }
        invalidate();
        notifyLayersOrderChanged();
    }

    public ArrayList<String> expandWithGroupMembers(ArrayList<String> refs) {
        ArrayList<String> expanded = new ArrayList<>();
        if (refs == null || refs.isEmpty()) {
            return expanded;
        }
        ArrayList<String> groupIds = new ArrayList<>();
        int count = getChildCount();
        for (int i = 0; i < count; i++) {
            View child = getChildAt(i);
            String ref = getComponentReference(child);
            if (ref != null && refs.contains(ref)) {
                if (!expanded.contains(ref)) {
                    expanded.add(ref);
                }
                String gid = ClippingRelationshipEngine.getGroupId(child);
                if (gid != null && !groupIds.contains(gid)) {
                    groupIds.add(gid);
                }
            }
        }
        if (!groupIds.isEmpty()) {
            for (int i = 0; i < count; i++) {
                View child = getChildAt(i);
                String gid = ClippingRelationshipEngine.getGroupId(child);
                String ref = getComponentReference(child);
                if (gid != null && ref != null && groupIds.contains(gid) && !expanded.contains(ref)) {
                    expanded.add(ref);
                }
            }
        }
        return expanded;
    }

    public void setGroupHidden(String groupId, boolean hidden) {
        if (groupId == null || groupId.isEmpty()) {
            return;
        }
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            if (groupId.equals(ClippingRelationshipEngine.getGroupId(child))) {
                if (child instanceof ShapeComponent) {
                    ((ShapeComponent) child).setHidden(hidden);
                } else if (child instanceof TextComponent) {
                    ((TextComponent) child).setHidden(hidden);
                }
            }
        }
        invalidate();
    }

    public void setGroupLocked(String groupId, boolean locked) {
        if (groupId == null || groupId.isEmpty()) {
            return;
        }
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            if (groupId.equals(ClippingRelationshipEngine.getGroupId(child))) {
                if (child instanceof ShapeComponent) {
                    ((ShapeComponent) child).setLocked(locked);
                } else if (child instanceof TextComponent) {
                    ((TextComponent) child).setLocked(locked);
                }
            }
        }
        invalidate();
    }

    public void beginGroupMove(AbstractComponent lead) {
        this.groupMovePreBundles.clear();
        if (lead == null || lead.groupId == null || lead.groupId.isEmpty()) {
            return;
        }
        String gid = lead.groupId;
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            if (child instanceof AbstractComponent) {
                AbstractComponent comp = (AbstractComponent) child;
                if (comp != lead && gid.equals(comp.groupId)) {
                    Bundle b = saveComponentBundle(comp);
                    if (b != null) {
                        this.groupMovePreBundles.put(comp, b);
                    }
                }
            }
        }
    }

    public void offsetGroupSiblings(AbstractComponent lead, float dx, float dy) {
        if (lead == null || lead.groupId == null || lead.groupId.isEmpty() || (dx == 0.0f && dy == 0.0f)) {
            return;
        }
        String gid = lead.groupId;
        boolean hasClipped = ClippingRelationshipEngine.hasAnyClipping(this);
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            if (child != lead && (child instanceof AbstractComponent)) {
                AbstractComponent comp = (AbstractComponent) child;
                if (gid.equals(comp.groupId)) {
                    comp.setX(comp.getX() + dx);
                    comp.setY(comp.getY() + dy);
                }
            }
        }
        if (hasClipped) {
            invalidate();
        }
    }

    public boolean commitGroupMoveUndo(AbstractComponent lead, Bundle leadPreBundle) {
        if (lead == null || lead.groupId == null || lead.groupId.isEmpty() || this.groupMovePreBundles.isEmpty()) {
            this.groupMovePreBundles.clear();
            return false;
        }
        if (!(this.mSelectionListener instanceof MainActivity)) {
            this.groupMovePreBundles.clear();
            return false;
        }
        MainActivity ma = (MainActivity) this.mSelectionListener;
        boolean startedGroup = !ma.history.isGrouping();
        if (startedGroup) {
            ma.history.startGrouping();
        }
        if (leadPreBundle != null) {
            if (lead instanceof TextComponent) {
                ma.history.addAction(leadPreBundle, com.imaginstudio.imagetools.pixellab.undo.HistoryType.text_action, ((TextComponent) lead).reference);
            } else if (lead instanceof ShapeComponent) {
                ma.history.addAction(leadPreBundle, com.imaginstudio.imagetools.pixellab.undo.HistoryType.shape_action, ((ShapeComponent) lead).reference);
            }
        }
        for (Map.Entry<AbstractComponent, Bundle> entry : this.groupMovePreBundles.entrySet()) {
            AbstractComponent sib = entry.getKey();
            Bundle pre = entry.getValue();
            if (pre != null) {
                if (sib instanceof TextComponent) {
                    ma.history.addAction(pre, com.imaginstudio.imagetools.pixellab.undo.HistoryType.text_action, ((TextComponent) sib).reference);
                } else if (sib instanceof ShapeComponent) {
                    ma.history.addAction(pre, com.imaginstudio.imagetools.pixellab.undo.HistoryType.shape_action, ((ShapeComponent) sib).reference);
                }
            }
        }
        if (startedGroup) {
            ma.history.endGrouping();
        }
        this.groupMovePreBundles.clear();
        return true;
    }

    public boolean canGroupSelection(ArrayList<String> selectedRefs) {
        if (selectedRefs == null || selectedRefs.size() < 2) {
            return false;
        }
        String commonGid = null;
        boolean allSameGroup = true;
        int matched = 0;
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            String ref = getComponentReference(child);
            if (ref != null && selectedRefs.contains(ref)) {
                matched++;
                String gid = ClippingRelationshipEngine.getGroupId(child);
                if (gid == null) {
                    allSameGroup = false;
                } else if (commonGid == null) {
                    commonGid = gid;
                } else if (!commonGid.equals(gid)) {
                    allSameGroup = false;
                }
            }
        }
        return matched >= 2 && !(allSameGroup && commonGid != null);
    }

    public boolean hasGroupedInSelection(ArrayList<String> selectedRefs) {
        if (selectedRefs == null || selectedRefs.isEmpty()) {
            return false;
        }
        for (int i = 0; i < getChildCount(); i++) {
            View child = getChildAt(i);
            String ref = getComponentReference(child);
            if (ref != null && selectedRefs.contains(ref) && ClippingRelationshipEngine.getGroupId(child) != null) {
                return true;
            }
        }
        return false;
    }

    public void groupObjects(ArrayList<String> selectedRefs) {
        if (selectedRefs == null || selectedRefs.size() < 2) {
            return;
        }
        int count = getChildCount();
        if (count < 2) {
            return;
        }

        // Collect intact clipping units ([base..end]) containing any selected ref
        ArrayList<View> groupedViews = new ArrayList<>();
        ArrayList<View> remainingViews = new ArrayList<>();
        int lastSelectedOrigIdx = -1;
        int i = 0;
        while (i < count) {
            int[] range = ClippingRelationshipEngine.getClippedGroupRange(this, i);
            int uStart = range[0];
            int uEnd = range[1];
            boolean unitSelected = false;
            for (int c = uStart; c <= uEnd; c++) {
                String ref = getComponentReference(getChildAt(c));
                if (ref != null && selectedRefs.contains(ref)) {
                    unitSelected = true;
                    break;
                }
            }
            for (int c = uStart; c <= uEnd; c++) {
                View v = getChildAt(c);
                if (unitSelected) {
                    groupedViews.add(v);
                    lastSelectedOrigIdx = c;
                } else {
                    remainingViews.add(v);
                }
            }
            i = uEnd + 1;
        }
        if (groupedViews.size() < 2) {
            return;
        }

        // Record undo states for all layers in groupedViews plus any old-group siblings that may lose a group
        if (this.mSelectionListener instanceof MainActivity) {
            MainActivity ma = (MainActivity) this.mSelectionListener;
            boolean startedGroup = !ma.history.isGrouping();
            if (startedGroup) {
                ma.history.startGrouping();
            }
            for (int k = 0; k < count; k++) {
                View v = getChildAt(k);
                if (groupedViews.contains(v) || ClippingRelationshipEngine.getGroupId(v) != null) {
                    Bundle pre = saveComponentBundle(v);
                    if (pre != null) {
                        if (v instanceof TextComponent) {
                            ma.history.addAction(pre, com.imaginstudio.imagetools.pixellab.undo.HistoryType.text_action, ((TextComponent) v).reference);
                        } else if (v instanceof ShapeComponent) {
                            ma.history.addAction(pre, com.imaginstudio.imagetools.pixellab.undo.HistoryType.shape_action, ((ShapeComponent) v).reference);
                        }
                    }
                }
            }
            if (startedGroup) {
                ma.history.endGrouping();
            }
        }

        String newGroupId = "grp_" + getRandomString(6);
        for (View v : groupedViews) {
            if (v instanceof AbstractComponent) {
                ((AbstractComponent) v).setGroupId(newGroupId);
            }
        }

        // Place grouped units together contiguously at the top-most selected unit position,
        // snapping outside any external clipping/group blocks so nothing gets split.
        int removedUpToLast = 0;
        for (int k = 0; k <= lastSelectedOrigIdx; k++) {
            if (groupedViews.contains(getChildAt(k))) {
                removedUpToLast++;
            }
        }
        int insertPos = Math.max(0, Math.min(remainingViews.size(), (lastSelectedOrigIdx + 1) - removedUpToLast));
        insertPos = ClippingRelationshipEngine.snapOutsideGroup(remainingViews, insertPos, true);

        ArrayList<View> reordered = new ArrayList<>(count);
        reordered.addAll(remainingViews);
        reordered.addAll(insertPos, groupedViews);

        boolean changed = false;
        for (int k = 0; k < count; k++) {
            if (reordered.get(k) != getChildAt(k)) {
                changed = true;
                break;
            }
        }
        if (changed) {
            for (int k = count - 1; k >= 0; k--) {
                detachViewFromParent(k);
            }
            for (int k = 0; k < count; k++) {
                View v = reordered.get(k);
                attachViewToParent(v, k, v.getLayoutParams());
            }
        }

        ClippingRelationshipEngine.enforceInvariants(this);
        ClippingRelationshipEngine.enforceGroupInvariants(this);
        invalidate();
        notifyLayersOrderChanged();
    }

    public void ungroupObjects(ArrayList<String> selectedRefs) {
        if (selectedRefs == null || selectedRefs.isEmpty()) {
            return;
        }
        ArrayList<String> groupIds = new ArrayList<>();
        int count = getChildCount();
        for (int i = 0; i < count; i++) {
            View v = getChildAt(i);
            String ref = getComponentReference(v);
            String gid = ClippingRelationshipEngine.getGroupId(v);
            if (ref != null && gid != null && selectedRefs.contains(ref) && !groupIds.contains(gid)) {
                groupIds.add(gid);
            }
        }
        if (groupIds.isEmpty()) {
            return;
        }

        if (this.mSelectionListener instanceof MainActivity) {
            MainActivity ma = (MainActivity) this.mSelectionListener;
            boolean startedGroup = !ma.history.isGrouping();
            if (startedGroup) {
                ma.history.startGrouping();
            }
            for (int i = 0; i < count; i++) {
                View v = getChildAt(i);
                String gid = ClippingRelationshipEngine.getGroupId(v);
                if (gid != null && groupIds.contains(gid)) {
                    Bundle pre = saveComponentBundle(v);
                    if (pre != null) {
                        if (v instanceof TextComponent) {
                            ma.history.addAction(pre, com.imaginstudio.imagetools.pixellab.undo.HistoryType.text_action, ((TextComponent) v).reference);
                        } else if (v instanceof ShapeComponent) {
                            ma.history.addAction(pre, com.imaginstudio.imagetools.pixellab.undo.HistoryType.shape_action, ((ShapeComponent) v).reference);
                        }
                    }
                }
            }
            if (startedGroup) {
                ma.history.endGrouping();
            }
        }

        for (int i = 0; i < count; i++) {
            View v = getChildAt(i);
            String gid = ClippingRelationshipEngine.getGroupId(v);
            if (gid != null && groupIds.contains(gid) && (v instanceof AbstractComponent)) {
                ((AbstractComponent) v).setGroupId(null);
            }
        }

        invalidate();
        notifyLayersOrderChanged();
    }

    public void mergeObjects(ArrayList<String> arrayList) {
        try {
            Bitmap bitmapCreateBitmap = Bitmap.createBitmap((int) (getWidth() * 2.0f), (int) (getHeight() * 2.0f), Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(bitmapCreateBitmap);
            canvas.scale(2.0f, 2.0f);
            setVisibility(4);
            setRenderMode(true, 2.0f);
            hideAllBut(arrayList, true);
            draw(canvas);
            Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapCreateBitmap);
            if (autoCropBound.right == -1 || autoCropBound.left == -1 || autoCropBound.top == -1 || autoCropBound.bottom == -1) {
                throw new Exception();
            }
            Bitmap bitmapAutoCropBitmap = DrawingPanelRenderer.autoCropBitmap(bitmapCreateBitmap, autoCropBound);
            File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingMerged"));
            commonFuncs.saveFile(bitmapAutoCropBitmap, cacheFile, 1);
            removeObjectsByReferences(arrayList);
            setRenderMode(false, 1.0f);
            unHideAll();
            setVisibility(0);
            addNewShape(ShapeComponent.SHAPE_TYPE_DRAWING, new ImageSource(cacheFile.getPath()), false, autoCropBound.left / 2.0f, autoCropBound.top / 2.0f, autoCropBound.width() / 2.0f, autoCropBound.height() / 2.0f);
        } catch (Throwable unused) {
            Toast.makeText(getContext(), R.string.error_merge, 0).show();
        }
    }

    public void moveCurrShapeToBack() {
        int i = this.curr_id_shape;
        if (i != -1) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(i));
            if (shapeComponent != null) {
                ClippingRelationshipEngine.moveLayerOrGroup(this, shapeComponent, 0, true);
            }
        }
    }

    public void moveCurrShapeToFront() {
        int i = this.curr_id_shape;
        if (i != -1) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(i));
            if (shapeComponent != null) {
                ClippingRelationshipEngine.moveLayerOrGroup(this, shapeComponent, getChildCount() - 1, true);
            }
        }
    }

    public void moveCurrTextToBack() {
        int i = this.curr_id;
        if (i != -1) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(i));
            if (textComponent != null) {
                ClippingRelationshipEngine.moveLayerOrGroup(this, textComponent, 0, true);
            }
        }
    }

    public void moveCurrTextToFront() {
        int i = this.curr_id;
        if (i != -1) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(i));
            if (textComponent != null) {
                ClippingRelationshipEngine.moveLayerOrGroup(this, textComponent, getChildCount() - 1, true);
            }
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent.OnSelectEventListener_shape
    public void onEvent_SelectShape(int i) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.objectTouch();
        }
        selectTextId(-1);
        selectShapeId(i);
    }

    @Override // com.imaginstudio.imagetools.pixellab.TextObject.TextComponent.OnSelectEventListener
    public void onEvent_SelectText(int i) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.objectTouch();
        }
        selectShapeId(-1);
        selectTextId(i);
    }

    @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent.OnSelectEventListener_shape
    public void onEvent_ShapeGeometryChanged(Bundle bundle, String str) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onShapeGeometryChanged(bundle, str);
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.TextObject.TextComponent.OnSelectEventListener
    public void onEvent_TextGeometryChanged(Bundle bundle, String str) {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextGeometryChanged(bundle, str);
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.TextObject.TextComponent.OnSelectEventListener
    public void onEvent_doubleTapText() {
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextDoubleTap();
        }
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (!(i == i3 && i2 == i4) && this.willResize) {
            Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
            while (it.hasNext()) {
                this.shapes.get(Integer.valueOf(it.next().getKey().intValue())).rearrange(i, i2, i3, i4);
            }
            Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
            while (it2.hasNext()) {
                this.texts.get(Integer.valueOf(it2.next().getKey().intValue())).rearrange(i, i2, i3, i4);
            }
            this.willResize = false;
        }
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 0) {
            this.touchDownId = passEventToAll(motionEvent);
        } else if (motionEvent.getActionMasked() == 1 || motionEvent.getActionMasked() == 3) {
            int i = this.touchDownId;
            if (i == -1) {
                clickedNothing();
            } else {
                passEventTo(motionEvent, i);
            }
            this.touchDownId = -1;
        } else {
            passEventTo(motionEvent, this.touchDownId);
        }
        return true;
    }

    public void positionObjects(ArrayList<String> arrayList, float f, float f2) {
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(it.next().getKey().intValue()));
            if (arrayList.contains(shapeComponent.reference)) {
                shapeComponent.setX(shapeComponent.getX() + f);
                shapeComponent.setY(shapeComponent.getY() + f2);
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(it2.next().getKey().intValue()));
            if (arrayList.contains(textComponent.reference)) {
                textComponent.setX(textComponent.getX() + f);
                textComponent.setY(textComponent.getY() + f2);
            }
        }
    }

    public void recreateObjects(Bundle bundle, ArrayList<String> arrayList) {
        if (arrayList != null) {
            for (String str : arrayList) {
                if (str.contains("shape")) {
                    this.lastInserted_shape++;
                    ShapeComponent shapeComponent = new ShapeComponent(getContext(), bundle.getBundle(str), false, getRandomString(5));
                    this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
                    shapeComponent.assigned_id_shape = this.lastInserted_shape;
                    shapeComponent.setTouchEventListener(this);
                    addView(shapeComponent, arrayList.indexOf(str));
                } else if (str.contains("text")) {
                    this.lastInserted++;
                    TextComponent textComponent = new TextComponent(getContext(), bundle.getBundle(str), false, getRandomString(5));
                    this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
                    textComponent.assigned_id = this.lastInserted;
                    textComponent.setTouchEventListener(this);
                    addView(textComponent, arrayList.indexOf(str));
                }
            }
            ClippingRelationshipEngine.enforceInvariants(this);
            ClippingRelationshipEngine.enforceGroupInvariants(this);
        }
    }

    public void redrawAll() {
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            this.shapes.get(Integer.valueOf(it.next().getKey().intValue())).postInvalidate();
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            this.texts.get(Integer.valueOf(it2.next().getKey().intValue())).postInvalidate();
        }
    }

    /* JADX WARN: Failed to find 'out' block for switch in B:3:0x0015. Please report as an issue. */
    public void relativePosObjects(ArrayList<String> arrayList, floatObject floatobject) {
        float f;
        float containerWidth;
        float fCenterX;
        float containerHeight;
        float fCenterY;
        float f2;
        float f3;
        RectF objectsBoundingBox = getObjectsBoundingBox(arrayList);
        switch (floatobject) {
            case left:
                f = objectsBoundingBox.left * (-1.0f);
                f3 = 0.0f;
                break;
            case right:
                containerWidth = MainActivity.helperClass.getContainerWidth();
                fCenterX = objectsBoundingBox.right;
                f = containerWidth - fCenterX;
                f3 = 0.0f;
                break;
            case bottom:
                containerHeight = MainActivity.helperClass.getContainerHeight();
                fCenterY = objectsBoundingBox.bottom;
                f2 = containerHeight - fCenterY;
                f3 = f2;
                f = 0.0f;
                break;
            case top:
                f2 = objectsBoundingBox.top * (-1.0f);
                f3 = f2;
                f = 0.0f;
                break;
            case center_hor:
                containerWidth = MainActivity.helperClass.getContainerWidth() * 0.5f;
                fCenterX = objectsBoundingBox.centerX();
                f = containerWidth - fCenterX;
                f3 = 0.0f;
                break;
            case center_ver:
                containerHeight = MainActivity.helperClass.getContainerHeight() * 0.5f;
                fCenterY = objectsBoundingBox.centerY();
                f2 = containerHeight - fCenterY;
                f3 = f2;
                f = 0.0f;
                break;
            default:
                f = 0.0f;
                f3 = 0.0f;
                break;
        }
        if (f == 0.0f && f3 == 0.0f) {
            return;
        }
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(it.next().getKey().intValue()));
            if (arrayList.contains(shapeComponent.reference)) {
                shapeComponent.setX(shapeComponent.getX() + f);
                shapeComponent.setY(shapeComponent.getY() + f3);
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(it2.next().getKey().intValue()));
            if (arrayList.contains(textComponent.reference)) {
                textComponent.setX(textComponent.getX() + f);
                textComponent.setY(textComponent.getY() + f3);
            }
        }
    }

    public void removeCurrentObject() {
        if (this.curr_id != -1) {
            removeCurrent();
        } else if (this.curr_id_shape != -1) {
            removeCurrentShape();
        }
    }

    public void removeObjectByReference(History.ComponentType componentType, String str, boolean z) {
        if (componentType == History.ComponentType.unspecified || componentType == History.ComponentType.text) {
            Iterator<Map.Entry<Integer, TextComponent>> it = this.texts.entrySet().iterator();
            while (it.hasNext()) {
                int iIntValue = it.next().getKey().intValue();
                if (this.texts.get(Integer.valueOf(iIntValue)).reference.equals(str)) {
                    removeText(iIntValue, z);
                    return;
                }
            }
        }
        if (componentType == History.ComponentType.unspecified || componentType == History.ComponentType.shape) {
            Iterator<Map.Entry<Integer, ShapeComponent>> it2 = this.shapes.entrySet().iterator();
            while (it2.hasNext()) {
                int iIntValue2 = it2.next().getKey().intValue();
                if (this.shapes.get(Integer.valueOf(iIntValue2)).reference.equals(str)) {
                    removeShape(iIntValue2, z);
                    break;
                }
            }
        }
    }

    public void removeObjectsByReferences(ArrayList<String> arrayList) {
        if (arrayList != null && arrayList.size() > 0) {
            Iterator<String> it = arrayList.iterator();
            while (it.hasNext()) {
                removeObjectByReference(History.ComponentType.unspecified, it.next(), false);
            }
        }
        ClippingRelationshipEngine.enforceInvariants(this);
        ClippingRelationshipEngine.enforceGroupInvariants(this);
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectCountChanged();
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public void removeView(View view) {
        super.removeView(view);
        ClippingRelationshipEngine.enforceGroupInvariants(this);
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectCountChanged();
        }
    }

    public void removeView(View view, boolean z) {
        if (z) {
            removeView(view);
        } else {
            super.removeView(view);
        }
    }

    public void resetAll() {
        removeAllViews();
        this.texts.clear();
        this.shapes.clear();
        this.lastInserted = -1;
        this.curr_id = -1;
        this.lastInserted_shape = -1;
        this.curr_id_shape = -1;
    }

    public void rotateObjects(ArrayList<String> arrayList, int i) {
        PointF pointFComputeObjectsCenter = computeObjectsCenter(arrayList);
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(it.next().getKey().intValue()));
            if (arrayList.contains(shapeComponent.reference)) {
                shapeComponent.rotateShape(shapeComponent.angle + i);
                PointF globalCenter = getGlobalCenter(shapeComponent);
                float radians = (float) (Math.toRadians(i) + Math.atan2(globalCenter.y - pointFComputeObjectsCenter.y, globalCenter.x - pointFComputeObjectsCenter.x));
                float fDist = commonFuncs.dist(globalCenter, pointFComputeObjectsCenter);
                double d = pointFComputeObjectsCenter.x;
                double d2 = fDist;
                double d3 = radians;
                double dCos = Math.cos(d3);
                Double.isNaN(d2);
                Double.isNaN(d);
                double d4 = d + (dCos * d2);
                double pivotX = shapeComponent.getPivotX();
                Double.isNaN(pivotX);
                shapeComponent.setX((float) (d4 - pivotX));
                double d5 = pointFComputeObjectsCenter.y;
                double dSin = Math.sin(d3);
                Double.isNaN(d2);
                Double.isNaN(d5);
                double d6 = d5 + (d2 * dSin);
                double pivotY = shapeComponent.getPivotY();
                Double.isNaN(pivotY);
                shapeComponent.setY((float) (d6 - pivotY));
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(it2.next().getKey().intValue()));
            if (arrayList.contains(textComponent.reference)) {
                textComponent.rotateText(textComponent.angle + i);
                PointF globalCenter2 = getGlobalCenter(textComponent);
                float radians2 = (float) (Math.toRadians(i) + Math.atan2(globalCenter2.y - pointFComputeObjectsCenter.y, globalCenter2.x - pointFComputeObjectsCenter.x));
                float fDist2 = commonFuncs.dist(globalCenter2, pointFComputeObjectsCenter);
                double d7 = pointFComputeObjectsCenter.x;
                double d8 = fDist2;
                double d9 = radians2;
                double dCos2 = Math.cos(d9);
                Double.isNaN(d8);
                Double.isNaN(d7);
                double d10 = d7 + (dCos2 * d8);
                double pivotX2 = textComponent.getPivotX();
                Double.isNaN(pivotX2);
                textComponent.setX((float) (d10 - pivotX2));
                double d11 = pointFComputeObjectsCenter.y;
                double dSin2 = Math.sin(d9);
                Double.isNaN(d8);
                Double.isNaN(d11);
                double d12 = d11 + (d8 * dSin2);
                double pivotY2 = textComponent.getPivotY();
                Double.isNaN(pivotY2);
                textComponent.setY((float) (d12 - pivotY2));
            }
        }
    }

    public void scaleObjects(ArrayList<String> arrayList, float f) {
        PointF pointFComputeObjectsCenter = computeObjectsCenter(arrayList);
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            ShapeComponent shapeComponent = this.shapes.get(Integer.valueOf(it.next().getKey().intValue()));
            if (arrayList.contains(shapeComponent.reference)) {
                PointF globalCenter = getGlobalCenter(shapeComponent);
                float f2 = (globalCenter.x - pointFComputeObjectsCenter.x) * f;
                float f3 = (globalCenter.y - pointFComputeObjectsCenter.y) * f;
                shapeComponent.setX((pointFComputeObjectsCenter.x + f2) - shapeComponent.getPivotX());
                shapeComponent.setY((pointFComputeObjectsCenter.y + f3) - shapeComponent.getPivotY());
                shapeComponent.relativeScale(f);
            }
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            TextComponent textComponent = this.texts.get(Integer.valueOf(it2.next().getKey().intValue()));
            if (arrayList.contains(textComponent.reference)) {
                textComponent.relativeScale(f);
                PointF globalCenter2 = getGlobalCenter(textComponent);
                float f4 = (globalCenter2.x - pointFComputeObjectsCenter.x) * f;
                float f5 = (globalCenter2.y - pointFComputeObjectsCenter.y) * f;
                textComponent.setX((pointFComputeObjectsCenter.x + f4) - textComponent.getPivotX());
                textComponent.setY((pointFComputeObjectsCenter.y + f5) - textComponent.getPivotY());
            }
        }
    }

    public void selectByReference(String str) {
        int i;
        int i2;
        Iterator<Map.Entry<Integer, TextComponent>> it = this.texts.entrySet().iterator();
        while (true) {
            i = -1;
            if (!it.hasNext()) {
                i2 = -1;
                break;
            }
            int iIntValue = it.next().getKey().intValue();
            if (this.texts.get(Integer.valueOf(iIntValue)).reference.equals(str)) {
                i2 = this.texts.get(Integer.valueOf(iIntValue)).assigned_id;
                break;
            }
        }
        Iterator<Map.Entry<Integer, ShapeComponent>> it2 = this.shapes.entrySet().iterator();
        while (it2.hasNext()) {
            int iIntValue2 = it2.next().getKey().intValue();
            if (this.shapes.get(Integer.valueOf(iIntValue2)).reference.equals(str)) {
                i = this.shapes.get(Integer.valueOf(iIntValue2)).assigned_id_shape;
                break;
            }
        }
        selectShapeId(i);
        selectTextId(i2);
    }

    public void selectShapeId(int i) {
        boolean z = true;
        if (i == -1) {
            Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
            while (it.hasNext()) {
                int iIntValue = it.next().getKey().intValue();
                if (this.shapes.get(Integer.valueOf(iIntValue)).isSelected()) {
                    this.shapes.get(Integer.valueOf(iIntValue)).toggleSelect(false);
                }
            }
        } else {
            Iterator<Map.Entry<Integer, ShapeComponent>> it2 = this.shapes.entrySet().iterator();
            while (it2.hasNext()) {
                int iIntValue2 = it2.next().getKey().intValue();
                if (iIntValue2 != i) {
                    if (this.shapes.get(Integer.valueOf(iIntValue2)).isSelected()) {
                        this.shapes.get(Integer.valueOf(iIntValue2)).toggleSelect(false);
                    }
                } else if (!this.shapes.get(Integer.valueOf(iIntValue2)).isSelected()) {
                    this.shapes.get(Integer.valueOf(iIntValue2)).toggleSelect(true);
                }
            }
        }
        if (this.shapes.containsKey(Integer.valueOf(i))) {
            this.curr_id_shape = i;
        } else {
            this.curr_id_shape = -1;
        }
        if (this.mSelectionListener != null) {
            int i2 = this.curr_id_shape;
            int shapeType = i2 == -1 ? 0 : this.shapes.get(Integer.valueOf(i2)).getShapeType();
            OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
            if (this.curr_id_shape == -1) {
                z = false;
            }
            onSelectionChangedListener.onShapeSelectionChanged(z, shapeType);
        }
    }

    public void selectTextId(int i) {
        if (i == -1) {
            Iterator<Map.Entry<Integer, TextComponent>> it = this.texts.entrySet().iterator();
            while (it.hasNext()) {
                int iIntValue = it.next().getKey().intValue();
                if (this.texts.get(Integer.valueOf(iIntValue)).isSelected()) {
                    this.texts.get(Integer.valueOf(iIntValue)).toggleSelect(false);
                }
            }
        } else {
            Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
            while (it2.hasNext()) {
                int iIntValue2 = it2.next().getKey().intValue();
                if (iIntValue2 != i) {
                    if (this.texts.get(Integer.valueOf(iIntValue2)).isSelected()) {
                        this.texts.get(Integer.valueOf(iIntValue2)).toggleSelect(false);
                    }
                } else if (!this.texts.get(Integer.valueOf(iIntValue2)).isSelected()) {
                    this.texts.get(Integer.valueOf(iIntValue2)).toggleSelect(true);
                }
            }
        }
        if (this.texts.containsKey(Integer.valueOf(i))) {
            this.curr_id = i;
        } else {
            this.curr_id = -1;
        }
        OnSelectionChangedListener onSelectionChangedListener = this.mSelectionListener;
        if (onSelectionChangedListener != null) {
            onSelectionChangedListener.onTextSelectionChanged(this.curr_id != -1);
        }
    }

    public void setLayersListener(OnLayersListener onLayersListener) {
        this.layersListener = onLayersListener;
    }

    public void setObjectIdInLayout(String str, View view, int i, boolean z) {
        if (i < 0 || i >= getChildCount()) {
            return;
        }
        if (z) {
            ClippingRelationshipEngine.moveLayerOrGroup(this, view, i, true);
            return;
        }
        detachViewFromParent(view);
        attachViewToParent(view, i, view.getLayoutParams());
        ClippingRelationshipEngine.enforceInvariants(this);
        invalidate();
        OnLayersListener onLayersListener = this.layersListener;
        if (onLayersListener != null) {
            onLayersListener.objectZChange();
        }
    }

    public void setRenderMode(boolean z, float f) {
        this.renderModeActive = z;
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            this.shapes.get(Integer.valueOf(it.next().getKey().intValue())).setRenderMode(z, f);
        }
        Iterator<Map.Entry<Integer, TextComponent>> it2 = this.texts.entrySet().iterator();
        while (it2.hasNext()) {
            this.texts.get(Integer.valueOf(it2.next().getKey().intValue())).setRenderMode(z, f);
        }
    }

    public void setSelectionListener(OnSelectionChangedListener onSelectionChangedListener) {
        this.mSelectionListener = onSelectionChangedListener;
    }

    void unHideAll() {
        hideAllBut(null, false);
    }

    public void undoCreateShape(String str) {
        Iterator<Map.Entry<Integer, ShapeComponent>> it = this.shapes.entrySet().iterator();
        while (it.hasNext()) {
            int iIntValue = it.next().getKey().intValue();
            if (this.shapes.get(Integer.valueOf(iIntValue)).reference.equals(str)) {
                removeView(this.shapes.get(Integer.valueOf(iIntValue)));
                Map<Integer, ShapeComponent> map = this.shapes;
                map.remove(Integer.valueOf(map.get(Integer.valueOf(iIntValue)).assigned_id_shape));
                if (iIntValue == this.curr_id_shape) {
                    selectShapeId(-1);
                    return;
                }
                return;
            }
        }
    }

    public void undoCreateText(String str) {
        Iterator<Map.Entry<Integer, TextComponent>> it = this.texts.entrySet().iterator();
        while (it.hasNext()) {
            int iIntValue = it.next().getKey().intValue();
            if (this.texts.get(Integer.valueOf(iIntValue)).reference.equals(str)) {
                removeView(this.texts.get(Integer.valueOf(iIntValue)));
                Map<Integer, TextComponent> map = this.texts;
                map.remove(Integer.valueOf(map.get(Integer.valueOf(iIntValue)).assigned_id));
                if (iIntValue == this.curr_id) {
                    selectTextId(-1);
                    return;
                }
                return;
            }
        }
    }

    public void undoDeleteShape(Bundle bundle, int i, String str) {
        this.lastInserted_shape++;
        ShapeComponent shapeComponent = new ShapeComponent(getContext(), bundle, false, str);
        this.shapes.put(Integer.valueOf(this.lastInserted_shape), shapeComponent);
        shapeComponent.assigned_id_shape = this.lastInserted_shape;
        shapeComponent.setTouchEventListener(this);
        selectTextId(-1);
        selectShapeId(this.lastInserted_shape);
        if (i != -1) {
            addView(shapeComponent, i);
        } else {
            addView(shapeComponent);
        }
    }

    public void undoDeleteText(Bundle bundle, int i, String str) {
        this.lastInserted++;
        TextComponent textComponent = new TextComponent(getContext(), bundle, false, str);
        this.texts.put(Integer.valueOf(this.lastInserted), textComponent);
        textComponent.assigned_id = this.lastInserted;
        textComponent.setTouchEventListener(this);
        selectShapeId(-1);
        selectTextId(this.lastInserted);
        if (i != -1) {
            addView(textComponent, i);
        } else {
            addView(textComponent);
        }
    }

    public void undoObjectZChange(String str, int i) {
        View objectByRef = getObjectByRef(str);
        if (objectByRef == null || i <= -1) {
            return;
        }
        setObjectIdInLayout(str, objectByRef, i, false);
    }
}
