###### Class com.imaginstudio.imagetools.pixellab.controls.functions.uniformScale (com.imaginstudio.imagetools.pixellab.controls.functions.uniformScale)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static removeColorTolerance(I)I
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/16 v0, 0x4b

    if-le p0, v0, :cond_11

    const/4 v1, 0x2

    const v0, 0x3fcccccd    # 1.6f

    int-to-float p0, p0

    mul-float p0, p0, v0

    const/high16 v0, 0x42b40000    # 90.0f

    sub-float/2addr p0, v0

    goto :goto_18

    :cond_11
    const v0, 0x3ecccccd    # 0.4f

    int-to-float p0, p0

    const/4 v1, 0x2

    mul-float p0, p0, v0

    :goto_18
    const/4 v1, 0x7

    float-to-int p0, p0

    const/4 v1, 0x6

    return p0
.end method

.method public static removeColorToleranceInverse(I)I
    .registers 6

    const/16 v0, 0x1e

    const/4 v4, 0x0

    if-le p0, v0, :cond_19

    const/high16 v0, 0x3f200000    # 0.625f

    int-to-float p0, p0

    mul-float p0, p0, v0

    const/4 v4, 0x1

    float-to-double v0, p0

    const/4 v4, 0x1

    const-wide v2, 0x404c200000000000L    # 56.25

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v4, 0x0

    add-double/2addr v0, v2

    const/4 v4, 0x4

    goto :goto_21

    :cond_19
    const/4 v4, 0x4

    const/high16 v0, 0x40200000    # 2.5f

    int-to-float p0, p0

    const/4 v4, 0x7

    mul-float p0, p0, v0

    float-to-double v0, p0

    :goto_21
    const/4 v4, 0x6

    double-to-int p0, v0

    return p0
.end method

.method public static scaleBezier(I)I
    .registers 3

    const/16 v0, 0x2d

    const/4 v1, 0x4

    if-gt p0, v0, :cond_b

    mul-int/lit8 p0, p0, 0x2

    const/4 v1, 0x2

    add-int/lit8 p0, p0, 0xa

    goto :goto_11

    :cond_b
    const/4 v1, 0x4

    mul-int/lit8 p0, p0, 0x6

    const/4 v1, 0x4

    add-int/lit16 p0, p0, -0xaa

    :goto_11
    return p0
.end method

.method public static scaleBezierInverse(I)I
    .registers 3

    const/4 v1, 0x3

    const/16 v0, 0x64

    if-gt p0, v0, :cond_a

    add-int/lit8 p0, p0, -0xa

    div-int/lit8 p0, p0, 0x2

    goto :goto_e

    :cond_a
    add-int/lit16 p0, p0, 0xaa

    div-int/lit8 p0, p0, 0x6

    :goto_e
    const/4 v1, 0x6

    return p0
.end method

.method public static scaleObjects(I)I
    .registers 3

    const/4 v1, 0x4

    const/16 v0, 0x14

    const/4 v1, 0x7

    if-ge p0, v0, :cond_9

    mul-int/lit8 p0, p0, 0x5

    goto :goto_e

    :cond_9
    const/4 v1, 0x3

    mul-int/lit8 p0, p0, 0x6

    const/4 v1, 0x4

    sub-int/2addr p0, v0

    :goto_e
    return p0
.end method

.method public static textSize(I)I
    .registers 3

    const/16 v0, 0x64

    if-ge p0, v0, :cond_f

    const v0, 0x3fcccccd    # 1.6f

    int-to-float p0, p0

    const/4 v1, 0x6

    mul-float p0, p0, v0

    const/high16 v0, 0x41a00000    # 20.0f

    add-float/2addr p0, v0

    goto :goto_19

    :cond_f
    const/high16 v0, 0x40200000    # 2.5f

    int-to-float p0, p0

    const/4 v1, 0x5

    mul-float p0, p0, v0

    const/high16 v0, 0x428c0000    # 70.0f

    const/4 v1, 0x5

    sub-float/2addr p0, v0

    :goto_19
    float-to-int p0, p0

    return p0
.end method

.method public static textSizeInverse(I)I
    .registers 3

    const/16 v0, 0xb4

    const/4 v1, 0x0

    if-ge p0, v0, :cond_f

    const/high16 v0, 0x3f200000    # 0.625f

    int-to-float p0, p0

    mul-float p0, p0, v0

    const/high16 v0, 0x41480000    # 12.5f

    const/4 v1, 0x7

    sub-float/2addr p0, v0

    goto :goto_19

    :cond_f
    const v0, 0x3ecccccd    # 0.4f

    const/4 v1, 0x0

    int-to-float p0, p0

    mul-float p0, p0, v0

    const/high16 v0, 0x41e00000    # 28.0f

    add-float/2addr p0, v0

    :goto_19
    float-to-int p0, p0

    return p0
.end method

.method public static textureSize(I)I
    .registers 3

    const/4 v1, 0x0

    const/16 v0, 0xa

    const/4 v1, 0x7

    if-ge p0, v0, :cond_a

    mul-int/lit8 p0, p0, 0xa

    const/4 v1, 0x1

    goto :goto_e

    :cond_a
    mul-int/lit8 p0, p0, 0x64

    add-int/lit16 p0, p0, -0x384

    :goto_e
    return p0
.end method

.method public static textureSizeInverse(I)I
    .registers 3

    const/4 v1, 0x5

    const/16 v0, 0x64

    if-ge p0, v0, :cond_e

    const/4 v1, 0x7

    const v0, 0x3dcccccd    # 0.1f

    int-to-float p0, p0

    mul-float p0, p0, v0

    const/4 v1, 0x5

    goto :goto_17

    :cond_e
    const v0, 0x3c23d70a    # 0.01f

    int-to-float p0, p0

    mul-float p0, p0, v0

    const/high16 v0, 0x41100000    # 9.0f

    add-float/2addr p0, v0

    :goto_17
    float-to-int p0, p0

    const/4 v1, 0x7

    return p0
.end method

.method public static textureSizeShape(I)I
    .registers 3

    const/4 v1, 0x4

    const/16 v0, 0xa

    const/4 v1, 0x4

    if-ge p0, v0, :cond_a

    const/4 v1, 0x3

    mul-int/lit8 p0, p0, 0xa

    goto :goto_f

    :cond_a
    const/4 v1, 0x3

    mul-int/lit8 p0, p0, 0xf

    add-int/lit8 p0, p0, -0x32

    :goto_f
    const/4 v1, 0x0

    return p0
.end method

.method public static textureSizeShapeInverse(I)I
    .registers 3

    const/16 v0, 0x64

    if-ge p0, v0, :cond_d

    const v0, 0x3dcccccd    # 0.1f

    const/4 v1, 0x0

    int-to-float p0, p0

    const/4 v1, 0x0

    mul-float p0, p0, v0

    goto :goto_14

    :cond_d
    const/4 v1, 0x2

    add-int/lit8 p0, p0, 0x32

    int-to-float p0, p0

    const/high16 v0, 0x41700000    # 15.0f

    div-float/2addr p0, v0

    :goto_14
    const/4 v1, 0x0

    float-to-int p0, p0

    return p0
.end method
