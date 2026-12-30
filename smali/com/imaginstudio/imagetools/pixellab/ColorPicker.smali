###### Class com.imaginstudio.imagetools.pixellab.ColorPicker (com.imaginstudio.imagetools.pixellab.ColorPicker)
.class public Lcom/imaginstudio/imagetools/pixellab/ColorPicker;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;
    }
.end annotation


# instance fields
.field private alphaVal:I

.field private colorHSV:[F

.field private colorPointerPaint:Landroid/graphics/Paint;

.field private colorPointerRad:I

.field private colorWheelBitmap:Landroid/graphics/Bitmap;

.field private colorWheelPaint:Landroid/graphics/Paint;

.field private colorWheelRadius:I

.field mColorChangedListener:Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;

.field private padding:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->padding:I

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerRad:I

    const/4 p1, 0x3

    new-array p1, p1, [F

    fill-array-data p1, :array_22

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/16 p1, 0xff

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->alphaVal:I

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->init()V

    return-void

    :array_22
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->padding:I

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerRad:I

    const/4 p1, 0x3

    new-array p1, p1, [F

    fill-array-data p1, :array_22

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/16 p1, 0xff

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->alphaVal:I

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->init()V

    return-void

    :array_22
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->padding:I

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerRad:I

    const/4 p1, 0x3

    new-array p1, p1, [F

    fill-array-data p1, :array_22

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/16 p1, 0xff

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->alphaVal:I

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->init()V

    return-void

    :array_22
    .array-data 4
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private createColorWheelBitmap(I)Landroid/graphics/Bitmap;
    .registers 13

    const-string v10, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x1

    if-ge p1, v0, :cond_c

    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v0, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1

    :cond_c
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p1, p1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v10, 0x4

    const/16 v1, 0xc

    const/16 v2, 0xd

    new-array v2, v2, [I

    const/4 v3, 0x5

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_80

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v5, 0x0

    :goto_23
    array-length v6, v2

    const/4 v10, 0x4

    if-ge v5, v6, :cond_3b

    mul-int/lit8 v6, v5, 0x1e

    const/4 v10, 0x5

    add-int/lit16 v6, v6, 0xb4

    rem-int/lit16 v6, v6, 0x168

    int-to-float v6, v6

    aput v6, v3, v4

    invoke-static {v3}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v6

    const/4 v10, 0x1

    aput v6, v2, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_23

    :cond_3b
    aget v3, v2, v4

    aput v3, v2, v1

    new-instance v1, Landroid/graphics/SweepGradient;

    const/4 v10, 0x7

    div-int/lit8 p1, p1, 0x2

    int-to-float p1, p1

    const/4 v3, 0x0

    invoke-direct {v1, p1, p1, v2, v3}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    const/4 v10, 0x7

    new-instance v2, Landroid/graphics/RadialGradient;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    const/4 v10, 0x7

    int-to-float v6, v3

    const/4 v7, -0x1

    const v8, 0xffffff

    const/4 v10, 0x6

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v2

    move-object v3, v2

    const/4 v10, 0x4

    move v4, p1

    move v5, p1

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    new-instance v3, Landroid/graphics/ComposeShader;

    const/4 v10, 0x0

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_OVER:Landroid/graphics/PorterDuff$Mode;

    const/4 v10, 0x2

    invoke-direct {v3, v1, v2, v4}, Landroid/graphics/ComposeShader;-><init>(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/PorterDuff$Mode;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    const/4 v10, 0x0

    int-to-float v2, v2

    const/4 v10, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelPaint:Landroid/graphics/Paint;

    const/4 v10, 0x1

    invoke-virtual {v1, p1, p1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v10, 0x5

    return-object v0

    nop

    :array_80
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private init()V
    .registers 6

    const/4 v4, 0x0

    new-instance v0, Landroid/graphics/Paint;

    const/4 v4, 0x0

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerPaint:Landroid/graphics/Paint;

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    const/4 v4, 0x5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerPaint:Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->dpToPixels(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerPaint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/16 v3, 0x80

    invoke-virtual {v0, v3, v2, v2, v2}, Landroid/graphics/Paint;->setARGB(IIII)V

    const/4 v4, 0x7

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    return-void
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x1

    int-to-float p1, p1

    const/4 v2, 0x3

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x2

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x6

    float-to-int p1, p1

    return p1
.end method

.method public getAlphaVal()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->alphaVal:I

    return v0
.end method

.method public getColor()I
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->alphaVal:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    invoke-static {v0, v1}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result v0

    return v0
.end method

.method public getColorHSV()[F
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v1, 0x6

    return-object v0
.end method

.method public getSaturation()F
    .registers 4

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v1, 0x3

    const/4 v1, 0x1

    aget v0, v0, v1

    return v0
.end method

.method public getValue()F
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v2, 0x4

    const/4 v1, 0x2

    aget v0, v0, v1

    const/4 v2, 0x2

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    const/4 v10, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelBitmap:Landroid/graphics/Bitmap;

    const/4 v10, 0x7

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v10, 0x0

    const/4 v1, 0x4

    if-ge v0, v1, :cond_d

    return-void

    :cond_d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getWidth()I

    move-result v0

    const/4 v10, 0x3

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    const/4 v10, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getHeight()I

    move-result v2

    const/4 v10, 0x2

    int-to-float v2, v2

    const/4 v10, 0x4

    div-float/2addr v2, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelBitmap:Landroid/graphics/Bitmap;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    const/4 v10, 0x0

    int-to-float v4, v3

    sub-float v4, v0, v4

    int-to-float v3, v3

    sub-float v3, v2, v3

    const/4 v10, 0x6

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v4, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    int-to-float v1, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerPaint:Landroid/graphics/Paint;

    const/4 v10, 0x4

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v3, 0x3

    const/4 v3, 0x0

    const/4 v10, 0x0

    aget v1, v1, v3

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v3

    const/4 v10, 0x1

    double-to-float v1, v3

    const/4 v10, 0x5

    float-to-double v3, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    neg-double v5, v5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v7, 0x2

    const/4 v7, 0x1

    aget v1, v1, v7

    const/4 v10, 0x0

    float-to-double v8, v1

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v8

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    int-to-double v8, v1

    const/4 v10, 0x3

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v8

    float-to-double v0, v0

    const/4 v10, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v0

    const/4 v10, 0x2

    double-to-float v0, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    neg-double v3, v3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    aget v1, v1, v7

    float-to-double v5, v1

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    const/4 v10, 0x3

    int-to-double v5, v1

    const/4 v10, 0x5

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v3, v1

    double-to-float v1, v3

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerRad:I

    int-to-float v2, v2

    const/4 v10, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorPointerPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/4 v0, 0x5

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p0, p1, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    const/4 v0, 0x5

    div-int/lit8 p1, p1, 0x2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->padding:I

    sub-int/2addr p1, p2

    const/4 v0, 0x5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    const/4 v0, 0x7

    mul-int/lit8 p1, p1, 0x2

    const/4 v0, 0x6

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->createColorWheelBitmap(I)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 13

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v10, 0x4

    const/4 v1, 0x2

    const/4 v10, 0x5

    if-eqz v0, :cond_11

    if-eq v0, v1, :cond_11

    const/4 v10, 0x4

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1

    :cond_11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getWidth()I

    move-result v2

    div-int/2addr v2, v1

    int-to-float v2, v2

    sub-float/2addr v0, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getHeight()I

    move-result v2

    div-int/2addr v2, v1

    const/4 v10, 0x2

    int-to-float v1, v2

    const/4 v10, 0x7

    sub-float/2addr p1, v1

    mul-float v1, v0, v0

    mul-float v2, p1, p1

    add-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    const/4 v10, 0x6

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    int-to-double v3, v3

    const/4 v10, 0x6

    const/4 v5, 0x1

    cmpg-double v6, v1, v3

    if-gtz v6, :cond_7b

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v4, 0x0

    float-to-double v6, p1

    const/4 v10, 0x3

    float-to-double v8, v0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v6

    const/4 v10, 0x3

    const-wide v8, 0x4066800000000000L    # 180.0

    add-double/2addr v6, v8

    double-to-float p1, v6

    const/4 v10, 0x5

    aput p1, v3, v4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v10, 0x5

    const/4 v0, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorWheelRadius:I

    int-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v6

    double-to-float v1, v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v10, 0x1

    aput v0, p1, v5

    const/4 v10, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->mColorChangedListener:Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;

    if-eqz p1, :cond_78

    const/4 v10, 0x6

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;->colorChange()V

    :cond_78
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->invalidate()V

    :cond_7b
    return v5
.end method

.method public setAlphaVal(I)V
    .registers 3

    const/4 v0, 0x5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->alphaVal:I

    const/4 v0, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->mColorChangedListener:Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;

    if-eqz p1, :cond_b

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;->colorChange()V

    :cond_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->invalidate()V

    return-void
.end method

.method public setBlue(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColor()I

    move-result v0

    const/4 v2, 0x7

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    invoke-static {v1, v0, p1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setColor(I)V

    return-void
.end method

.method public setColor(I)V
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->alphaVal:I

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setColor(II)V

    const/4 v1, 0x5

    return-void
.end method

.method public setColor(II)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    invoke-static {p1, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setAlphaVal(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->mColorChangedListener:Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;

    if-eqz p1, :cond_f

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;->colorChange()V

    :cond_f
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->invalidate()V

    const/4 v1, 0x2

    return-void
.end method

.method public setGreen(I)V
    .registers 5

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColor()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    invoke-static {v1, p1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setColor(I)V

    return-void
.end method

.method public setOnColorChangedListener(Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->mColorChangedListener:Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;

    return-void
.end method

.method public setRed(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColor()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    const/4 v2, 0x7

    invoke-static {p1, v1, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    const/4 v2, 0x6

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setColor(I)V

    return-void
.end method

.method public setSaturation(F)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v1, 0x1

    const/4 v2, 0x2

    aput p1, v0, v1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->mColorChangedListener:Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;

    if-eqz p1, :cond_d

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;->colorChange()V

    :cond_d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->invalidate()V

    return-void
.end method

.method public setValue(F)V
    .registers 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->colorHSV:[F

    const/4 v1, 0x2

    aput p1, v0, v1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->mColorChangedListener:Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;

    const/4 v2, 0x4

    if-eqz p1, :cond_f

    const/4 v2, 0x3

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;->colorChange()V

    :cond_f
    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->invalidate()V

    const/4 v2, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ColorPicker.ColorChangedListener (com.imaginstudio.imagetools.pixellab.ColorPicker$ColorChangedListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ColorPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ColorChangedListener"
.end annotation


# virtual methods
.method public abstract colorChange()V
.end method
