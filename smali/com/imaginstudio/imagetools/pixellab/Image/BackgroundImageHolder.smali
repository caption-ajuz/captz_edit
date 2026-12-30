###### Class com.imaginstudio.imagetools.pixellab.Image.BackgroundImageHolder (com.imaginstudio.imagetools.pixellab.Image.BackgroundImageHolder)
.class public Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;
.super Landroid/view/View;


# instance fields
.field bounds:Landroid/graphics/Rect;

.field brightness:I

.field contrast:I

.field private currBitmap:Landroid/graphics/Bitmap;

.field hue:I

.field pntColor:Landroid/graphics/Paint;

.field pntGradient:Landroid/graphics/Paint;

.field pntImage:Landroid/graphics/Paint;

.field pntImageCircle:Landroid/graphics/Paint;

.field renderMode:Z

.field renderScaleF:F

.field saturation:I

.field private usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderScaleF:F

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    new-instance v0, Landroid/graphics/Rect;

    const/16 v1, 0x64

    invoke-direct {v0, p1, p1, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 p1, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setLayerType(ILandroid/graphics/Paint;)V

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setDither(Z)V

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImage:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImageCircle:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImageCircle:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    return-void
.end method

.method private calculateContrastColor(I)Z
    .registers 7

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/4 v4, 0x0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    invoke-static {v1, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    :cond_e
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    const/4 v4, 0x4

    int-to-float v0, v0

    const v3, 0x3e991687    # 0.299f

    const/4 v4, 0x5

    mul-float v0, v0, v3

    const/4 v4, 0x2

    int-to-float v2, v2

    const v3, 0x3f1645a2    # 0.587f

    mul-float v2, v2, v3

    const/4 v4, 0x7

    add-float/2addr v0, v2

    const/4 v4, 0x1

    int-to-float p1, p1

    const v2, 0x3de978d5    # 0.114f

    mul-float p1, p1, v2

    add-float/2addr v0, p1

    const/high16 p1, 0x433a0000    # 186.0f

    const/4 v4, 0x6

    cmpl-float p1, v0, p1

    const/4 v4, 0x4

    if-lez p1, :cond_3e

    const/4 v4, 0x4

    const/4 v1, 0x1

    :cond_3e
    const/4 v4, 0x4

    return v1
.end method

.method private unloadImage()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;
    .registers 10

    new-instance v0, Landroid/graphics/Rect;

    const/4 v5, 0x7

    iget v1, p1, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42c80000    # 100.0f

    const/4 v5, 0x6

    div-float/2addr v1, v2

    int-to-float p2, p2

    mul-float v1, v1, p2

    float-to-int v1, v1

    iget v3, p1, Landroid/graphics/RectF;->top:F

    div-float/2addr v3, v2

    int-to-float p3, p3

    mul-float v3, v3, p3

    const/4 v5, 0x2

    float-to-int v3, v3

    iget v4, p1, Landroid/graphics/RectF;->right:F

    div-float/2addr v4, v2

    mul-float v4, v4, p2

    const/4 v5, 0x5

    float-to-int p2, v4

    const/4 v5, 0x6

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p1, v2

    mul-float p1, p1, p3

    float-to-int p1, p1

    invoke-direct {v0, v1, v3, p2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v5, 0x7

    return-object v0
.end method

.method public applyEffects()V
    .registers 6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    const/4 v4, 0x2

    if-nez v0, :cond_16

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    const/4 v4, 0x6

    if-nez v0, :cond_16

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    if-nez v0, :cond_16

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    if-eqz v0, :cond_13

    goto :goto_16

    :cond_13
    const/4 v0, 0x0

    const/4 v4, 0x1

    goto :goto_24

    :cond_16
    :goto_16
    const/4 v4, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    const/4 v4, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/effects/ColorFilterGenerator;->adjustColor(IIII)Landroid/graphics/ColorFilter;

    move-result-object v0

    :goto_24
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->invalidate()V

    return-void
.end method

.method public contrastColorIsDark()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v2, 0x2

    const/4 v1, 0x2

    if-ne v0, v1, :cond_21

    const/high16 v0, -0x1000000

    :try_start_c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getColorAtTopLeft()I

    move-result v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_16} :catch_17

    goto :goto_1b

    :catch_17
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1b
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->calculateContrastColor(I)Z

    move-result v0

    const/4 v2, 0x6

    return v0

    :cond_21
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v2, 0x6

    const/4 v1, 0x4

    if-ne v0, v1, :cond_45

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_32

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->loadBitmap()V

    :cond_32
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eqz v0, :cond_44

    :try_start_38
    const/4 v2, 0x5

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v0

    const/4 v2, 0x0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->calculateContrastColor(I)Z

    move-result v0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_42} :catch_44

    const/4 v2, 0x6

    return v0

    :catch_44
    :cond_44
    return v1

    :cond_45
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v2, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v0

    const/4 v2, 0x1

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->calculateContrastColor(I)Z

    move-result v0

    const/4 v2, 0x1

    return v0
.end method

.method flipPortion(Landroid/graphics/RectF;ZZ)Landroid/graphics/RectF;
    .registers 9

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42c80000    # 100.0f

    if-eqz p2, :cond_b

    iget v2, p1, Landroid/graphics/RectF;->right:F

    sub-float v2, v1, v2

    goto :goto_d

    :cond_b
    iget v2, p1, Landroid/graphics/RectF;->left:F

    :goto_d
    if-eqz p3, :cond_16

    const/4 v4, 0x4

    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    const/4 v4, 0x6

    sub-float v3, v1, v3

    goto :goto_18

    :cond_16
    iget v3, p1, Landroid/graphics/RectF;->top:F

    :goto_18
    if-eqz p2, :cond_20

    iget p2, p1, Landroid/graphics/RectF;->left:F

    sub-float p2, v1, p2

    const/4 v4, 0x3

    goto :goto_22

    :cond_20
    iget p2, p1, Landroid/graphics/RectF;->right:F

    :goto_22
    if-eqz p3, :cond_29

    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, p1

    const/4 v4, 0x7

    goto :goto_2b

    :cond_29
    iget v1, p1, Landroid/graphics/RectF;->bottom:F

    :goto_2b
    invoke-direct {v0, v2, v3, p2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public getBrightness()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    return v0
.end method

.method public getContrast()I
    .registers 3

    const/4 v1, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    return v0
.end method

.method public getContrastColor()I
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrastColorIsDark()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0xbbbbbc

    goto :goto_c

    :cond_a
    const/4 v0, -0x4

    const/4 v0, -0x1

    :goto_c
    return v0
.end method

.method public getCurrentBitmap()Landroid/graphics/Bitmap;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-ne v0, v1, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v2, 0x6

    if-lez v0, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lez v0, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v2, 0x5

    goto :goto_22

    :cond_21
    const/4 v0, 0x0

    :goto_22
    const/4 v2, 0x0

    return-object v0
.end method

.method public getHue()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    const/4 v1, 0x2

    return v0
.end method

.method getOvalPath(Landroid/graphics/RectF;)Landroid/graphics/Path;
    .registers 10

    new-instance v0, Landroid/graphics/Path;

    const/4 v7, 0x1

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    const/4 v7, 0x0

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p1, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x0

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    const/4 v7, 0x7

    double-to-int v2, v2

    int-to-float v2, v2

    iget v3, p1, Landroid/graphics/RectF;->top:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    int-to-float v3, v3

    iget v4, p1, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x4

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    int-to-float v4, v4

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    const/4 v7, 0x2

    float-to-double v5, p1

    const/4 v7, 0x2

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    const/4 v7, 0x4

    double-to-int p1, v5

    int-to-float p1, p1

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object p1, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    return-object v0
.end method

.method getRenderScaleF()F
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    if-eqz v0, :cond_8

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderScaleF:F

    const/4 v1, 0x2

    goto :goto_a

    :cond_8
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_a
    return v0
.end method

.method public getSaturation()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    return v0
.end method

.method public getUsedImage()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    return-object v0
.end method

.method public hasTransparency()Z
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v4, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/16 v3, 0xff

    const/4 v4, 0x4

    if-eq v0, v3, :cond_1b

    const/4 v1, 0x1

    :cond_1b
    const/4 v4, 0x2

    return v1

    :cond_1d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v4, 0x5

    const/4 v3, 0x2

    if-ne v0, v3, :cond_34

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v4, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->hasAlpha()Z

    move-result v0

    const/4 v4, 0x3

    return v0

    :cond_34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_52

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v0

    const/4 v4, 0x4

    if-eqz v0, :cond_52

    :cond_50
    const/4 v4, 0x1

    const/4 v1, 0x1

    :cond_52
    const/4 v4, 0x0

    return v1
.end method

.method public loadBitmap()V
    .registers 11

    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_11e

    const/4 v9, 0x4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getRenderScaleF()F

    move-result v2

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v9, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v9, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getRenderScaleF()F

    move-result v3

    mul-float v2, v2, v3

    const/4 v9, 0x7

    float-to-int v2, v2

    const/4 v9, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    const/4 v9, 0x3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v3

    const/4 v9, 0x0

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v5, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v9, 0x4

    const/high16 v7, 0x42c80000    # 100.0f

    const/4 v9, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x3

    if-ne v3, v4, :cond_a2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    const/4 v9, 0x4

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x3

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v3

    const/4 v9, 0x2

    aget v4, v3, v6

    int-to-float v4, v4

    if-eqz v0, :cond_69

    const/4 v9, 0x4

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v6

    const/4 v9, 0x2

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v7

    goto :goto_6c

    :cond_69
    const/4 v9, 0x3

    const/high16 v6, 0x3f800000    # 1.0f

    :goto_6c
    mul-float v4, v4, v6

    const/4 v9, 0x7

    float-to-int v4, v4

    aget v3, v3, v5

    const/4 v9, 0x1

    int-to-float v3, v3

    if-eqz v0, :cond_84

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v0

    const/4 v9, 0x7

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v9, 0x1

    div-float v8, v0, v7

    :cond_84
    mul-float v3, v3, v8

    float-to-int v0, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v9, 0x3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    const/4 v9, 0x4

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x2

    invoke-static {v4, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result v0

    const/4 v9, 0x5

    invoke-static {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v9, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v9, 0x4

    goto :goto_11e

    :cond_a2
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    const/4 v9, 0x4

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v3

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v9, 0x5

    if-ne v3, v4, :cond_11e

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v9, 0x0

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    const/4 v9, 0x2

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v3

    const/4 v9, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object v3

    const/4 v9, 0x5

    aget v4, v3, v6

    int-to-float v4, v4

    if-eqz v0, :cond_d9

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v7

    goto :goto_dc

    :cond_d9
    const/4 v9, 0x2

    const/high16 v6, 0x3f800000    # 1.0f

    :goto_dc
    const/4 v9, 0x5

    mul-float v4, v4, v6

    const/4 v9, 0x4

    float-to-int v4, v4

    aget v3, v3, v5

    const/4 v9, 0x2

    int-to-float v3, v3

    if-eqz v0, :cond_f5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v0

    const/4 v9, 0x0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v9, 0x7

    div-float v8, v0, v7

    :cond_f5
    mul-float v3, v3, v8

    float-to-int v0, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v9, 0x6

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v5

    const/4 v9, 0x4

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v5

    const/4 v9, 0x3

    invoke-static {v4, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result v0

    const/4 v9, 0x4

    invoke-static {v3, v5, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->loadBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v9, 0x7

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;
    :try_end_115
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_115} :catch_116

    goto :goto_11e

    :catch_116
    move-exception v0

    const/4 v9, 0x1

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_11e
    :goto_11e
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "#f44336"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    const/4 v5, 0x6

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void

    :cond_14
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    const/4 v1, 0x0

    const/4 v5, 0x2

    if-eqz v0, :cond_24

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    :cond_24
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v2, 0x1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_46

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v2

    const/4 v5, 0x6

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    const/4 v5, 0x5

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto/16 :goto_149

    :cond_46
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v5, 0x5

    const/4 v2, 0x2

    if-ne v0, v2, :cond_71

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v2

    const/4 v5, 0x2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    const/4 v5, 0x5

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 v5, 0x7

    goto/16 :goto_149

    :cond_71
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v2, 0x7

    const/4 v2, 0x4

    if-ne v0, v2, :cond_149

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_83

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->loadBitmap()V

    :cond_83
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_149

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v0

    const/4 v5, 0x3

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v5, 0x5

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_9c

    const/high16 v0, -0x40800000    # -1.0f

    goto :goto_9e

    :cond_9c
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_9e
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v4

    if-eqz v4, :cond_a7

    goto :goto_a9

    :cond_a7
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_a9
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    const/4 v5, 0x2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v0

    const/4 v5, 0x2

    int-to-float v0, v0

    const/4 v5, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x5

    invoke-virtual {v2}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    const/4 v5, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x5

    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v3

    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v3

    const/4 v5, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->flipPortion(Landroid/graphics/RectF;ZZ)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v5, 0x4

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;

    move-result-object v2

    const/4 v5, 0x5

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x1

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {p0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->rotateRect(Landroid/graphics/Rect;I)Landroid/graphics/RectF;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImage:Landroid/graphics/Paint;

    const/4 v5, 0x2

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImageCircle:Landroid/graphics/Paint;

    const/4 v5, 0x6

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v0

    const/4 v5, 0x4

    if-eqz v0, :cond_145

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 v5, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->rotateRect(Landroid/graphics/Rect;I)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v5, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getOvalPath(Landroid/graphics/RectF;)Landroid/graphics/Path;

    move-result-object v0

    const/4 v5, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImageCircle:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_145
    const/4 v5, 0x5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_149
    :goto_149
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    if-eqz p1, :cond_150

    const/4 v5, 0x4

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    :cond_150
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    const/4 v0, 0x6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 v0, 0x1

    const/4 p4, 0x0

    const/4 v0, 0x6

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method rotateRect(Landroid/graphics/Rect;I)Landroid/graphics/RectF;
    .registers 7

    new-instance v0, Landroid/graphics/RectF;

    const/4 v3, 0x7

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    const/4 v3, 0x3

    new-instance v1, Landroid/graphics/Matrix;

    const/4 v3, 0x1

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    const/4 v3, 0x2

    int-to-float p2, p2

    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    const/4 v3, 0x5

    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p1

    const/4 v3, 0x4

    invoke-virtual {v1, p2, v2, p1}, Landroid/graphics/Matrix;->setRotate(FFF)V

    const/4 v3, 0x0

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    const/4 v3, 0x0

    return-object v0
.end method

.method public setBrightness(I)V
    .registers 3

    const/4 v0, 0x5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setContrast(I)V
    .registers 3

    const/4 v0, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setEffectsNoUpdate(IIII)V
    .registers 6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setHue(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    const/4 v0, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 4

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    const/4 v0, 0x5

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderScaleF:F

    const/4 v0, 0x2

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    return-void
.end method

.method public setSaturation(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    return-void
.end method
