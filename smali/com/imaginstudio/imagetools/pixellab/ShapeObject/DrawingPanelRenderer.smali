###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer (com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static autoCropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .registers 8

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/4 v5, 0x7

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    const/4 v5, 0x7

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget v2, p1, Landroid/graphics/Rect;->left:I

    const/4 v5, 0x3

    neg-int v2, v2

    int-to-float v2, v2

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x2

    const/4 v5, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v1, p0, v2, p1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v0
.end method

.method public static getAutoCropBound(Landroid/graphics/Bitmap;)Landroid/graphics/Rect;
    .registers 6

    const/4 v4, 0x5

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapTopPadding(Landroid/graphics/Bitmap;)I

    move-result v0

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapLeftPadding(Landroid/graphics/Bitmap;)I

    move-result v1

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapBottomPadding(Landroid/graphics/Bitmap;)I

    move-result v2

    const/4 v4, 0x2

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapRightPadding(Landroid/graphics/Bitmap;)I

    move-result p0

    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v1, v0, p0, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3
.end method

.method private static getBitmapBottomPadding(Landroid/graphics/Bitmap;)I
    .registers 13

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    new-array v9, v8, [I

    add-int/lit8 v0, v0, -0x1

    move v10, v0

    :goto_d
    if-ltz v10, :cond_45

    const/4 v2, 0x0

    const/4 v4, 0x4

    const/4 v4, 0x0

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, v9

    move-object v1, v9

    const/4 v11, 0x2

    move v3, v8

    const/4 v11, 0x2

    move v5, v10

    move v6, v8

    move v6, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v11, 0x3

    array-length v0, v9

    const/4 v1, 0x3

    const/4 v1, 0x0

    :goto_23
    if-ge v1, v0, :cond_42

    aget v2, v9, v1

    const/4 v11, 0x6

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_3f

    add-int/lit8 v10, v10, 0x1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/4 v11, 0x7

    if-ge v10, v0, :cond_38

    goto :goto_3d

    :cond_38
    const/4 v11, 0x1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    :goto_3d
    const/4 v11, 0x2

    return v10

    :cond_3f
    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_42
    add-int/lit8 v10, v10, -0x1

    goto :goto_d

    :cond_45
    const/4 p0, -0x1

    return p0
.end method

.method public static getBitmapFromDrawing(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;I)Landroid/graphics/Bitmap;
    .registers 6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getWidth()I

    move-result v0

    const/4 v3, 0x5

    mul-int v0, v0, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getHeight()I

    move-result v1

    mul-int v1, v1, p1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p1, p1

    invoke-virtual {v1, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method

.method private static getBitmapLeftPadding(Landroid/graphics/Bitmap;)I
    .registers 15

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v13, 0x7

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v13, 0x4

    new-array v10, v9, [I

    const/4 v11, 0x3

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_f
    if-ge v12, v0, :cond_3d

    const/4 v13, 0x7

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v1, p0

    move-object v2, v10

    const/4 v13, 0x2

    move v5, v12

    move v8, v9

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    array-length v1, v10

    const/4 v2, 0x7

    const/4 v2, 0x0

    :goto_22
    if-ge v2, v1, :cond_3a

    aget v3, v10, v2

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    const/4 v13, 0x7

    if-eqz v3, :cond_36

    add-int/lit8 p0, v12, -0x1

    const/4 v13, 0x4

    if-lez p0, :cond_33

    goto :goto_35

    :cond_33
    const/4 v13, 0x1

    const/4 p0, 0x0

    :goto_35
    return p0

    :cond_36
    const/4 v13, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_22

    :cond_3a
    add-int/lit8 v12, v12, 0x1

    goto :goto_f

    :cond_3d
    const/4 p0, -0x5

    const/4 p0, -0x1

    const/4 v13, 0x5

    return p0
.end method

.method private static getBitmapRightPadding(Landroid/graphics/Bitmap;)I
    .registers 13

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    new-array v10, v9, [I

    add-int/lit8 v0, v0, -0x1

    :goto_c
    const/4 v11, 0x7

    if-ltz v0, :cond_43

    const/4 v3, 0x0

    const/4 v11, 0x7

    const/4 v4, 0x1

    const/4 v11, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v1, p0

    move-object v2, v10

    const/4 v11, 0x4

    move v5, v0

    move v8, v9

    const/4 v11, 0x5

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    array-length v1, v10

    const/4 v2, 0x7

    const/4 v2, 0x0

    :goto_21
    if-ge v2, v1, :cond_3f

    aget v3, v10, v2

    const/4 v11, 0x2

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    if-eqz v3, :cond_3c

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-ge v0, v1, :cond_36

    const/4 v11, 0x0

    goto :goto_3a

    :cond_36
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    :goto_3a
    const/4 v11, 0x2

    return v0

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_21

    :cond_3f
    const/4 v11, 0x2

    add-int/lit8 v0, v0, -0x1

    goto :goto_c

    :cond_43
    const/4 v11, 0x2

    const/4 p0, -0x1

    const/4 v11, 0x0

    return p0
.end method

.method private static getBitmapTopPadding(Landroid/graphics/Bitmap;)I
    .registers 15

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v13, 0x5

    new-array v10, v8, [I

    const/4 v13, 0x3

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_e
    if-ge v12, v9, :cond_3d

    const/4 v13, 0x2

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v13, 0x3

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, v10

    const/4 v13, 0x6

    move v3, v8

    move v5, v12

    move v5, v12

    move v6, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v13, 0x4

    array-length v0, v10

    const/4 v1, 0x0

    :goto_22
    if-ge v1, v0, :cond_38

    aget v2, v10, v1

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_34

    add-int/lit8 p0, v12, -0x1

    if-lez p0, :cond_31

    goto :goto_33

    :cond_31
    const/4 p0, 0x7

    const/4 p0, 0x0

    :goto_33
    return p0

    :cond_34
    add-int/lit8 v1, v1, 0x1

    const/4 v13, 0x5

    goto :goto_22

    :cond_38
    const/4 v13, 0x6

    add-int/lit8 v12, v12, 0x1

    const/4 v13, 0x4

    goto :goto_e

    :cond_3d
    const/4 p0, -0x1

    const/4 v13, 0x0

    return p0
.end method
