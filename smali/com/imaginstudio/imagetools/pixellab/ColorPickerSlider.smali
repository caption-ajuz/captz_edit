###### Class com.imaginstudio.imagetools.pixellab.ColorPickerSlider (com.imaginstudio.imagetools.pixellab.ColorPickerSlider)
.class public Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;
    }
.end annotation


# static fields
.field static final COMPONENT_ALPHA:I = 0x3

.field static final COMPONENT_SATURATION:I = 0x1

.field static final COMPONENT_VALUE:I = 0x2


# instance fields
.field HandlePos:F

.field private _xDelta:F

.field backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field private colorAlpha:I

.field private colorHue:F

.field colorListener:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;

.field private colorSaturation:F

.field private colorValue:F

.field controlledComponent:I

.field handleRad:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorListener:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;

    const/high16 p1, 0x42480000    # 50.0f

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->HandlePos:F

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->controlledComponent:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070090

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method clipVal(FFF)F
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x0

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    return p1
.end method

.method convertToAbsolutePosition(F)F
    .registers 6

    const/4 v3, 0x7

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/4 v3, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    const/4 v3, 0x6

    mul-float p1, p1, v0

    return p1
.end method

.method convertToRelativePosition(F)F
    .registers 6

    const/4 v3, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getWidth()I

    move-result v0

    const/4 v3, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    sub-float/2addr v0, v1

    div-float/2addr p1, v0

    const/4 v3, 0x1

    const/high16 v0, 0x42c80000    # 100.0f

    const/4 v3, 0x3

    mul-float p1, p1, v0

    const/4 v3, 0x3

    const/4 v1, 0x0

    const/4 v3, 0x2

    invoke-virtual {p0, p1, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->clipVal(FFF)F

    move-result p1

    return p1
.end method

.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    const/4 v2, 0x3

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x6

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method getDisplayGradient(F)Landroid/graphics/LinearGradient;
    .registers 18

    move-object/from16 v0, p0

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->controlledComponent:I

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x6

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x3

    const/4 v7, 0x0

    if-eq v1, v6, :cond_63

    if-eq v1, v5, :cond_42

    if-eq v1, v4, :cond_1b

    const/4 v13, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v14, 0x0

    goto :goto_85

    :cond_1b
    new-array v1, v4, [F

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorHue:F

    aput v2, v1, v7

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorSaturation:F

    aput v2, v1, v6

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorValue:F

    aput v2, v1, v5

    invoke-static {v7, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v1

    const/16 v2, 0xff

    new-array v3, v4, [F

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorHue:F

    aput v4, v3, v7

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorSaturation:F

    aput v4, v3, v6

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorValue:F

    aput v4, v3, v5

    invoke-static {v2, v3}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v7

    goto :goto_83

    :cond_42
    new-array v1, v4, [F

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorHue:F

    aput v8, v1, v7

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorSaturation:F

    aput v8, v1, v6

    aput v3, v1, v5

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    new-array v3, v4, [F

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorHue:F

    aput v4, v3, v7

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorSaturation:F

    aput v4, v3, v6

    aput v2, v3, v5

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v7

    goto :goto_83

    :cond_63
    new-array v1, v4, [F

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorHue:F

    aput v8, v1, v7

    aput v3, v1, v6

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorValue:F

    aput v3, v1, v5

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    new-array v3, v4, [F

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorHue:F

    aput v4, v3, v7

    aput v2, v3, v6

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorValue:F

    aput v2, v3, v5

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v7

    :goto_83
    move v13, v1

    move v14, v7

    :goto_85
    new-instance v1, Landroid/graphics/LinearGradient;

    const/4 v9, 0x4

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v10, 0x0

    const/4 v12, 0x7

    const/4 v12, 0x0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v8, v1

    move-object v8, v1

    move/from16 v11, p1

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    return-object v1
.end method

.method public initialize(II)V
    .registers 4

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->controlledComponent:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColor(I)V

    const/4 v0, 0x1

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getWidth()I

    move-result v1

    const/4 v8, 0x3

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/4 v8, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v8, 0x7

    const/4 v3, 0x0

    const/4 v8, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    const/4 v8, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v4

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getDisplayGradient(F)Landroid/graphics/LinearGradient;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    int-to-float v4, v4

    invoke-virtual {p1, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v3, Landroid/graphics/Paint;

    const/4 v8, 0x7

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v8, 0x7

    const v4, -0x777778

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->dpToPixels(I)I

    move-result v4

    const/4 v8, 0x2

    int-to-float v4, v4

    const/4 v8, 0x7

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->dpToPixels(I)I

    move-result v5

    const/4 v8, 0x2

    int-to-float v5, v5

    const/4 v8, 0x4

    invoke-virtual {v0, v4, v5}, Landroid/graphics/RectF;->inset(FF)V

    const v4, -0x333334

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v8, 0x0

    invoke-virtual {p1, v0, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->dpToPixels(I)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->dpToPixels(I)I

    move-result v4

    int-to-float v4, v4

    const/4 v8, 0x4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/RectF;->inset(FF)V

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->controlledComponent:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_8c

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    iget v4, v0, Landroid/graphics/RectF;->left:F

    const/4 v8, 0x6

    float-to-int v4, v4

    const/4 v8, 0x7

    iget v5, v0, Landroid/graphics/RectF;->top:F

    float-to-int v5, v5

    iget v6, v0, Landroid/graphics/RectF;->right:F

    float-to-int v6, v6

    const/4 v8, 0x1

    iget v7, v0, Landroid/graphics/RectF;->bottom:F

    float-to-int v7, v7

    invoke-virtual {v3, v4, v5, v6, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    const/4 v8, 0x6

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_8c
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->HandlePos:F

    const/4 v8, 0x1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->convertToAbsolutePosition(F)F

    move-result v1

    new-instance v3, Landroid/graphics/Paint;

    const/4 v8, 0x2

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    const v4, -0xbbbbbc

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    const/4 v8, 0x4

    int-to-float v5, v5

    const/4 v8, 0x6

    invoke-virtual {p1, v1, v4, v5, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v4, -0x1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->dpToPixels(I)I

    move-result v2

    sub-int/2addr v4, v2

    int-to-float v2, v4

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    div-int/lit8 p1, p1, 0x3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    const/4 v4, 0x6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    and-int/lit16 v1, v1, 0xff

    const/high16 v2, 0x42c80000    # 100.0f

    if-eqz v1, :cond_4a

    const/4 p1, 0x2

    const/4 v4, 0x0

    if-eq v1, p1, :cond_14

    goto :goto_76

    :cond_14
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->_xDelta:F

    sub-float/2addr v0, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->getWidth()I

    move-result p1

    const/4 v4, 0x0

    int-to-float p1, p1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    int-to-float v1, v1

    const/high16 v3, 0x40000000    # 2.0f

    const/4 v4, 0x4

    mul-float v1, v1, v3

    sub-float/2addr p1, v1

    const/4 v4, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v0, 0x1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v4, 0x4

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->convertToRelativePosition(F)F

    move-result p1

    const/4 v4, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->HandlePos:F

    const/4 v4, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorListener:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;

    if-eqz p1, :cond_46

    const/4 v4, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->HandlePos:F

    const/4 v4, 0x3

    div-float/2addr v0, v2

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;->onColorChanged(F)V

    :cond_46
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->invalidate()V

    goto :goto_76

    :cond_4a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    const/4 v4, 0x2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    const/4 v4, 0x5

    int-to-float v3, v3

    sub-float/2addr v1, v3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->convertToRelativePosition(F)F

    move-result v1

    const/4 v4, 0x7

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->HandlePos:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorListener:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;

    if-eqz v1, :cond_67

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->HandlePos:F

    const/4 v4, 0x7

    div-float/2addr v3, v2

    const/4 v4, 0x0

    invoke-interface {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;->onColorChanged(F)V

    :cond_67
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->invalidate()V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->handleRad:I

    const/4 v4, 0x0

    int-to-float v1, v1

    sub-float/2addr p1, v1

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->_xDelta:F

    :goto_76
    const/4 p1, 0x1

    const/4 v4, 0x6

    return p1
.end method

.method public setColor(I)V
    .registers 4

    const/4 v0, 0x3

    new-array v0, v0, [F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    const/4 v1, 0x6

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColor(I[F)V

    return-void
.end method

.method public setColor(I[F)V
    .registers 6

    const/4 v2, 0x6

    const/4 v0, 0x0

    aget v0, p2, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorHue:F

    const/4 v0, 0x1

    aget v1, p2, v0

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorSaturation:F

    const/4 v2, 0x0

    const/4 v1, 0x2

    aget p2, p2, v1

    const/4 v2, 0x4

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorValue:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorAlpha:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->controlledComponent:I

    const/high16 p2, 0x42c80000    # 100.0f

    const/4 v2, 0x2

    if-ne p1, v0, :cond_24

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorSaturation:F

    const/4 v2, 0x3

    mul-float p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setValue(F)V

    goto :goto_41

    :cond_24
    const/4 v2, 0x6

    if-ne p1, v1, :cond_30

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorValue:F

    mul-float p1, p1, p2

    const/4 v2, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setValue(F)V

    goto :goto_41

    :cond_30
    const/4 v2, 0x7

    const/4 v0, 0x3

    const/4 v2, 0x5

    if-ne p1, v0, :cond_41

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorAlpha:I

    int-to-float p1, p1

    const/4 v2, 0x5

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p1, v0

    mul-float p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setValue(F)V

    :cond_41
    :goto_41
    const/4 v2, 0x6

    return-void
.end method

.method public setColorListener(Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->colorListener:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;

    return-void
.end method

.method public setValue(F)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->HandlePos:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ColorPickerSlider.colorSliderEvent (com.imaginstudio.imagetools.pixellab.ColorPickerSlider$colorSliderEvent)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "colorSliderEvent"
.end annotation


# virtual methods
.method public abstract onColorChanged(F)V
.end method
