package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public class DrawingPanel extends View implements View.OnTouchListener {
    private static final float MAXP = 0.75f;
    private static final float MINP = 0.25f;
    private static final String TAG = "DrawView";
    private static final float minTolerance = 0.1f;
    private float TOUCH_TOLERANCE;
    private int currBlur;
    private int currColor;
    private boolean currDashed;
    private boolean currFill;
    private boolean currNeon;
    private PenType currPenType;
    private int currStrokeWidth;
    float currX;
    float currY;
    private LinkedList<drawing> drawings;
    boolean isDrawing;
    private Paint mPaint;
    private float mX;
    private float mY;
    Paint pntEraser;
    Paint pntEraserBorder;
    private static final float DEFAULT_TOUCH_TOLERANCE = commonFuncs.dpToPx(3);
    private static final float maxTolerance = commonFuncs.dpToPx(12);

    public enum PenType {
        default_pen,
        eraser
    }

    class drawing {
        int blur;
        int color;
        boolean dashed;
        boolean fill;
        private float initX;
        private float initY;
        boolean neon;
        Path path;
        public boolean stillDrawing = true;
        int strokeWidth;
        PenType type;

        public drawing(int i, int i2, boolean z, boolean z2, boolean z3, Path path, int i3, PenType penType, float f, float f2) {
            this.initY = 0.0f;
            this.initX = 0.0f;
            this.type = PenType.default_pen;
            this.blur = i;
            this.color = i2;
            this.dashed = z;
            this.fill = z2;
            this.neon = z3;
            this.path = path;
            this.strokeWidth = i3;
            this.type = penType;
            this.initX = f;
            this.initY = f2;
        }

        public void doneDrawing() {
            this.stillDrawing = false;
        }

        public int getBlur() {
            return this.blur;
        }

        public int getColor() {
            return this.color;
        }

        public Path getPath() {
            return this.path;
        }

        public int getStrokeWidth() {
            return this.strokeWidth;
        }

        public boolean isDashed() {
            return this.dashed;
        }

        public boolean isFill() {
            return this.fill;
        }

        public boolean isNeon() {
            return this.neon;
        }
    }

    public DrawingPanel(Context context, int i, int i2) {
        super(context);
        this.drawings = new LinkedList<>();
        this.TOUCH_TOLERANCE = DEFAULT_TOUCH_TOLERANCE;
        this.currPenType = PenType.default_pen;
        this.isDrawing = false;
        setLayerType(1, null);
        setFocusable(true);
        setFocusableInTouchMode(true);
        this.currColor = i;
        this.currStrokeWidth = i2;
        setOnTouchListener(this);
        this.mPaint = new Paint();
        this.mPaint.setAntiAlias(true);
        this.mPaint.setDither(true);
        this.mPaint.setColor(i);
        this.mPaint.setStrokeJoin(Paint.Join.ROUND);
        this.mPaint.setStrokeCap(Paint.Cap.ROUND);
        this.mPaint.setStrokeWidth(i2);
        this.pntEraser = new Paint(1);
        this.pntEraser.setColor(Color.argb(180, 255, 255, 255));
        this.pntEraserBorder = new Paint(1);
        this.pntEraserBorder.setColor(Color.argb(64, 0, 0, 0));
        this.pntEraserBorder.setStyle(Paint.Style.STROKE);
    }

    private drawing getCurrDrawing() {
        LinkedList<drawing> linkedList = this.drawings;
        if (linkedList == null || linkedList.isEmpty()) {
            return null;
        }
        return this.drawings.getLast();
    }

    private Path getCurrPath() {
        LinkedList<drawing> linkedList = this.drawings;
        if (linkedList == null || linkedList.isEmpty()) {
            return null;
        }
        return this.drawings.getLast().getPath();
    }

    private void touch_move(float f, float f2) {
        if (getCurrPath() != null) {
            float fAbs = Math.abs(f - this.mX);
            float fAbs2 = Math.abs(f2 - this.mY);
            float f3 = this.TOUCH_TOLERANCE;
            if (fAbs >= f3 || fAbs2 >= f3) {
                Path currPath = getCurrPath();
                float f4 = this.mX;
                float f5 = this.mY;
                currPath.quadTo(f4, f5, (f + f4) / 2.0f, (f2 + f5) / 2.0f);
                this.mX = f;
                this.mY = f2;
            }
        }
    }

    private void touch_start(float f, float f2) {
        this.drawings.add(new drawing(this.currBlur, this.currColor, this.currDashed, this.currFill, this.currNeon, new Path(), this.currStrokeWidth, this.currPenType, f, f2));
        if (getCurrPath() != null) {
            getCurrPath().reset();
            getCurrPath().moveTo(f, f2);
            this.mX = f;
            this.mY = f2;
        }
    }

    private void touch_up() {
        if (getCurrPath() != null) {
            getCurrPath().lineTo(this.mX, this.mY);
        }
        if (getCurrDrawing() != null) {
            getCurrDrawing().doneDrawing();
        }
    }

    public void clearMe() {
        if (this.drawings.isEmpty()) {
            return;
        }
        this.drawings.clear();
        invalidate();
    }

    public boolean drawingsEmpty() {
        return this.drawings.isEmpty();
    }

    public int getCurrStrokeWidth() {
        return this.currStrokeWidth;
    }

    public int getSmoothness() {
        return (int) (((this.TOUCH_TOLERANCE - minTolerance) / (maxTolerance - minTolerance)) * 100.0f);
    }

    public boolean isDrawing() {
        return !drawingsEmpty() && getVisibility() == 0;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        for (drawing drawingVar : this.drawings) {
            this.mPaint.setXfermode(drawingVar.type == PenType.eraser ? new PorterDuffXfermode(PorterDuff.Mode.CLEAR) : null);
            this.mPaint.setStyle(Paint.Style.STROKE);
            if (drawingVar.isFill() && !drawingVar.stillDrawing) {
                this.mPaint.setStyle(Paint.Style.FILL);
            }
            if (drawingVar.isDashed()) {
                this.mPaint.setPathEffect(new DashPathEffect(new float[]{drawingVar.getStrokeWidth() + 10, drawingVar.getStrokeWidth() + 20}, 0.0f));
            }
            this.mPaint.setStrokeWidth(!drawingVar.isFill() ? drawingVar.getStrokeWidth() : 4.0f);
            this.mPaint.setColor(drawingVar.getColor());
            if (drawingVar.isNeon()) {
                this.mPaint.setMaskFilter(new BlurMaskFilter(11.0f, BlurMaskFilter.Blur.NORMAL));
                canvas.drawPath(drawingVar.getPath(), this.mPaint);
            }
            this.mPaint.setMaskFilter(drawingVar.getBlur() != 0 ? new BlurMaskFilter(drawingVar.getBlur(), BlurMaskFilter.Blur.NORMAL) : null);
            canvas.drawPath(drawingVar.getPath(), this.mPaint);
            this.mPaint.setMaskFilter(null);
            this.mPaint.setPathEffect(null);
        }
        if (this.isDrawing && this.currPenType == PenType.eraser) {
            canvas.drawCircle(this.currX, this.currY, this.currStrokeWidth * 0.5f, this.pntEraserBorder);
            canvas.drawCircle(this.currX, this.currY, this.currStrokeWidth * 0.5f, this.pntEraser);
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0037  */
    @Override // android.view.View.OnTouchListener
    public boolean onTouch(View view, MotionEvent motionEvent) {
        float x = motionEvent.getX();
        this.currX = x;
        float y = motionEvent.getY();
        this.currY = y;
        int action = motionEvent.getAction();
        if (action == 0) {
            touch_start(x, y);
            this.isDrawing = true;
            invalidate();
        } else if (action == 1) {
            touch_up();
            this.isDrawing = false;
            MainActivity.helperClass.motionActionUp();
            invalidate();
        } else if (action == 2) {
            touch_move(MainActivity.helperClass.snapPosX(x, false), MainActivity.helperClass.snapPosY(y, false));
            invalidate();
        } else if (action == 3) {
            touch_up();
            this.isDrawing = false;
            MainActivity.helperClass.motionActionUp();
            invalidate();
        }
        return true;
    }

    public void restoreOptions() {
        this.TOUCH_TOLERANCE = DEFAULT_TOUCH_TOLERANCE;
        this.currPenType = PenType.default_pen;
    }

    public void setCurrBlur(int i) {
        this.currBlur = i;
    }

    public void setCurrColor(int i) {
        this.currColor = i;
    }

    public void setCurrDashed(boolean z) {
        this.currDashed = z;
    }

    public void setCurrFill(boolean z) {
        this.currFill = z;
    }

    public void setCurrNeon(boolean z) {
        this.currNeon = z;
    }

    public void setCurrPenType(PenType penType) {
        this.currPenType = penType;
    }

    public void setCurrStrokeWidth(int i) {
        this.currStrokeWidth = i;
    }

    public void setSmoothness(int i) {
        this.TOUCH_TOLERANCE = (((maxTolerance - minTolerance) * i) / 100.0f) + minTolerance;
    }

    public void undo() {
        if (!this.drawings.isEmpty()) {
            this.drawings.removeLast();
        }
        invalidate();
    }
}
