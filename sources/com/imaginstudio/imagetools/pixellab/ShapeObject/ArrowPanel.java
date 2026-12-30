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
import android.support.v7.widget.helper.ItemTouchHelper;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public class ArrowPanel extends View {
    public static final int defaultArrowMultiplier = 2;
    public static final int defaultMiddleSize = (int) commonFuncs.dpToPx(7);
    RectF PathBounds;
    float beginArrowMultiplier;
    public boolean changedGeometry;
    PointF dragged;
    float dx;
    float dy;
    public ShapeComponent editShapeReference;
    PointF end;
    ArrowHead endArrowHead;
    float endArrowMultiplier;
    Path endPath;
    PointF farthest;
    public int fillAlpha;
    public FillInfo fillOptions;
    float handleRad;
    OnArrowListener listener;
    PointF middle;
    Path middlePath;
    float middleSize;
    boolean needUpdateEnd;
    boolean needUpdateMiddle;
    boolean needUpdateStart;
    PointF origin;
    Paint pntArrow;
    Paint pntArrowStroke;
    Paint pntHandles;
    Paint pntHandlesStroke;
    float prevX;
    float prevY;
    boolean renderMode;
    PointF start;
    ArrowHead startArrowHead;
    Path startPath;
    public int strokeAlpha;
    Path tmpPath;

    public static abstract class ArrowHead {
        static Class[] subclasses = {ArrowHead1.class, ArrowHead2.class, ArrowHead3.class, ArrowHead4.class, ArrowHead5.class, ArrowHead6.class, ArrowHead7.class};

        protected abstract void doShapeSpecific(Path path, PointF pointF, PointF pointF2);

        public void draw(Canvas canvas, Paint paint, PointF pointF, float f) {
            RectF rectF = new RectF(0.0f, 0.0f, 0.3f * f, 0.7f * f);
            rectF.offset(pointF.x - rectF.centerX(), (pointF.y + (0.2f * f)) - rectF.centerY());
            canvas.drawRect(rectF, paint);
            Path path = new Path();
            getPath(path, pointF, new PointF(pointF.x, pointF.y - ((isAdjustableSize() ? 0.4f : 0.15f) * f)));
            path.offset(0.0f, f * (-0.1f));
            canvas.drawPath(path, paint);
        }

        public void getPath(Path path, PointF pointF, PointF pointF2) {
            path.reset();
            if (pointF.x == pointF2.x && pointF.y == pointF2.y) {
                return;
            }
            doShapeSpecific(path, pointF, pointF2);
        }

        public boolean isAdjustableSize() {
            return true;
        }
    }

    public static class ArrowHead1 extends ArrowHead {
        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        protected void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
        }

        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        public final boolean isAdjustableSize() {
            return false;
        }
    }

    public static class ArrowHead2 extends ArrowHead {
        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        protected void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF pointFRotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF2, pointF, 90.0f);
            PointF pointFRotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointF2, pointF, -90.0f);
            path.moveTo(pointFRotateAroundDegrees.x, pointFRotateAroundDegrees.y);
            path.lineTo(pointF2.x, pointF2.y);
            path.lineTo(pointFRotateAroundDegrees2.x, pointFRotateAroundDegrees2.y);
            path.close();
        }
    }

    public static class ArrowHead3 extends ArrowHead {
        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        protected void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            path.addCircle(pointF.x, pointF.y, commonFuncs.dist(pointF, pointF2), Path.Direction.CCW);
        }
    }

    public static class ArrowHead4 extends ArrowHead {
        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        protected void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF pointFRotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF2, pointF, 45.0f);
            PointF pointFRotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointFRotateAroundDegrees, pointF, 90.0f);
            PointF pointFRotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(pointFRotateAroundDegrees2, pointF, 90.0f);
            PointF pointFRotateAroundDegrees4 = commonFuncs.rotateAroundDegrees(pointFRotateAroundDegrees3, pointF, 90.0f);
            path.moveTo(pointFRotateAroundDegrees.x, pointFRotateAroundDegrees.y);
            path.lineTo(pointFRotateAroundDegrees2.x, pointFRotateAroundDegrees2.y);
            path.lineTo(pointFRotateAroundDegrees3.x, pointFRotateAroundDegrees3.y);
            path.lineTo(pointFRotateAroundDegrees4.x, pointFRotateAroundDegrees4.y);
            path.close();
        }
    }

    public static class ArrowHead5 extends ArrowHead {
        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        protected void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF pointF3 = new PointF(pointF2.x, pointF2.y);
            PointF pointFRotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF3, pointF, 90.0f);
            PointF pointFRotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointFRotateAroundDegrees, pointF, 90.0f);
            PointF pointFRotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(pointFRotateAroundDegrees2, pointF, 90.0f);
            path.moveTo(pointF3.x, pointF3.y);
            path.lineTo(pointFRotateAroundDegrees.x, pointFRotateAroundDegrees.y);
            path.lineTo(pointFRotateAroundDegrees2.x, pointFRotateAroundDegrees2.y);
            path.lineTo(pointFRotateAroundDegrees3.x, pointFRotateAroundDegrees3.y);
            path.close();
        }
    }

    public static class ArrowHead6 extends ArrowHead {
        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        protected void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF pointFPointAlongSegment = commonFuncs.pointAlongSegment(pointF, pointF2, -1.0f);
            PointF pointFPointAlongSegment2 = commonFuncs.pointAlongSegment(pointF, pointFPointAlongSegment, 1.8f);
            PointF pointFPointAlongSegment3 = commonFuncs.pointAlongSegment(pointF, pointFPointAlongSegment, 2.2f);
            PointF pointF3 = new PointF(pointFPointAlongSegment2.x, pointFPointAlongSegment2.y);
            PointF pointF4 = new PointF(pointFPointAlongSegment3.x, pointFPointAlongSegment3.y);
            PointF pointFRotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointFPointAlongSegment2, pointFPointAlongSegment, 90.0f);
            PointF pointFRotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointFPointAlongSegment3, pointFPointAlongSegment, 90.0f);
            PointF pointFRotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(pointF3, pointFPointAlongSegment, -90.0f);
            PointF pointFRotateAroundDegrees4 = commonFuncs.rotateAroundDegrees(pointF4, pointFPointAlongSegment, -90.0f);
            path.moveTo(pointF2.x, pointF2.y);
            path.lineTo(pointFRotateAroundDegrees2.x, pointFRotateAroundDegrees2.y);
            path.lineTo(pointFRotateAroundDegrees.x, pointFRotateAroundDegrees.y);
            path.lineTo(pointF.x, pointF.y);
            path.lineTo(pointFRotateAroundDegrees3.x, pointFRotateAroundDegrees3.y);
            path.lineTo(pointFRotateAroundDegrees4.x, pointFRotateAroundDegrees4.y);
            path.close();
        }
    }

    public static class ArrowHead7 extends ArrowHead {
        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        protected void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            float fDist = commonFuncs.dist(pointF, pointF2);
            PointF pointFRotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF2, pointF, 90.0f);
            PointF pointF3 = new PointF(pointFRotateAroundDegrees.x, pointFRotateAroundDegrees.y);
            float f = fDist * 2.0f;
            commonFuncs.translatePointAlongVector(pointF3, pointF, pointF2, f);
            PointF pointFRotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointF2, pointF, -90.0f);
            PointF pointF4 = new PointF(pointFRotateAroundDegrees2.x, pointFRotateAroundDegrees2.y);
            commonFuncs.translatePointAlongVector(pointF4, pointF, pointF2, f);
            path.moveTo(pointFRotateAroundDegrees.x, pointFRotateAroundDegrees.y);
            path.lineTo(pointF3.x, pointF3.y);
            path.lineTo(pointF2.x, pointF2.y);
            path.lineTo(pointF4.x, pointF4.y);
            path.lineTo(pointFRotateAroundDegrees2.x, pointFRotateAroundDegrees2.y);
        }

        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead
        public final boolean isAdjustableSize() {
            return false;
        }
    }

    public interface OnArrowListener {
        void endChanged(ArrowHead arrowHead);

        void startChanged(ArrowHead arrowHead);
    }

    public ArrowPanel(Context context) {
        super(context);
        this.start = new PointF();
        this.end = new PointF();
        this.middle = new PointF();
        this.middleSize = defaultMiddleSize;
        this.beginArrowMultiplier = 2.0f;
        this.endArrowMultiplier = 2.0f;
        this.handleRad = commonFuncs.dpToPx(6);
        this.pntHandles = new Paint(1);
        this.pntHandlesStroke = new Paint(1);
        this.pntArrow = new Paint(1);
        this.pntArrowStroke = new Paint(1);
        this.startPath = new Path();
        this.middlePath = new Path();
        this.endPath = new Path();
        this.endArrowHead = new ArrowHead2();
        this.startArrowHead = new ArrowHead1();
        this.editShapeReference = null;
        this.renderMode = false;
        this.origin = new PointF();
        this.farthest = new PointF(100.0f, 100.0f);
        this.needUpdateMiddle = true;
        this.needUpdateStart = true;
        this.needUpdateEnd = true;
        this.dragged = null;
        this.dx = 0.0f;
        this.dy = 0.0f;
        this.prevX = 0.0f;
        this.prevY = 0.0f;
        this.PathBounds = new RectF();
        this.fillAlpha = 100;
        this.strokeAlpha = 50;
        setLayerType(1, null);
        this.pntHandles.setColor(-1);
        this.pntHandlesStroke.setColor(Color.argb(160, 0, 0, 0));
        this.pntHandlesStroke.setStyle(Paint.Style.FILL_AND_STROKE);
        this.pntHandlesStroke.setStrokeWidth(commonFuncs.dpToPx(2));
        this.pntArrow.setStyle(Paint.Style.FILL);
        this.pntArrowStroke.setStyle(Paint.Style.STROKE);
    }

    private void drawPaths(Canvas canvas, Paint paint) {
        canvas.drawPath(this.startPath, paint);
        canvas.drawPath(this.middlePath, paint);
        canvas.drawPath(this.endPath, paint);
    }

    private ArrowHead getArrowHeadById(int i) {
        try {
            return (ArrowHead) ArrowHead.subclasses[i].newInstance();
        } catch (Exception unused) {
            return new ArrowHead1();
        }
    }

    public static ArrowHead[] getArrowInstances() {
        ArrowHead[] arrowHeadArr = new ArrowHead[ArrowHead.subclasses.length];
        for (int i = 0; i < arrowHeadArr.length; i++) {
            try {
                arrowHeadArr[i] = (ArrowHead) ArrowHead.subclasses[i].newInstance();
            } catch (Exception unused) {
                arrowHeadArr[i] = new ArrowHead1();
            }
        }
        return arrowHeadArr;
    }

    private int getIdFromArrowHead(ArrowHead arrowHead) {
        if (arrowHead != null) {
            for (int i = 0; i < ArrowHead.subclasses.length; i++) {
                if (arrowHead.getClass().equals(ArrowHead.subclasses[i])) {
                    return i;
                }
            }
        }
        return 0;
    }

    private ArrayList<String> getPositions(int i, int i2) {
        float f = i;
        float f2 = i2;
        return new ArrayList<>(Arrays.asList(String.valueOf(this.start.x / f), String.valueOf(this.start.y / f2), String.valueOf(this.end.x / f), String.valueOf(this.end.y / f2)));
    }

    private void initDefaultStyle() {
        this.middleSize = defaultMiddleSize;
        this.beginArrowMultiplier = 2.0f;
        this.endArrowMultiplier = 2.0f;
        this.endArrowHead = new ArrowHead2();
        this.startArrowHead = new ArrowHead1();
        this.fillOptions = new FillInfo(unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill(), unifiedColor_selector.TYPE_COLOR, Color.parseColor("#212121"), new GradientMaker.GradientFill(), commonFuncs.dpToPxInt(3), Paint.Cap.ROUND);
        post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.1
            @Override // java.lang.Runnable
            public void run() {
                ArrowPanel.this.farthest.set(ArrowPanel.this.getWidth(), ArrowPanel.this.getHeight());
                ArrowPanel.this.start.set(commonFuncs.pointAlongSegment(ArrowPanel.this.farthest, ArrowPanel.this.origin, 0.4f));
                ArrowPanel.this.middle.set(commonFuncs.pointAlongSegment(ArrowPanel.this.farthest, ArrowPanel.this.origin, 0.5f));
                ArrowPanel.this.end.set(commonFuncs.pointAlongSegment(ArrowPanel.this.farthest, ArrowPanel.this.origin, 0.6f));
                ArrowPanel arrowPanel = ArrowPanel.this;
                arrowPanel.needUpdateMiddle = true;
                arrowPanel.needUpdateStart = true;
                arrowPanel.needUpdateEnd = true;
                arrowPanel.invalidate();
                ArrowPanel.this.setVisibility(0);
            }
        });
    }

    private void updatePaint() {
        computeBounds();
        if (this.fillOptions.getFill_type() == unifiedColor_selector.TYPE_GRADIENT) {
            this.pntArrow.setShader(this.fillOptions.getFill_gradient().getShader(this.PathBounds));
        } else {
            this.pntArrow.setShader(null);
            this.pntArrow.setColor(this.fillOptions.getFill_color());
        }
        Paint paint = this.pntArrow;
        double d = this.fillAlpha;
        Double.isNaN(d);
        paint.setAlpha((int) (d * 2.55d));
        if (this.fillOptions.getStroke_type() == unifiedColor_selector.TYPE_GRADIENT) {
            this.pntArrowStroke.setShader(this.fillOptions.getStroke_gradient().getShader(this.PathBounds));
        } else {
            this.pntArrowStroke.setShader(null);
            this.pntArrowStroke.setColor(this.fillOptions.getStroke_color());
        }
        Paint paint2 = this.pntArrowStroke;
        double d2 = this.strokeAlpha;
        Double.isNaN(d2);
        paint2.setAlpha((int) (d2 * 2.55d));
        this.pntArrowStroke.setStrokeWidth(this.fillOptions.getStroke_width());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void updatePositions(int i, int i2, ArrayList<String> arrayList) {
        if (arrayList == null || arrayList.size() != 4) {
            return;
        }
        try {
            float f = i;
            float f2 = i2;
            this.start.set(Float.parseFloat(arrayList.get(0)) * f, Float.parseFloat(arrayList.get(1)) * f2);
            this.end.set(Float.parseFloat(arrayList.get(2)) * f, Float.parseFloat(arrayList.get(3)) * f2);
        } catch (Exception unused) {
        }
    }

    public void clearMe() {
        ShapeComponent shapeComponent = this.editShapeReference;
        if (shapeComponent != null) {
            shapeComponent.unhideTemp();
        }
        this.editShapeReference = null;
        this.listener = null;
    }

    void computeBounds() {
        if (this.needUpdateEnd || this.needUpdateStart || this.needUpdateMiddle) {
            return;
        }
        if (this.fillOptions.getFill_type() == unifiedColor_selector.TYPE_GRADIENT || this.fillOptions.getStroke_type() == unifiedColor_selector.TYPE_GRADIENT) {
            this.PathBounds.set(0.0f, 0.0f, 0.0f, 0.0f);
            commonFuncs.computePathsBounds(this.PathBounds, this.startPath, this.middlePath, this.endPath);
        }
    }

    public Path constructFinalPath() {
        this.tmpPath = new Path();
        this.tmpPath.setFillType(Path.FillType.WINDING);
        this.tmpPath.addPath(this.startPath);
        this.tmpPath.addPath(this.middlePath);
        this.tmpPath.addPath(this.endPath);
        return this.tmpPath;
    }

    public void drawHandles(Canvas canvas, Paint paint) {
        canvas.drawCircle(this.start.x, this.start.y, this.handleRad, paint);
        canvas.drawCircle(this.end.x, this.end.y, this.handleRad, paint);
    }

    public void fromBundle(Bundle bundle) {
        final int containerWidth = MainActivity.helperClass.getContainerWidth();
        final int containerHeight = MainActivity.helperClass.getContainerHeight();
        this.endArrowMultiplier = bundle.getInt(appStateConstants.SHAPE_ARROW_END_MUL, ItemTouchHelper.Callback.DEFAULT_DRAG_ANIMATION_DURATION) / 100.0f;
        this.beginArrowMultiplier = bundle.getInt(appStateConstants.SHAPE_ARROW_START_MUL, ItemTouchHelper.Callback.DEFAULT_DRAG_ANIMATION_DURATION) / 100.0f;
        this.middleSize = Float.parseFloat(bundle.getString(appStateConstants.SHAPE_ARROW_SIZE)) * containerWidth;
        this.endArrowHead = getArrowHeadById(bundle.getInt(appStateConstants.SHAPE_ARROW_END_HEAD, 0));
        this.startArrowHead = getArrowHeadById(bundle.getInt(appStateConstants.SHAPE_ARROW_START_HEAD, 0));
        this.fillOptions.fromBundle(bundle.getBundle(appStateConstants.SHAPE_ARROW_STYLE));
        this.strokeAlpha = bundle.getInt(appStateConstants.SHAPE_ARROW_STROKE_ALPHA, 100);
        this.fillAlpha = bundle.getInt(appStateConstants.SHAPE_ARROW_ALPHA, 255);
        final ArrayList<String> stringArrayList = bundle.getStringArrayList(appStateConstants.SHAPE_ARROW_POSITIONS);
        post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.2
            @Override // java.lang.Runnable
            public void run() {
                ArrowPanel.this.updatePositions(containerWidth, containerHeight, stringArrayList);
                ArrowPanel arrowPanel = ArrowPanel.this;
                arrowPanel.needUpdateMiddle = true;
                arrowPanel.needUpdateStart = true;
                arrowPanel.needUpdateEnd = true;
                arrowPanel.invalidate();
                ArrowPanel.this.setVisibility(0);
            }
        });
    }

    public Bitmap getBitmapFromBezierPanel(int i) throws Exception {
        Rect rect = new Rect(0, 0, getWidth(), getHeight());
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(rect.width() * i, rect.height() * i, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        float f = i;
        canvas.scale(f, f);
        canvas.translate(rect.left * (-1), rect.top * (-1));
        this.renderMode = true;
        draw(canvas);
        this.renderMode = false;
        return bitmapCreateBitmap;
    }

    public void init() {
    }

    public void initiate(OnArrowListener onArrowListener) {
        setVisibility(4);
        ShapeComponent shapeComponent = this.editShapeReference;
        if (shapeComponent == null || shapeComponent.arrowDataBundle == null) {
            initDefaultStyle();
        } else {
            fromBundle(this.editShapeReference.arrowDataBundle);
        }
        this.listener = onArrowListener;
        if (onArrowListener != null) {
            onArrowListener.startChanged(this.startArrowHead);
        }
        if (onArrowListener != null) {
            onArrowListener.endChanged(this.endArrowHead);
        }
        this.changedGeometry = false;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        updatePaths();
        updatePaint();
        if (this.fillOptions.getStroke_width() > 0) {
            drawPaths(canvas, this.pntArrowStroke);
        }
        drawPaths(canvas, this.pntArrow);
        if (!this.renderMode) {
            drawHandles(canvas, this.pntHandlesStroke);
            drawHandles(canvas, this.pntHandles);
        }
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.needUpdateMiddle = true;
        this.needUpdateStart = true;
        this.needUpdateEnd = true;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x00a0  */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.prevX = x;
            this.prevY = y;
            this.dx = 0.0f;
            this.dy = 0.0f;
            float f = this.handleRad * 4.0f;
            PointF pointF = this.middle;
            this.dragged = commonFuncs.getSelected(x, y, f, pointF, this.start, this.end, pointF);
        } else if (actionMasked == 1) {
            MainActivity.helperClass.motionActionUp();
            this.dragged = null;
        } else if (actionMasked == 2) {
            this.dx = x - this.prevX;
            this.dy = y - this.prevY;
            this.prevX = x;
            this.prevY = y;
            PointF pointF2 = this.dragged;
            if (pointF2 != null) {
                pointF2.set(MainActivity.helperClass.snapPosX(this.dragged.x + this.dx, true), MainActivity.helperClass.snapPosY(this.dragged.y + this.dy, true));
                if (this.dragged == this.middle) {
                    PointF pointF3 = this.end;
                    pointF3.set(pointF3.x + this.dx, this.end.y + this.dy);
                    PointF pointF4 = this.start;
                    pointF4.set(pointF4.x + this.dx, this.start.y + this.dy);
                } else {
                    this.middle = commonFuncs.pointAlongSegment(this.start, this.end, 0.5f);
                }
                this.needUpdateMiddle = true;
                this.needUpdateStart = true;
                this.needUpdateEnd = true;
                this.changedGeometry = true;
                invalidate();
            }
        } else if (actionMasked == 3) {
            MainActivity.helperClass.motionActionUp();
            this.dragged = null;
        }
        return true;
    }

    public void prepareEdit(ShapeComponent shapeComponent) {
        this.editShapeReference = shapeComponent;
    }

    public void setArrowSize(int i) {
        this.middleSize = i;
        this.needUpdateMiddle = true;
        this.needUpdateEnd = true;
        this.needUpdateStart = true;
        invalidate();
    }

    public void setBeginArrowMultiplier(float f) {
        this.beginArrowMultiplier = f;
        this.needUpdateStart = true;
        invalidate();
    }

    public void setEndArrowHead(ArrowHead arrowHead) {
        OnArrowListener onArrowListener = this.listener;
        if (onArrowListener != null) {
            onArrowListener.endChanged(arrowHead);
        }
        this.endArrowHead = arrowHead;
        this.needUpdateEnd = true;
        invalidate();
    }

    public void setEndArrowMultiplier(float f) {
        this.endArrowMultiplier = f;
        this.needUpdateEnd = true;
        invalidate();
    }

    public void setFill(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.fillAlpha = (int) (Color.alpha(i2) * 0.39215687f);
        } else {
            this.fillAlpha = 100;
        }
        this.fillOptions.setFill_color(i2);
        this.fillOptions.setFill_gradient(gradientFill);
        this.fillOptions.setFill_type(i);
        invalidate();
    }

    public void setFillOpacity(int i) {
        this.fillAlpha = i;
        invalidate();
    }

    public void setStartArrowHead(ArrowHead arrowHead) {
        OnArrowListener onArrowListener = this.listener;
        if (onArrowListener != null) {
            onArrowListener.startChanged(arrowHead);
        }
        this.startArrowHead = arrowHead;
        this.needUpdateStart = true;
        invalidate();
    }

    public void setStroke(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.strokeAlpha = (int) (Color.alpha(i2) * 0.39215687f);
        } else {
            this.strokeAlpha = 100;
        }
        this.fillOptions.setStroke_color(i2);
        this.fillOptions.setStroke_gradient(gradientFill);
        this.fillOptions.setStroke_type(i);
        invalidate();
    }

    public void setStrokeOpacity(int i) {
        this.strokeAlpha = i;
        invalidate();
    }

    public void setStrokeWidth(int i) {
        this.fillOptions.setStroke_width(i);
        invalidate();
    }

    public Bundle toBundle() {
        Bundle bundle = new Bundle();
        int containerWidth = MainActivity.helperClass.getContainerWidth();
        int containerHeight = MainActivity.helperClass.getContainerHeight();
        bundle.putBundle(appStateConstants.SHAPE_ARROW_STYLE, this.fillOptions.toBundle());
        bundle.putStringArrayList(appStateConstants.SHAPE_ARROW_POSITIONS, getPositions(containerWidth, containerHeight));
        bundle.putInt(appStateConstants.SHAPE_ARROW_END_MUL, (int) (this.endArrowMultiplier * 100.0f));
        bundle.putInt(appStateConstants.SHAPE_ARROW_START_MUL, (int) (this.beginArrowMultiplier * 100.0f));
        bundle.putString(appStateConstants.SHAPE_ARROW_SIZE, String.valueOf(this.middleSize / containerWidth));
        bundle.putInt(appStateConstants.SHAPE_ARROW_END_HEAD, getIdFromArrowHead(this.endArrowHead));
        bundle.putInt(appStateConstants.SHAPE_ARROW_START_HEAD, getIdFromArrowHead(this.startArrowHead));
        bundle.putInt(appStateConstants.SHAPE_ARROW_STROKE_ALPHA, this.strokeAlpha);
        bundle.putInt(appStateConstants.SHAPE_ARROW_ALPHA, this.fillAlpha);
        return bundle;
    }

    void updatePaths() {
        if (this.needUpdateMiddle) {
            this.middlePath.reset();
            PointF pointFPointAlongSegment = commonFuncs.pointAlongSegment(this.start, this.end, 1.0f, this.middleSize);
            PointF pointFPointAlongSegment2 = commonFuncs.pointAlongSegment(this.end, this.start, 1.0f, this.middleSize);
            PointF pointFRotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointFPointAlongSegment, this.end, 90.0f);
            PointF pointFRotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointFPointAlongSegment, this.end, -90.0f);
            PointF pointFRotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(pointFPointAlongSegment2, this.start, 90.0f);
            PointF pointFRotateAroundDegrees4 = commonFuncs.rotateAroundDegrees(pointFPointAlongSegment2, this.start, -90.0f);
            commonFuncs.translatePointAlongVector(pointFRotateAroundDegrees, this.start, this.end, 1.0f);
            commonFuncs.translatePointAlongVector(pointFRotateAroundDegrees2, this.start, this.end, 1.0f);
            commonFuncs.translatePointAlongVector(pointFRotateAroundDegrees3, this.end, this.start, 1.0f);
            commonFuncs.translatePointAlongVector(pointFRotateAroundDegrees4, this.end, this.start, 1.0f);
            this.middlePath.moveTo(pointFRotateAroundDegrees.x, pointFRotateAroundDegrees.y);
            this.middlePath.lineTo(pointFRotateAroundDegrees2.x, pointFRotateAroundDegrees2.y);
            this.middlePath.lineTo(pointFRotateAroundDegrees3.x, pointFRotateAroundDegrees3.y);
            this.middlePath.lineTo(pointFRotateAroundDegrees4.x, pointFRotateAroundDegrees4.y);
            this.middlePath.close();
        }
        if (this.needUpdateEnd) {
            ArrowHead arrowHead = this.endArrowHead;
            Path path = this.endPath;
            PointF pointF = this.end;
            arrowHead.getPath(path, pointF, commonFuncs.pointAlongSegment(this.start, pointF, 1.0f, arrowHead.isAdjustableSize() ? this.endArrowMultiplier * this.middleSize : this.middleSize));
        }
        if (this.needUpdateStart) {
            ArrowHead arrowHead2 = this.startArrowHead;
            Path path2 = this.startPath;
            PointF pointF2 = this.start;
            arrowHead2.getPath(path2, pointF2, commonFuncs.pointAlongSegment(this.end, pointF2, 1.0f, arrowHead2.isAdjustableSize() ? this.beginArrowMultiplier * this.middleSize : this.middleSize));
        }
        this.needUpdateMiddle = false;
        this.needUpdateEnd = false;
        this.needUpdateStart = false;
    }
}
