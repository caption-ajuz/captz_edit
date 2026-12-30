###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ImageShowPick (com.imaginstudio.imagetools.pixellab.controls.widgets.ImageShowPick)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;
.super Landroid/view/View;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;
    }
.end annotation


# instance fields
.field ballRadius:F

.field bounds:Landroid/graphics/RectF;

.field public currColor:I

.field currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

.field dX:F

.field dY:F

.field listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;

.field pickColorPoint:Landroid/graphics/PointF;

.field pntBall:Landroid/graphics/Paint;

.field pntBorder:Landroid/graphics/Paint;

.field pntImage:Landroid/graphics/Paint;

.field pntPoint:Landroid/graphics/Paint;

.field previousX:F

.field previousY:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->bounds:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/PointF;

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    const/high16 p2, -0x1000000

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currColor:I

    const/16 v1, 0xf

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->ballRadius:F

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dX:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dY:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousX:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousY:F

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntImage:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBall:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBall:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/16 v2, 0x32

    invoke-static {v2, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBorder:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBorder:Landroid/graphics/Paint;

    const/16 v1, 0xff

    const/16 v2, 0xc8

    invoke-static {v2, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBorder:Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBorder:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntPoint:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntPoint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private updateCurrColor()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz v0, :cond_21

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    const/4 v3, 0x0

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getColorAt(FF)I

    move-result v0

    const/4 v3, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currColor:I

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;

    if-eqz v0, :cond_21

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currColor:I

    const/4 v3, 0x2

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;->colorChanged(I)V

    :cond_21
    const/4 v3, 0x6

    return-void
.end method


# virtual methods
.method public synthetic lambda$selected$0$ImageShowPick(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->copyForDisplay(Landroid/graphics/RectF;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    move-result-object p1

    const/4 v2, 0x5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v2, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    const/4 v2, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/4 v2, 0x7

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->set(FF)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->updateCurrColor()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->invalidate()V

    const/4 v2, 0x7

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->isInEditMode()Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_16

    const-string v0, "f6s#344"

    const-string v0, "#f44336"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    goto :goto_54

    :cond_16
    const/4 v4, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->bounds:Landroid/graphics/RectF;

    const/4 v4, 0x1

    if-eqz v0, :cond_54

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v4, 0x1

    if-eqz v0, :cond_24

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->draw(Landroid/graphics/Canvas;)V

    :cond_24
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    const/4 v4, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    const/4 v4, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->ballRadius:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBall:Landroid/graphics/Paint;

    const/4 v4, 0x7

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v4, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->ballRadius:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    const/4 v4, 0x4

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pntPoint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    :cond_54
    :goto_54
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 v0, 0x1

    new-instance p3, Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 p4, 0x0

    const/4 v0, 0x2

    invoke-direct {p3, p4, p4, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->bounds:Landroid/graphics/RectF;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->bounds:Landroid/graphics/RectF;

    const/4 p2, 0x5

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p3

    int-to-float p3, p3

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p2

    int-to-float p2, p2

    const/4 v0, 0x2

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RectF;->inset(FF)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz v0, :cond_9f

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getImgArea()Landroid/graphics/Rect;

    move-result-object v0

    if-nez v0, :cond_c

    goto/16 :goto_9f

    :cond_c
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v3, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getImgArea()Landroid/graphics/Rect;

    move-result-object v1

    const/4 v3, 0x2

    iget v1, v1, Landroid/graphics/Rect;->right:I

    int-to-float v1, v1

    const/4 v3, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getImgArea()Landroid/graphics/Rect;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    const/4 v3, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v3, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getImgArea()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    const/4 v3, 0x6

    int-to-float v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currResImage:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getImgArea()Landroid/graphics/Rect;

    move-result-object v2

    const/4 v3, 0x4

    iget v2, v2, Landroid/graphics/Rect;->top:I

    const/4 v3, 0x7

    int-to-float v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v3, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v3, 0x2

    if-eqz p1, :cond_83

    const/4 v2, 0x2

    const/4 v3, 0x5

    if-eq p1, v2, :cond_5e

    goto :goto_9c

    :cond_5e
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousX:F

    const/4 v3, 0x4

    sub-float p1, v0, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dX:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousY:F

    sub-float p1, v1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dY:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousX:F

    const/4 v3, 0x1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousY:F

    const/4 v3, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dX:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dY:F

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->offset(FF)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->updateCurrColor()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->invalidate()V

    const/4 v3, 0x3

    goto :goto_9c

    :cond_83
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->pickColorPoint:Landroid/graphics/PointF;

    iput v0, p1, Landroid/graphics/PointF;->x:F

    iput v1, p1, Landroid/graphics/PointF;->y:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->updateCurrColor()V

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->invalidate()V

    const/4 p1, 0x3

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dX:F

    const/4 v3, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->dY:F

    const/4 v3, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousX:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->previousY:F

    :goto_9c
    const/4 p1, 0x7

    const/4 p1, 0x1

    return p1

    :cond_9f
    :goto_9f
    const/4 v3, 0x7

    const/4 p1, 0x0

    return p1
.end method

.method public selected(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V
    .registers 4

    const/4 v1, 0x5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ImageShowPick.OnColorChange (com.imaginstudio.imagetools.pixellab.controls.widgets.ImageShowPick$OnColorChange)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$OnColorChange;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "OnColorChange"
.end annotation


# virtual methods
.method public abstract colorChanged(I)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76schdEU (com.imaginstudio.imagetools.pixellab.controls.widgets.-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;

.field private final synthetic f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImageShowPick$W9XPQYWpe2QxkXbg8c76s-chdEU;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->lambda$selected$0$ImageShowPick(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    return-void
.end method
