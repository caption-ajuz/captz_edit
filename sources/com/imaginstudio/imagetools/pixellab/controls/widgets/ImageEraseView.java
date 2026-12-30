package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BmpPathMasks;
import com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath;
import com.imaginstudio.imagetools.pixellab.ShapeObject.EraserMask;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

/* JADX INFO: loaded from: classes.dex */
public class ImageEraseView extends View {
    public static final float defaultStrokeWidth = commonFuncs.dpToPx(7);
    private float TOUCH_TOLERANCE;
    BitmapShader backgroundCheckersShader;
    Rect bounds;
    EraserMode currEraserMode;
    CustomPath currSelectionPath;
    RectF currSelectionRect;
    SelectionShape currSelectionShape;
    int currStrokeBlur;
    float currStrokeWidth;
    TouchMode currTouchMode;
    float dX;
    float dY;
    boolean draggingSecondaryHandle;
    private final boolean enableStripes;
    boolean firstQuadTo;
    int gridSize;
    int handlesDrag;
    Bitmap image;
    RectF imgArea;
    PointF lastSelectionPoint;
    OnMaskChange listener;
    private float mX;
    private float mY;
    public BmpPathMasks masks;
    boolean needUpdateArea;
    float oldX;
    float oldY;
    Paint pntBackgroundCheckers;
    Paint pntBlack;
    Paint pntEraserInd;
    Paint pntGrid;
    Paint pntImg;
    Paint pntMask;
    Paint pntSelection;
    Paint pntSelection2;
    Paint pntSelection3;
    Paint pntSelectionHandle;
    Paint pntSelectionHandleInv;
    OnNeedUpdatePreview previewListener;
    Paint secondaryHandlePaint;
    private final float secondaryHandleRad;
    float selectionHandleRad;
    float selectionHandleRad2;
    public float sizeUnder;
    PointF touchCenterDist;

    enum EraserMode {
        erase,
        select
    }

    public interface OnMaskChange {
        void freeSelCountChanged(int i);

        void imgAreaUpdated(Rect rect);

        void masksCountChanged(int i);

        void selTypeChanged(SelectionShape selectionShape);
    }

    public interface OnNeedUpdatePreview {
        void disable();

        void update(Bitmap bitmap, RectF rectF, PointF pointF, float f, float f2);
    }

    enum SelectionShape {
        free,
        square,
        circle
    }

    enum TouchMode {
        drag,
        none
    }

    public ImageEraseView(Context context, Bitmap bitmap, final OnMaskChange onMaskChange) {
        super(context);
        this.mX = -10000.0f;
        this.mY = -10000.0f;
        this.TOUCH_TOLERANCE = 1.0f;
        this.needUpdateArea = false;
        this.selectionHandleRad = commonFuncs.dpToPx(3) * 2.0f;
        this.selectionHandleRad2 = commonFuncs.dpToPx(5) * 2.0f;
        this.enableStripes = false;
        this.secondaryHandleRad = commonFuncs.dpToPx(10);
        this.secondaryHandlePaint = new Paint(1);
        this.secondaryHandlePaint.setStrokeWidth(commonFuncs.dpToPx(1));
        this.currTouchMode = TouchMode.none;
        this.currEraserMode = EraserMode.erase;
        this.currSelectionShape = SelectionShape.free;
        this.currSelectionPath = new CustomPath();
        this.currSelectionRect = new RectF();
        this.currStrokeWidth = defaultStrokeWidth;
        this.currStrokeBlur = 0;
        this.masks = new BmpPathMasks();
        this.pntGrid = new Paint(1);
        this.gridSize = commonFuncs.dpToPxInt(10);
        this.lastSelectionPoint = new PointF();
        this.firstQuadTo = false;
        this.dX = 0.0f;
        this.dY = 0.0f;
        this.oldX = 0.0f;
        this.oldY = 0.0f;
        this.handlesDrag = -2;
        this.touchCenterDist = new PointF();
        this.pntBlack = new Paint(1);
        this.image = bitmap;
        this.listener = onMaskChange;
        this.pntImg = new Paint(1);
        this.pntImg.setFilterBitmap(true);
        this.pntMask = new Paint(1);
        this.pntMask.setStrokeWidth(5.0f);
        this.pntMask.setStyle(Paint.Style.STROKE);
        this.pntEraserInd = new Paint(1);
        this.pntEraserInd.setStyle(Paint.Style.FILL);
        this.pntSelection = new Paint(1);
        this.pntSelection.setColor(Color.argb(ItemTouchHelper.Callback.DEFAULT_DRAG_ANIMATION_DURATION, 255, 255, 255));
        this.pntSelection.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntSelection.setPathEffect(new DashPathEffect(new float[]{commonFuncs.dpToPx(5), commonFuncs.dpToPx(2)}, 0.0f));
        this.pntSelection.setStyle(Paint.Style.STROKE);
        this.pntSelection2 = new Paint(1);
        this.pntSelection3 = new Paint(1);
        this.pntSelection2.setColor(Color.argb(80, 233, 30, 99));
        this.pntSelection3.setColor(Color.argb(80, 0, 0, 0));
        this.pntSelection3.setStyle(Paint.Style.STROKE);
        this.pntSelection3.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntSelectionHandle = new Paint(1);
        this.pntSelectionHandle.setColor(Color.argb(180, 255, 255, 255));
        this.pntSelectionHandle.setStyle(Paint.Style.FILL);
        this.pntSelectionHandleInv = new Paint(1);
        this.pntSelectionHandleInv.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntSelectionHandleInv.setStyle(Paint.Style.STROKE);
        this.pntSelectionHandleInv.setColor(Color.argb(80, 0, 0, 0));
        this.currSelectionPath.setOnPathChangeListener(new CustomPath.OnPathChange() { // from class: com.imaginstudio.imagetools.pixellab.controls.widgets.ImageEraseView.1
            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.OnPathChange
            public void countChanged(int i) {
                onMaskChange.freeSelCountChanged(i);
            }
        });
        Bitmap bitmapDecodeResource = BitmapFactory.decodeResource(context.getResources(), R.drawable.checkered);
        this.backgroundCheckersShader = bitmapDecodeResource != null ? new BitmapShader(bitmapDecodeResource, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT) : null;
        if (bitmapDecodeResource != null) {
            this.pntBackgroundCheckers = new Paint(1);
            this.pntBackgroundCheckers.setShader(this.backgroundCheckersShader);
        }
        setLayerType(1, null);
    }

    public static void drawMasks(Canvas canvas, Paint paint, BmpPathMasks bmpPathMasks, RectF rectF, BitmapShader bitmapShader) {
        RectF rectF2 = new RectF();
        canvas.save();
        for (EraserMask eraserMask : bmpPathMasks.getMasks()) {
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStyle(eraserMask.isStrokeFill() ? Paint.Style.FILL : Paint.Style.STROKE);
            paint.setStrokeWidth(eraserMask.getStrokeWidth());
            if (bitmapShader != null) {
                paint.setShader(bitmapShader);
            } else {
                paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
            }
            paint.setMaskFilter(eraserMask.blur == 0 ? null : new BlurMaskFilter(eraserMask.blur, BlurMaskFilter.Blur.NORMAL));
            if (!commonFuncs.equalsRectF(eraserMask.relativeArea, rectF2)) {
                rectF2.set(eraserMask.relativeArea);
                canvas.restore();
                canvas.save();
                canvas.scale(rectF.width() / rectF2.width(), rectF.height() / rectF2.height());
                canvas.translate(rectF2.left * (-1.0f), rectF2.top * (-1.0f));
            }
            canvas.drawPath(eraserMask.getPath().getPath(), paint);
        }
        canvas.restore();
    }

    private float getSecondaryHandleOffset() {
        float f = this.sizeUnder;
        if (f > 0.0f) {
            return (this.currStrokeWidth * 0.5f) + this.secondaryHandleRad + f;
        }
        return 0.0f;
    }

    private void updateArea() {
        if (this.needUpdateArea) {
            float fMin = Math.min(((float) this.bounds.width()) / ((float) this.image.getWidth()), ((float) this.bounds.height()) / ((float) this.image.getHeight()));
            this.imgArea = new RectF(0.0f, 0.0f, this.image.getWidth() * fMin, fMin * this.image.getHeight());
            this.imgArea.offset(this.bounds.exactCenterX() - this.imgArea.centerX(), this.bounds.centerY() - this.imgArea.centerY());
            OnMaskChange onMaskChange = this.listener;
            if (onMaskChange != null) {
                onMaskChange.imgAreaUpdated(new Rect((int) Math.ceil(this.imgArea.left), (int) Math.ceil(this.imgArea.top), (int) Math.floor(this.imgArea.right), (int) Math.floor(this.imgArea.bottom)));
            }
            this.needUpdateArea = false;
        }
    }

    private void updateSelectionPathFromRect() {
        if (this.currSelectionShape == SelectionShape.circle) {
            this.currSelectionPath.reset();
            this.currSelectionPath.addOval(this.currSelectionRect);
        } else if (this.currSelectionShape == SelectionShape.square) {
            this.currSelectionPath.reset();
            this.currSelectionPath.addRect(this.currSelectionRect);
        }
    }

    public void delLastFreeSelection() {
        if (this.currSelectionShape == SelectionShape.free) {
            this.currSelectionPath.removeLast();
            invalidate();
        }
    }

    void drawAlphaGrid(Canvas canvas, RectF rectF) {
        if (rectF == null) {
            return;
        }
        this.pntGrid.setColor(Color.argb(150, 255, 255, 255));
        for (int i = 0; this.gridSize * i < rectF.height(); i++) {
            for (int i2 = 0; this.gridSize * i2 < rectF.width(); i2++) {
                boolean z = true;
                boolean z2 = i2 % 2 == 0;
                if (i % 2 != 0) {
                    z = false;
                }
                if (z2 ^ z) {
                    RectF rectF2 = new RectF((this.gridSize * i2) + rectF.left, (this.gridSize * i) + rectF.top, ((i2 + 1) * this.gridSize) + rectF.left, ((i + 1) * this.gridSize) + rectF.top);
                    rectF2.left = Math.max(rectF.left, rectF2.left);
                    rectF2.top = Math.max(rectF.top, rectF2.top);
                    rectF2.bottom = Math.min(rectF.bottom, rectF2.bottom);
                    rectF2.right = Math.min(rectF.right, rectF2.right);
                    canvas.drawRect(rectF2, this.pntGrid);
                }
            }
        }
    }

    void drawStripes(Canvas canvas, RectF rectF) {
        this.pntBlack.setAlpha(150);
        canvas.save();
        canvas.rotate(45.0f, rectF.centerX(), rectF.centerY());
        float fCeil = (int) Math.ceil(Math.sqrt((rectF.width() * rectF.width()) + (rectF.height() * rectF.height())));
        float f = fCeil / 40;
        float fWidth = (fCeil - rectF.width()) * 0.5f;
        float fHeight = (fCeil - rectF.height()) * 0.5f;
        for (float f2 = rectF.left - fWidth; f2 <= rectF.right + fWidth; f2 += f) {
            canvas.drawLine(f2, rectF.top - fHeight, f2, rectF.bottom + fHeight, this.pntBlack);
        }
        canvas.restore();
    }

    public float getCurrentEraserRadius() {
        return this.currStrokeWidth;
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.image != null && this.bounds != null) {
            updateArea();
            Paint paint = this.pntBackgroundCheckers;
            if (paint != null) {
                canvas.drawRect(this.imgArea, paint);
            }
            canvas.drawBitmap(this.image, (Rect) null, this.imgArea, this.pntImg);
            canvas.save();
            canvas.clipRect(this.imgArea);
            canvas.translate(this.imgArea.left, this.imgArea.top);
            drawMasks(canvas, this.pntMask, this.masks, this.imgArea, this.backgroundCheckersShader);
            canvas.translate(this.imgArea.left * (-1.0f), this.imgArea.top * (-1.0f));
            canvas.restore();
            if (this.currEraserMode == EraserMode.erase) {
                if (this.sizeUnder > 0.0f) {
                    this.secondaryHandlePaint.setStyle(Paint.Style.STROKE);
                    this.secondaryHandlePaint.setColor(1962934272);
                    float f = this.mX;
                    float f2 = this.mY;
                    canvas.drawLine(f, f2, f, f2 + getSecondaryHandleOffset(), this.secondaryHandlePaint);
                    canvas.drawCircle(this.mX, this.mY + getSecondaryHandleOffset(), this.secondaryHandleRad, this.secondaryHandlePaint);
                    this.secondaryHandlePaint.setStyle(Paint.Style.FILL);
                    this.secondaryHandlePaint.setColor(-1);
                    float f3 = this.mX;
                    float f4 = this.mY;
                    canvas.drawLine(f3, f4, f3, f4 + getSecondaryHandleOffset(), this.secondaryHandlePaint);
                    canvas.drawCircle(this.mX, this.mY + getSecondaryHandleOffset(), this.secondaryHandleRad, this.secondaryHandlePaint);
                }
                this.pntEraserInd.setColor(-1778384896);
                canvas.drawCircle(this.mX, this.mY, this.currStrokeWidth * 0.5f, this.pntEraserInd);
                this.pntEraserInd.setColor(-1761607681);
                canvas.drawCircle(this.mX, this.mY, this.currStrokeWidth * 0.5f, this.pntEraserInd);
                canvas.drawCircle(this.mX, this.mY, 1.0f, this.pntBlack);
            } else if (this.currEraserMode == EraserMode.select) {
                canvas.drawPath(this.currSelectionPath.getPath(), this.pntSelection2);
                if (this.currSelectionShape == SelectionShape.free || this.currSelectionShape == SelectionShape.square) {
                    canvas.drawPath(this.currSelectionPath.getPath(), this.pntSelection3);
                    canvas.drawPath(this.currSelectionPath.getPath(), this.pntSelection);
                } else if (this.currSelectionShape == SelectionShape.circle) {
                    canvas.drawRect(this.currSelectionRect, this.pntSelection3);
                    canvas.drawRect(this.currSelectionRect, this.pntSelection);
                }
                if (!this.currSelectionPath.isEmpty()) {
                    if (this.currSelectionShape == SelectionShape.free && this.currTouchMode == TouchMode.none) {
                        this.lastSelectionPoint = this.currSelectionPath.getLastPoint();
                        canvas.drawCircle(this.lastSelectionPoint.x, this.lastSelectionPoint.y, this.selectionHandleRad / 1.4f, this.pntSelectionHandleInv);
                        canvas.drawCircle(this.lastSelectionPoint.x, this.lastSelectionPoint.y, this.selectionHandleRad / 1.4f, this.pntSelectionHandle);
                    } else if (this.currSelectionShape == SelectionShape.circle || this.currSelectionShape == SelectionShape.square) {
                        canvas.drawCircle(this.currSelectionRect.centerX(), this.currSelectionRect.top, this.selectionHandleRad2, this.pntSelectionHandleInv);
                        canvas.drawCircle(this.currSelectionRect.left, this.currSelectionRect.centerY(), this.selectionHandleRad2, this.pntSelectionHandleInv);
                        canvas.drawCircle(this.currSelectionRect.right, this.currSelectionRect.bottom, this.selectionHandleRad2, this.pntSelectionHandleInv);
                        canvas.drawCircle(this.currSelectionRect.centerX(), this.currSelectionRect.top, this.selectionHandleRad2, this.pntSelectionHandle);
                        canvas.drawCircle(this.currSelectionRect.left, this.currSelectionRect.centerY(), this.selectionHandleRad2, this.pntSelectionHandle);
                        canvas.drawCircle(this.currSelectionRect.right, this.currSelectionRect.bottom, this.selectionHandleRad2, this.pntSelectionHandle);
                    }
                }
            }
        }
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.bounds = new Rect(0, 0, i, i2);
        int iMin = (int) (Math.min(this.bounds.width(), this.bounds.height()) * 0.05f);
        this.bounds.inset(iMin, iMin);
        this.needUpdateArea = true;
    }

    /* JADX WARN: Code duplicated, block: B:50:0x0244  */
    /* JADX WARN: Code duplicated, block: B:52:0x0248  */
    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent motionEvent) {
        OnNeedUpdatePreview onNeedUpdatePreview;
        float fMax = Math.max((float) Math.floor(this.imgArea.left), Math.min(motionEvent.getX(), (float) Math.ceil(this.imgArea.right)));
        float fMax2 = Math.max((float) Math.floor(this.imgArea.top), Math.min(motionEvent.getY(), (float) Math.ceil(this.imgArea.bottom)));
        int actionMasked = motionEvent.getActionMasked();
        boolean z = false;
        if (actionMasked == 0) {
            if (this.currEraserMode == EraserMode.erase) {
                if (this.sizeUnder > 0.0f) {
                    if (commonFuncs.dist(this.mX, this.mY, motionEvent.getX(), motionEvent.getY()) > this.currStrokeWidth * 0.5f && commonFuncs.dist(this.mX, this.mY + getSecondaryHandleOffset(), motionEvent.getX(), motionEvent.getY()) <= this.secondaryHandleRad * 1.5f) {
                        z = true;
                    }
                    this.draggingSecondaryHandle = z;
                    if (z) {
                        this.touchCenterDist.set(motionEvent.getX() - this.mX, motionEvent.getY() - (this.mY + getSecondaryHandleOffset()));
                        touchFreeModeStart(this.mX, this.mY);
                    } else {
                        this.mX = fMax;
                        this.mY = fMax2;
                        invalidate();
                    }
                } else {
                    touchFreeModeStart(fMax, fMax2);
                }
            } else if (this.currEraserMode == EraserMode.select && this.currSelectionShape == SelectionShape.free) {
                touchFreeModeStart(fMax, fMax2);
            } else if (this.currEraserMode == EraserMode.select) {
                this.handlesDrag = touchedRectSide(new PointF(motionEvent.getX(), motionEvent.getY()), this.currSelectionRect);
            }
            this.oldX = motionEvent.getX();
            this.oldY = motionEvent.getY();
            this.dX = 0.0f;
            this.dY = 0.0f;
            this.currTouchMode = TouchMode.drag;
        } else if (actionMasked == 1) {
            onNeedUpdatePreview = this.previewListener;
            if (onNeedUpdatePreview != null) {
                onNeedUpdatePreview.disable();
            }
            this.handlesDrag = -2;
            if (this.currEraserMode == EraserMode.erase && this.sizeUnder == 0.0f) {
                this.masks.getLast().pointIfNotMoved(fMax, fMax2);
            }
            this.draggingSecondaryHandle = false;
            this.currTouchMode = TouchMode.none;
            invalidate();
        } else if (actionMasked == 2) {
            this.dX = motionEvent.getX() - this.oldX;
            this.dY = motionEvent.getY() - this.oldY;
            this.oldX = motionEvent.getX();
            this.oldY = motionEvent.getY();
            if (this.currEraserMode != EraserMode.select || this.currSelectionShape == SelectionShape.free) {
                if (this.currEraserMode != EraserMode.erase) {
                    touchFreeModeMove(fMax, fMax2);
                } else if (this.sizeUnder <= 0.0f || this.draggingSecondaryHandle) {
                    float f = this.sizeUnder;
                    if (f > 0.0f) {
                        touchFreeModeMove(commonFuncs.clipValue(motionEvent.getX() - this.touchCenterDist.x, this.imgArea.left, this.imgArea.right), commonFuncs.clipValue((motionEvent.getY() - this.touchCenterDist.y) - getSecondaryHandleOffset(), this.imgArea.top, this.imgArea.bottom));
                    } else if (f == 0.0f) {
                        touchFreeModeMove(fMax, fMax2);
                    }
                } else {
                    this.mX = fMax;
                    this.mY = fMax2;
                    invalidate();
                }
                OnNeedUpdatePreview onNeedUpdatePreview2 = this.previewListener;
                if (onNeedUpdatePreview2 != null) {
                    Bitmap bitmap = this.image;
                    RectF rectF = this.imgArea;
                    PointF pointF = new PointF(this.mX, this.mY);
                    float currentEraserRadius = this.currEraserMode == EraserMode.erase ? getCurrentEraserRadius() : defaultStrokeWidth;
                    EraserMode eraserMode = this.currEraserMode;
                    EraserMode eraserMode2 = EraserMode.erase;
                    onNeedUpdatePreview2.update(bitmap, rectF, pointF, currentEraserRadius, 0.0f);
                }
            } else {
                this.imgArea.inset(-1.0f, -1.0f);
                int i = this.handlesDrag;
                if (i == -1) {
                    this.currSelectionRect.offset(Math.min(this.imgArea.right - this.currSelectionRect.right, Math.max(this.imgArea.left - this.currSelectionRect.left, this.dX)), Math.min(this.imgArea.bottom - this.currSelectionRect.bottom, Math.max(this.imgArea.top - this.currSelectionRect.top, this.dY)));
                } else if (i == 0) {
                    this.currSelectionRect.left = Math.max(this.imgArea.left, Math.min(this.currSelectionRect.right, this.currSelectionRect.left + this.dX));
                } else if (i == 1) {
                    this.currSelectionRect.top = Math.max(this.imgArea.top, Math.min(this.currSelectionRect.bottom, this.currSelectionRect.top + this.dY));
                } else if (i == 2) {
                    float fMin = Math.min(this.imgArea.right - this.currSelectionRect.left, Math.max(2.0f, motionEvent.getX() - this.currSelectionRect.left));
                    float fMin2 = Math.min(this.imgArea.bottom - this.currSelectionRect.top, Math.max(2.0f, motionEvent.getY() - this.currSelectionRect.top));
                    float fWidth = this.currSelectionRect.width();
                    float fHeight = this.currSelectionRect.height();
                    float fMin3 = Math.min(fMin / fWidth, fMin2 / fHeight);
                    RectF rectF2 = this.currSelectionRect;
                    rectF2.right = rectF2.left + (fWidth * fMin3);
                    RectF rectF3 = this.currSelectionRect;
                    rectF3.bottom = rectF3.top + (fMin3 * fHeight);
                }
                this.imgArea.inset(1.0f, 1.0f);
                if (this.handlesDrag != -2) {
                    updateSelectionPathFromRect();
                    invalidate();
                }
            }
            this.currTouchMode = TouchMode.drag;
        } else if (actionMasked == 3) {
            onNeedUpdatePreview = this.previewListener;
            if (onNeedUpdatePreview != null) {
                onNeedUpdatePreview.disable();
            }
            this.handlesDrag = -2;
            if (this.currEraserMode == EraserMode.erase) {
                this.masks.getLast().pointIfNotMoved(fMax, fMax2);
            }
            this.draggingSecondaryHandle = false;
            this.currTouchMode = TouchMode.none;
            invalidate();
        }
        return true;
    }

    Rect rectFToRect(RectF rectF) {
        Rect rect = new Rect();
        rectF.roundOut(rect);
        return rect;
    }

    public void removeFreeSelection(boolean z) {
        this.masks.add(new EraserMask(!z ? this.currSelectionPath : this.currSelectionPath.getInverted(this.imgArea, 3), this.imgArea));
        if (this.currSelectionShape == SelectionShape.free) {
            this.currSelectionPath.reset();
        }
        invalidate();
        this.listener.masksCountChanged(this.masks.getCount());
    }

    public void setCurrStrokeBlur(int i) {
        this.currStrokeBlur = i;
    }

    public void setCurrentEraserRadius(int i) {
        this.currStrokeWidth = i;
        invalidate();
    }

    public void setMasks(BmpPathMasks bmpPathMasks) {
        if (bmpPathMasks == null) {
            bmpPathMasks = this.masks;
        }
        this.masks = bmpPathMasks;
        invalidate();
    }

    public void setMode(EraserMode eraserMode) {
        if (eraserMode != this.currEraserMode) {
            this.currSelectionShape = SelectionShape.free;
            this.currSelectionPath.reset();
            this.currEraserMode = eraserMode;
            invalidate();
        }
    }

    public void setPreviewListener(OnNeedUpdatePreview onNeedUpdatePreview) {
        this.previewListener = onNeedUpdatePreview;
    }

    public void setSelectionType(SelectionShape selectionShape) {
        OnMaskChange onMaskChange = this.listener;
        if (onMaskChange != null) {
            onMaskChange.selTypeChanged(selectionShape);
        }
        if (this.currSelectionShape != selectionShape) {
            this.currSelectionShape = selectionShape;
            if (this.currSelectionShape == SelectionShape.square || this.currSelectionShape == SelectionShape.circle) {
                float fMin = Math.min(this.imgArea.width(), this.imgArea.height()) * 0.85f;
                this.currSelectionRect = new RectF(0.0f, 0.0f, fMin, fMin);
                this.currSelectionRect.offset(this.imgArea.centerX() - this.currSelectionRect.centerX(), this.imgArea.centerY() - this.currSelectionRect.centerY());
            }
            this.currSelectionPath.reset();
            updateSelectionPathFromRect();
            invalidate();
        }
    }

    public void setSizeUnder(int i) {
        this.sizeUnder = commonFuncs.dpToPx(i);
        invalidate();
    }

    void touchFreeModeMove(float f, float f2) {
        CustomPath customPath;
        float fAbs = Math.abs(f - this.mX);
        float fAbs2 = Math.abs(f2 - this.mY);
        float f3 = this.TOUCH_TOLERANCE;
        if (fAbs >= f3 || fAbs2 >= f3) {
            CustomPath customPath2 = this.currSelectionPath;
            if (this.currEraserMode == EraserMode.erase) {
                EraserMask last = this.masks.getLast();
                CustomPath path = last.getPath();
                last.moved();
                customPath = path;
            } else {
                customPath = customPath2;
            }
            float f4 = this.mX;
            float f5 = this.mY;
            customPath.quadTo(f4, f5, (f + f4) / 2.0f, (f2 + f5) / 2.0f, this.firstQuadTo);
            this.firstQuadTo = false;
            this.mX = f;
            this.mY = f2;
        }
        invalidate();
    }

    void touchFreeModeStart(float f, float f2) {
        this.firstQuadTo = true;
        if (this.currEraserMode == EraserMode.erase) {
            this.masks.add(new EraserMask(this.currStrokeWidth, false, this.currStrokeBlur, this.imgArea));
            this.masks.getLast().getPath().reset();
            this.masks.getLast().getPath().lineTo(f, f2, this.currSelectionPath.isEmpty());
            this.listener.masksCountChanged(this.masks.getCount());
        } else if (this.currEraserMode == EraserMode.select) {
            CustomPath customPath = this.currSelectionPath;
            customPath.lineTo(f, f2, customPath.isEmpty());
            invalidate();
        }
        this.mX = f;
        this.mY = f2;
    }

    int touchedRectSide(PointF pointF, RectF rectF) {
        float fWidth = this.currSelectionRect.width();
        float f = this.selectionHandleRad2;
        if (fWidth > f * 3.0f) {
            f *= 2.0f;
        }
        int i = (int) f;
        float fHeight = this.currSelectionRect.height();
        float f2 = this.selectionHandleRad2;
        if (fHeight > 3.0f * f2) {
            f2 *= 2.0f;
        }
        RectF rectF2 = new RectF();
        float f3 = i;
        float f4 = (int) f2;
        rectF2.set(rectF.left + f3, rectF.top + f4, rectF.right - f3, rectF.bottom - f4);
        if (rectF2.contains(pointF.x, pointF.y)) {
            return -1;
        }
        rectF2.set(rectF.left - f3, rectF.top, rectF.left + f3, rectF.bottom);
        if (rectF2.contains(pointF.x, pointF.y)) {
            return 0;
        }
        rectF2.set(rectF.left, rectF.top - f4, rectF.right, rectF.top + f4);
        if (rectF2.contains(pointF.x, pointF.y)) {
            return 1;
        }
        rectF2.set(rectF.right - f3, rectF.bottom - f4, rectF.right + f3, rectF.bottom + f4);
        return rectF2.contains(pointF.x, pointF.y) ? 2 : -2;
    }

    public void undoAll() {
        this.masks.remAll();
        invalidate();
        this.listener.masksCountChanged(this.masks.getCount());
    }

    public void undoOp() {
        this.masks.remLast();
        invalidate();
        this.listener.masksCountChanged(this.masks.getCount());
    }
}
