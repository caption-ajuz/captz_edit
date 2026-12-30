###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.colorHandle (com.imaginstudio.imagetools.pixellab.controls.widgets.colorHandle)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;
.super Landroid/view/View;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/view/View;",
        "Ljava/lang/Comparable<",
        "Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;",
        ">;"
    }
.end annotation


# instance fields
.field private _xDelta:I

.field private _yDelta:I

.field private backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field private color:I

.field final handleH:I

.field final handleW:I

.field private final parentHeight:I

.field parentWidth:I

.field private position:I

.field root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

.field private selectedHandle:Z

.field touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;


# direct methods
.method constructor <init>(Landroid/content/Context;IIIILandroid/graphics/drawable/Drawable;)V
    .registers 7

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x1a

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    const/high16 p1, -0x1000000

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->selectedHandle:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentWidth:I

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentHeight:I

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private calculateContrastColor(I)I
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/4 v3, 0x2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    const/4 v3, 0x1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float v0, v0

    const/4 v3, 0x4

    const v2, 0x3e991687    # 0.299f

    mul-float v0, v0, v2

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float v1, v1, v2

    const/4 v3, 0x6

    add-float/2addr v0, v1

    int-to-float p1, p1

    const v1, 0x3de978d5    # 0.114f

    mul-float p1, p1, v1

    add-float/2addr v0, p1

    const/high16 p1, 0x433a0000    # 186.0f

    cmpl-float p1, v0, p1

    if-lez p1, :cond_30

    const p1, -0xbbbbbc

    goto :goto_33

    :cond_30
    const p1, -0x333334

    :goto_33
    return p1
.end method


# virtual methods
.method public compareTo(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)I
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result p1

    const/4 v1, 0x1

    sub-int/2addr v0, p1

    const/4 v1, 0x2

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->compareTo(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)I

    move-result p1

    return p1
.end method

.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    const/4 v2, 0x2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x3

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x4

    float-to-int p1, p1

    const/4 v2, 0x4

    return p1
.end method

.method drawStripes(Landroid/graphics/Rect;Landroid/graphics/Canvas;II)V
    .registers 16

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/4 v10, 0x4

    mul-int v0, v0, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int v1, v1, v2

    add-int/2addr v0, v1

    const/4 v10, 0x0

    int-to-double v0, v0

    const/4 v10, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/4 v10, 0x1

    const-wide v1, 0x3fe921fb54442d18L    # 0.7853981633974483

    const-wide v1, 0x3fe921fb54442d18L    # 0.7853981633974483

    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    const/4 v10, 0x1

    double-to-float v1, v1

    const/4 v10, 0x2

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    const/4 v10, 0x0

    int-to-float v2, p3

    div-float/2addr p1, v2

    new-instance v2, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v10, 0x3

    invoke-direct {p0, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->calculateContrastColor(I)I

    move-result p4

    const/4 v10, 0x5

    invoke-virtual {v2, p4}, Landroid/graphics/Paint;->setColor(I)V

    mul-int/lit8 p4, p3, 0x2

    const/4 v10, 0x7

    int-to-float p4, p4

    div-float p4, v0, p4

    invoke-virtual {v2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v10, 0x4

    const/4 p4, 0x1

    :goto_5f
    if-ge p4, p3, :cond_92

    new-instance v4, Landroid/graphics/PointF;

    const/4 v5, 0x0

    int-to-float v6, p4

    mul-float v6, v6, p1

    const/4 v10, 0x4

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v5, Landroid/graphics/PointF;

    iget v6, v4, Landroid/graphics/PointF;->x:F

    mul-float v7, v0, v3

    add-float/2addr v6, v7

    iget v7, v4, Landroid/graphics/PointF;->y:F

    mul-float v8, v0, v1

    add-float/2addr v7, v8

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    iget v6, v4, Landroid/graphics/PointF;->x:F

    iget v7, v4, Landroid/graphics/PointF;->y:F

    const/4 v10, 0x5

    iget v8, v5, Landroid/graphics/PointF;->x:F

    iget v9, v5, Landroid/graphics/PointF;->y:F

    move-object v4, p2

    move v5, v6

    const/4 v10, 0x4

    move v6, v7

    const/4 v10, 0x0

    move v7, v8

    move v8, v9

    move-object v9, v2

    move-object v9, v2

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_5f

    :cond_92
    const/4 v10, 0x7

    return-void
.end method

.method public getColor()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    return v0
.end method

.method public getPosition()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    return v0
.end method

.method public invalidate()V
    .registers 2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidateOuterParent()V

    const/4 v0, 0x3

    invoke-super {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method invalidateOuterParent()V
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x4

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x4

    if-eqz v0, :cond_2a

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v1, 0x3

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidate()V

    :cond_2a
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    const/4 v8, 0x5

    const/4 v1, 0x6

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v2

    neg-int v2, v2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v3

    neg-int v3, v3

    const/4 v8, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->inset(II)V

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    new-instance v0, Landroid/graphics/Paint;

    const/4 v8, 0x3

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v8, 0x7

    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const/4 v4, 0x0

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v5

    const/4 v8, 0x0

    int-to-float v5, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v6

    const/4 v8, 0x4

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    sub-int/2addr v6, v7

    const/4 v8, 0x3

    int-to-float v6, v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v5

    const/4 v8, 0x4

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    const/4 v8, 0x0

    div-float/2addr v5, v6

    const/4 v8, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v6

    const/4 v8, 0x6

    int-to-float v6, v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v5

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    sub-int/2addr v5, v6

    int-to-float v5, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v8, 0x6

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->selectedHandle:Z

    const/16 v5, 0xff

    if-eqz v4, :cond_97

    sget-object v4, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v8, 0x4

    const-string v4, "#0s0f9f"

    const-string v4, "#ff9800"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const/4 v8, 0x2

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v8, 0x3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v1

    const/4 v8, 0x4

    int-to-float v1, v1

    const/4 v8, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_97
    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, -0xbbbbbc

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v8, 0x3

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v1

    const/4 v8, 0x6

    int-to-float v1, v1

    const/4 v8, 0x7

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v8, 0x6

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v8, 0x7

    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    sub-int/2addr v4, v5

    const/4 v5, 0x0

    invoke-direct {v1, v5, v5, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Rect;->inset(II)V

    const/4 v8, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    const/4 v8, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 v8, 0x0

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    const/4 v0, 0x1

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentHeight:I

    const/4 v0, 0x5

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    const/4 v4, 0x2

    float-to-int v0, v0

    const/4 v4, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    const/4 v4, 0x7

    float-to-int v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    if-nez v2, :cond_1a

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const/4 v4, 0x0

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    :cond_1a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v4, 0x1

    and-int/lit16 p1, p1, 0xff

    const/4 v4, 0x5

    const/4 v2, 0x1

    const/4 v4, 0x2

    if-eqz p1, :cond_7f

    if-eq p1, v2, :cond_76

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2c

    goto :goto_99

    :cond_2c
    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v4, 0x7

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->_xDelta:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentWidth:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v4, 0x4

    const/4 v1, 0x0

    const/4 v4, 0x7

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const/4 v4, 0x2

    iget v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    int-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentWidth:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    const/4 v4, 0x1

    sub-int/2addr v1, v3

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float v0, v0, v1

    const/4 v4, 0x7

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    const/4 v4, 0x7

    const/16 v0, -0xfa

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->requestLayout()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    const/4 v4, 0x6

    if-eqz p1, :cond_72

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;->onHandleMoveEvent()V

    :cond_72
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidate()V

    goto :goto_99

    :cond_76
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    if-eqz p1, :cond_99

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;->onHandleDoneEvent()V

    const/4 v4, 0x1

    goto :goto_99

    :cond_7f
    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v4, 0x2

    iget v3, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->_xDelta:I

    iget p1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->_yDelta:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    if-eqz p1, :cond_99

    const/4 v4, 0x7

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;->onHandleTouchEvent(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)V

    :cond_99
    :goto_99
    const/4 v4, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    if-eqz p1, :cond_a1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->invalidate()V

    :cond_a1
    return v2
.end method

.method public setColor(I)V
    .registers 3

    const/4 v0, 0x3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidate()V

    return-void
.end method

.method public setPosition(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    return-void
.end method

.method setTouchListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    return-void
.end method

.method public toggleSelect(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->selectedHandle:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.colorHandle.OnHandleTouchListener (com.imaginstudio.imagetools.pixellab.controls.widgets.colorHandle$OnHandleTouchListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnHandleTouchListener"
.end annotation


# virtual methods
.method public abstract onHandleDoneEvent()V
.end method

.method public abstract onHandleMoveEvent()V
.end method

.method public abstract onHandleTouchEvent(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)V
.end method
