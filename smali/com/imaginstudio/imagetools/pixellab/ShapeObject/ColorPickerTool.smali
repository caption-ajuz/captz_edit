###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ColorPickerTool (com.imaginstudio.imagetools.pixellab.ShapeObject.ColorPickerTool)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;
.super Landroid/view/View;


# instance fields
.field currPickedColor:I

.field drawingPaint:Landroid/graphics/Paint;

.field handleRad:I

.field margin:I

.field pickedColorCoordinates:Landroid/graphics/Point;

.field previewRad:I

.field shapeArea:Landroid/graphics/RectF;

.field shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Point;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Landroid/graphics/Point;-><init>(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    const/16 v0, 0x19

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->currPickedColor:I

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method clipPointToShapeArea(FF)Landroid/graphics/Point;
    .registers 7

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    if-nez v0, :cond_e

    new-instance p1, Landroid/graphics/Point;

    const/4 v3, 0x7

    const/4 p2, 0x0

    invoke-direct {p1, p2, p2}, Landroid/graphics/Point;-><init>(II)V

    return-object p1

    :cond_e
    const/4 v3, 0x4

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    const/4 v3, 0x2

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v3, 0x2

    add-float/2addr v1, v2

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v3, 0x7

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v3, 0x0

    float-to-int p1, p1

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/4 v3, 0x3

    add-float/2addr v1, v2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/4 v3, 0x5

    float-to-int p2, p2

    new-instance v0, Landroid/graphics/Point;

    const/4 v3, 0x4

    invoke-direct {v0, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public disable()V
    .registers 4

    const/4 v2, 0x2

    const/4 v0, 0x0

    const/4 v2, 0x6

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->setVisibility(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->restoreRotations()V

    :cond_11
    const/4 v2, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-void
.end method

.method dpToPixels(I)I
    .registers 5

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method drawToBottom()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    const/4 v2, 0x7

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    const/4 v2, 0x3

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    mul-int/lit8 v1, v1, 0x2

    const/4 v2, 0x5

    sub-int/2addr v0, v1

    if-gez v0, :cond_17

    const/4 v2, 0x7

    const/4 v0, 0x1

    goto :goto_18

    :cond_17
    const/4 v0, 0x0

    :goto_18
    return v0
.end method

.method public enable(Landroid/graphics/RectF;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 5

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v1, 0x7

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p2, v0, p1}, Landroid/graphics/Point;->set(II)V

    const/4 v1, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->getPixelColor(II)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->currPickedColor:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz p1, :cond_3a

    const/4 v1, 0x2

    const/4 p2, 0x1

    invoke-virtual {p1, p2, p2, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRotations(ZZZ)V

    :cond_3a
    return-void
.end method

.method public getPickedColor()I
    .registers 3

    const/4 v1, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->currPickedColor:I

    return v0
.end method

.method getPixelColor(II)I
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_1b

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    const/4 v2, 0x2

    if-eqz v1, :cond_1b

    iget v1, v1, Landroid/graphics/RectF;->left:F

    float-to-int v1, v1

    sub-int/2addr p1, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    float-to-int v1, v1

    const/4 v2, 0x0

    sub-int/2addr p2, v1

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getColorAt(II)I

    move-result p1

    const/4 v2, 0x1

    return p1

    :cond_1b
    const/4 v2, 0x7

    const/4 p1, 0x0

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    const/4 v9, 0x2

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v0, -0x1

    const/4 v9, 0x2

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v9, 0x4

    const/16 v6, 0x64

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeArea:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Region$Op;->DIFFERENCE:Landroid/graphics/Region$Op;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z

    const/4 v9, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->getWidth()I

    move-result v0

    const/4 v9, 0x4

    int-to-float v3, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->getHeight()I

    move-result v0

    int-to-float v4, v0

    const/4 v1, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v2, 0x0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v9, 0x7

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x6

    const/4 v1, 0x1

    const/4 v9, 0x5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    const/4 v9, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_21b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x2

    const/16 v1, 0x96

    const/4 v2, 0x0

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    const/4 v9, 0x4

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x5

    iget v0, v0, Landroid/graphics/Point;->x:I

    const/4 v9, 0x3

    int-to-float v0, v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x2

    invoke-virtual {p1, v0, v3, v4}, Landroid/graphics/Canvas;->drawPoint(FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x5

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x0

    const/4 v3, 0x3

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v3

    const/4 v9, 0x5

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x3

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x4

    iget v3, v3, Landroid/graphics/Point;->y:I

    int-to-float v3, v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    int-to-float v4, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-static {v1, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v9, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v4, 0x2

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v5

    int-to-float v5, v5

    const/4 v9, 0x7

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x5

    iget v5, v5, Landroid/graphics/Point;->y:I

    int-to-float v5, v5

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    int-to-float v7, v7

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x3

    invoke-virtual {p1, v0, v5, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v9, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-static {v6, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/4 v9, 0x2

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v9, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x1

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x7

    iget v5, v5, Landroid/graphics/Point;->y:I

    const/4 v9, 0x2

    int-to-float v5, v5

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    int-to-float v7, v7

    const/4 v9, 0x4

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v5, v7, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawToBottom()Z

    move-result v0

    const/4 v5, 0x5

    const/4 v5, 0x5

    const/4 v9, 0x4

    if-nez v0, :cond_184

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-static {v6, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v9, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    const/4 v9, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x0

    iget v2, v2, Landroid/graphics/Point;->y:I

    const/4 v9, 0x0

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    const/4 v9, 0x3

    sub-int/2addr v2, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    sub-int/2addr v2, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    sub-int/2addr v2, v5

    const/4 v9, 0x1

    int-to-float v2, v2

    int-to-float v5, v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-static {v1, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/4 v9, 0x4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v9, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    const/4 v9, 0x1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    const/4 v9, 0x6

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    const/4 v9, 0x3

    sub-int/2addr v1, v2

    int-to-float v1, v1

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x5

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->currPickedColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v9, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    const/4 v9, 0x3

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    sub-int/2addr v1, v2

    const/4 v9, 0x1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_21b

    :cond_184
    const/4 v9, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-static {v6, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    const/4 v9, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    add-int/2addr v2, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    add-int/2addr v2, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    add-int/2addr v2, v5

    int-to-float v2, v2

    int-to-float v5, v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-static {v1, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/4 v9, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->dpToPixels(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x7

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    const/4 v9, 0x0

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    const/4 v9, 0x7

    add-int/2addr v1, v2

    const/4 v9, 0x1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    const/4 v9, 0x6

    add-int/2addr v1, v2

    int-to-float v1, v1

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    const/4 v9, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    const/4 v9, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->currPickedColor:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    const/4 v9, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    const/4 v9, 0x7

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->handleRad:I

    const/4 v9, 0x7

    add-int/2addr v1, v2

    const/4 v9, 0x2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->margin:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->previewRad:I

    const/4 v9, 0x3

    add-int/2addr v1, v2

    int-to-float v1, v1

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->drawingPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_21b
    :goto_21b
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v3, 0x6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    const/4 v3, 0x4

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->clipPointToShapeArea(FF)Landroid/graphics/Point;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_34

    const/4 v1, 0x2

    if-eq p1, v1, :cond_1a

    const/4 v3, 0x3

    goto :goto_4d

    :cond_1a
    const/4 v3, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Point;->set(II)V

    iget p1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    const/4 v3, 0x3

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->getPixelColor(II)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->currPickedColor:I

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->invalidate()V

    goto :goto_4d

    :cond_34
    const/4 v3, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->pickedColorCoordinates:Landroid/graphics/Point;

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Point;->set(II)V

    iget p1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    const/4 v3, 0x7

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->getPixelColor(II)I

    move-result p1

    const/4 v3, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->currPickedColor:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->invalidate()V

    :goto_4d
    const/4 v3, 0x7

    const/4 p1, 0x1

    return p1
.end method
