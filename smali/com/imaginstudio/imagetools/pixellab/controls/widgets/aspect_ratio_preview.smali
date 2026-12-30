###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.aspect_ratio_preview (com.imaginstudio.imagetools.pixellab.controls.widgets.aspect_ratio_preview)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;
.super Landroid/view/View;


# instance fields
.field bounds:Landroid/graphics/RectF;

.field height:I

.field width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->width:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->height:I

    return-void
.end method


# virtual methods
.method dpToPixels(I)F
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x6

    return p1
.end method

.method public getAspectX()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->width:I

    return v0
.end method

.method public getAspectY()I
    .registers 3

    const/4 v1, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->height:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v5, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v5, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->getMeasuredWidth()I

    move-result v1

    const/4 v5, 0x6

    int-to-float v1, v1

    const/4 v5, 0x0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->width:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->height:I

    const/4 v5, 0x0

    int-to-float v2, v2

    const/4 v5, 0x7

    div-float/2addr v0, v2

    const/4 v5, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v5, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->height:I

    int-to-float v1, v1

    mul-float v1, v1, v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->width:I

    const/4 v5, 0x0

    int-to-float v2, v2

    mul-float v0, v0, v2

    new-instance v2, Landroid/graphics/RectF;

    const/4 v3, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x2

    invoke-direct {v2, v3, v3, v0, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->bounds:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->getMeasuredWidth()I

    move-result v1

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->getMeasuredHeight()I

    move-result v2

    const/4 v5, 0x1

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    const/4 v5, 0x0

    int-to-float v2, v2

    const/4 v5, 0x6

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->bounds:Landroid/graphics/RectF;

    const/4 v5, 0x7

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    const/4 v5, 0x4

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    const/4 v5, 0x6

    int-to-float v0, v0

    const/4 v5, 0x6

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->bounds:Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v0, v3

    invoke-virtual {v1, v2, v0}, Landroid/graphics/RectF;->offset(FF)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    const/4 v5, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v5, 0x7

    const-string v1, "#ffc107"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->bounds:Landroid/graphics/RectF;

    const/4 v5, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x2

    const/4 v5, 0x0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->dpToPixels(I)F

    move-result v2

    const/4 v5, 0x1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const-string v2, "#e91e63"

    const/4 v5, 0x5

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->dpToPixels(I)F

    move-result v3

    const/4 v5, 0x1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->dpToPixels(I)F

    move-result v1

    const/4 v5, 0x4

    div-float/2addr v1, v4

    invoke-virtual {v2, v3, v1}, Landroid/graphics/RectF;->inset(FF)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    const/4 v5, 0x7

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public setAspectX(I)V
    .registers 3

    const/4 v0, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->width:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->invalidate()V

    return-void
.end method

.method public setAspectY(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->height:I

    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspect_ratio_preview;->invalidate()V

    return-void
.end method
