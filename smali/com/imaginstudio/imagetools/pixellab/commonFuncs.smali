###### Class com.imaginstudio.imagetools.pixellab.commonFuncs (com.imaginstudio.imagetools.pixellab.commonFuncs)
.class public Lcom/imaginstudio/imagetools/pixellab/commonFuncs;
.super Ljava/lang/Object;


# static fields
.field private static final AB:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

.field public static final FORMAT_JPG:I = 0x2

.field public static final FORMAT_PNG:I = 0x1

.field private static final abLength:I

.field private static pntBorder:Landroid/graphics/Paint;

.field private static rnd:Ljava/security/SecureRandom;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rnd:Ljava/security/SecureRandom;

    const/16 v0, 0x3e

    sput v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->abLength:I

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static NearestPowerOf2LessThan32(F)I
    .registers 8

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    float-to-double v0, p0

    const/4 v6, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const/4 v6, 0x5

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    div-double/2addr v0, v4

    const/4 v6, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    const/4 v6, 0x5

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4040000000000000L    # 32.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method public static absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;
    .registers 9

    new-instance v0, Landroid/graphics/Rect;

    const/4 v5, 0x0

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    int-to-float p1, p1

    mul-float v1, v1, p1

    float-to-int v1, v1

    iget v3, p0, Landroid/graphics/RectF;->top:F

    const/4 v5, 0x6

    div-float/2addr v3, v2

    int-to-float p2, p2

    mul-float v3, v3, p2

    const/4 v5, 0x5

    float-to-int v3, v3

    iget v4, p0, Landroid/graphics/RectF;->right:F

    const/4 v5, 0x7

    div-float/2addr v4, v2

    mul-float v4, v4, p1

    const/4 v5, 0x3

    float-to-int p1, v4

    const/4 v5, 0x0

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    const/4 v5, 0x4

    div-float/2addr p0, v2

    mul-float p0, p0, p2

    float-to-int p0, p0

    invoke-direct {v0, v1, v3, p1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static absolutePortionF(Landroid/graphics/RectF;II)Landroid/graphics/RectF;
    .registers 9

    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42c80000    # 100.0f

    const/4 v5, 0x7

    div-float/2addr v1, v2

    const/4 v5, 0x2

    int-to-float p1, p1

    const/4 v5, 0x1

    mul-float v1, v1, p1

    iget v3, p0, Landroid/graphics/RectF;->top:F

    div-float/2addr v3, v2

    int-to-float p2, p2

    mul-float v3, v3, p2

    iget v4, p0, Landroid/graphics/RectF;->right:F

    div-float/2addr v4, v2

    mul-float v4, v4, p1

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p0, v2

    mul-float p0, p0, p2

    const/4 v5, 0x4

    invoke-direct {v0, v1, v3, v4, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public static arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    if-eqz p0, :cond_41

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_41

    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x0

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/4 v5, 0x1

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x2

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    const/4 v5, 0x2

    const/4 v4, 0x3

    const/4 v5, 0x4

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    const/4 v5, 0x6

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0

    :cond_41
    const/4 v5, 0x2

    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0
.end method

.method public static arrayContains([II)Z
    .registers 7

    const/4 v4, 0x4

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v4, 0x3

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v0, :cond_10

    aget v3, p0, v2

    if-ne v3, p1, :cond_d

    const/4 p0, 0x1

    return p0

    :cond_d
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_10
    const/4 v4, 0x7

    return v1
.end method

.method public static boolToString(Z)Ljava/lang/String;
    .registers 2

    if-eqz p0, :cond_5

    const-string p0, "1"

    goto :goto_7

    :cond_5
    const-string p0, ""

    :goto_7
    const/4 v0, 0x2

    return-object p0
.end method

.method public static ceilConvert(F)I
    .registers 4

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    const/4 v2, 0x5

    double-to-int p0, v0

    const/4 v2, 0x5

    return p0
.end method

.method public static changeAlpha(II)I
    .registers 5

    const/4 v2, 0x3

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static varargs checkEquality([F)Z
    .registers 7

    array-length v0, p0

    const/4 v5, 0x2

    const/4 v1, 0x0

    if-nez v0, :cond_7

    const/4 v5, 0x3

    return v1

    :cond_7
    aget v0, p0, v1

    const/4 v2, 0x1

    const/4 v3, 0x1

    :goto_b
    array-length v4, p0

    if-ge v3, v4, :cond_19

    const/4 v5, 0x2

    aget v4, p0, v3

    cmpl-float v4, v4, v0

    if-eqz v4, :cond_16

    return v1

    :cond_16
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_19
    const/4 v5, 0x3

    return v2
.end method

.method public static checkIfSidesClipped(Landroid/graphics/Bitmap;)Z
    .registers 6

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->checkImage(Landroid/graphics/Bitmap;)Z

    move-result v0

    const/4 v4, 0x2

    const/4 v1, 0x0

    if-nez v0, :cond_a

    const/4 v4, 0x0

    return v1

    :cond_a
    const/4 v0, 0x0

    :goto_b
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ge v0, v2, :cond_33

    invoke-virtual {p0, v1, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    const/4 v3, 0x3

    const/4 v3, 0x1

    if-eqz v2, :cond_1e

    return v3

    :cond_1e
    const/4 v4, 0x1

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/4 v4, 0x7

    sub-int/2addr v2, v3

    invoke-virtual {p0, v2, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_30

    return v3

    :cond_30
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_33
    return v1
.end method

.method public static checkImage(Landroid/graphics/Bitmap;)Z
    .registers 4

    const/4 v0, 0x1

    const/4 v2, 0x4

    if-eqz p0, :cond_18

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v1

    const/4 v2, 0x7

    if-nez v1, :cond_18

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    if-le v1, v0, :cond_18

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    if-le p0, v0, :cond_18

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method

.method public static clipValue(FFF)F
    .registers 4

    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static clipValue(III)I
    .registers 4

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 v0, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static compareStrings(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 3

    const/4 v0, 0x2

    if-nez p0, :cond_b

    if-nez p1, :cond_8

    const/4 p0, 0x1

    const/4 v0, 0x5

    goto :goto_10

    :cond_8
    const/4 p0, 0x0

    const/4 v0, 0x1

    goto :goto_10

    :cond_b
    const/4 v0, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    :goto_10
    return p0
.end method

.method public static varargs computePathsBounds(Landroid/graphics/RectF;[Landroid/graphics/Path;)V
    .registers 8

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    const/4 v5, 0x5

    const/4 v3, 0x0

    :goto_9
    const/4 v5, 0x6

    if-ge v3, v1, :cond_17

    aget-object v4, p1, v3

    invoke-virtual {v4, v0, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    invoke-static {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->unionRects(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_17
    const/4 v5, 0x7

    return-void
.end method

.method public static copyBundle(Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 3

    const/4 v1, 0x7

    if-nez p0, :cond_6

    const/4 p0, 0x0

    const/4 v1, 0x6

    return-object p0

    :cond_6
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0, p0}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public static copyDirectory(Ljava/io/File;Ljava/io/File;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x6

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x1

    if-eqz v0, :cond_12

    const/4 v6, 0x4

    return-void

    :cond_12
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const-string v1, "Cannot create dir "

    const/4 v6, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_5f

    const/4 v6, 0x3

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_46

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_46

    :cond_2a
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x4

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x4

    throw p0

    :cond_46
    :goto_46
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    :goto_4b
    if-ge v2, v1, :cond_b3

    aget-object v3, v0, v2

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->copyDirectory(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4b

    :cond_5f
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_92

    const/4 v6, 0x0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_92

    const/4 v6, 0x5

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_75

    const/4 v6, 0x0

    goto :goto_92

    :cond_75
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v6, 0x7

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x7

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_92
    :goto_92
    const/4 v6, 0x7

    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v6, 0x3

    const/16 p1, 0x400

    new-array p1, p1, [B

    :goto_a2
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v6, 0x7

    if-lez v1, :cond_ad

    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_a2

    :cond_ad
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    :cond_b3
    const/4 v6, 0x6

    return-void
.end method

.method public static cropRotBitmap(Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZZ)Landroid/graphics/Bitmap;
    .registers 12

    iget v0, p1, Landroid/graphics/RectF;->left:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_28

    iget v0, p1, Landroid/graphics/RectF;->top:F

    cmpl-float v0, v0, v1

    const/4 v6, 0x7

    if-nez v0, :cond_28

    const/4 v6, 0x2

    iget v0, p1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v0, v0, v2

    if-nez v0, :cond_28

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v2

    const/4 v6, 0x3

    if-nez v0, :cond_28

    const/4 v6, 0x5

    if-nez p2, :cond_28

    if-nez p3, :cond_28

    const/4 v6, 0x3

    if-nez p4, :cond_28

    const/4 v6, 0x0

    return-object p0

    :cond_28
    div-int/lit8 v0, p2, 0x5a

    const/4 v6, 0x0

    rem-int/lit8 v0, v0, 0x2

    const/4 v2, 0x1

    const/4 v6, 0x6

    if-eqz v0, :cond_33

    const/4 v0, 0x1

    goto :goto_35

    :cond_33
    const/4 v0, 0x6

    const/4 v0, 0x0

    :goto_35
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v6, 0x3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x6

    invoke-static {p1, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;

    move-result-object p1

    const/4 v6, 0x6

    if-nez v0, :cond_4b

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    goto :goto_50

    :cond_4b
    const/4 v6, 0x5

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    :goto_50
    const/4 v6, 0x2

    if-eqz v0, :cond_58

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_5c

    :cond_58
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_5c
    const/4 v6, 0x7

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    invoke-static {v3, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v6, 0x0

    new-instance v3, Landroid/graphics/RectF;

    const/4 v6, 0x5

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    const/4 v6, 0x0

    int-to-float v4, v4

    const/4 v6, 0x1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v3, v1, v1, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v6, 0x4

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v6, 0x2

    new-instance v4, Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v6, 0x6

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x7

    if-eqz p3, :cond_94

    const/4 v6, 0x0

    const/high16 p3, -0x40800000    # -1.0f

    goto :goto_96

    :cond_94
    const/high16 p3, 0x3f800000    # 1.0f

    :goto_96
    if-eqz p4, :cond_9a

    const/4 v6, 0x0

    goto :goto_9c

    :cond_9a
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_9c
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v1, p3, v2, p4, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    int-to-float p3, p2

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    const/4 v6, 0x5

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v6, 0x6

    invoke-virtual {v1, p3, p4, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    const/4 v6, 0x3

    invoke-static {v3, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateRect(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object p2

    const/4 v6, 0x2

    invoke-virtual {v1, p0, p1, p2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v6, 0x3

    return-object v0
.end method

.method public static directionToString(Landroid/graphics/Path$Direction;)Ljava/lang/String;
    .registers 3

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    if-ne p0, v0, :cond_8

    const/4 v1, 0x2

    const-string p0, ""

    goto :goto_a

    :cond_8
    const-string p0, "1"

    :goto_a
    const/4 v1, 0x4

    return-object p0
.end method

.method public static dist(FFFF)F
    .registers 5

    sub-float/2addr p0, p2

    const/4 v0, 0x3

    mul-float p0, p0, p0

    const/4 v0, 0x6

    sub-float/2addr p1, p3

    const/4 v0, 0x5

    mul-float p1, p1, p1

    add-float/2addr p0, p1

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/4 v0, 0x2

    return p0
.end method

.method public static dist(Landroid/graphics/PointF;FF)F
    .registers 6

    const/4 v2, 0x4

    iget v0, p0, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x5

    sub-float/2addr v0, p1

    iget v1, p0, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x7

    sub-float/2addr v1, p1

    const/4 v2, 0x3

    mul-float v0, v0, v1

    iget p1, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    iget p0, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p2

    const/4 v2, 0x5

    mul-float p1, p1, p0

    add-float/2addr v0, p1

    const/4 v2, 0x5

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/4 v2, 0x1

    return p0
.end method

.method public static dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 6

    iget v0, p0, Landroid/graphics/PointF;->x:F

    iget v1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget v1, p0, Landroid/graphics/PointF;->x:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float v0, v0, v1

    iget v1, p0, Landroid/graphics/PointF;->y:F

    iget v2, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    iget p0, p0, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x0

    iget p1, p1, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x6

    sub-float/2addr p0, p1

    mul-float v1, v1, p0

    const/4 v3, 0x6

    add-float/2addr v0, v1

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    const/4 v3, 0x1

    return p0
.end method

.method public static dpToPx(I)F
    .registers 3

    int-to-float p0, p0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p0, p0, v0

    return p0
.end method

.method public static dpToPxInt(I)I
    .registers 2

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p0

    float-to-int p0, p0

    const/4 v0, 0x6

    return p0
.end method

.method public static drawBorder(Landroid/graphics/RectF;IFLandroid/graphics/Canvas;)V
    .registers 6

    const/4 v1, 0x0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {p3, p0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public static drawGrid(FFFFIZLandroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 22

    move/from16 v6, p4

    move-object/from16 v7, p7

    sub-float v0, p2, p0

    int-to-float v1, v6

    div-float v8, v0, v1

    sub-float v0, p3, p1

    div-float v9, v0, v1

    invoke-virtual/range {p7 .. p7}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v10

    const/4 v11, 0x1

    const/4 v11, 0x1

    const/4 v12, 0x6

    const/4 v12, 0x1

    :goto_15
    if-ge v12, v6, :cond_48

    if-eqz p5, :cond_28

    div-int/lit8 v0, v6, 0x2

    if-ne v12, v0, :cond_20

    const/4 v0, 0x4

    const/4 v0, 0x2

    goto :goto_22

    :cond_20
    const/4 v0, 0x6

    const/4 v0, 0x1

    :goto_22
    int-to-float v0, v0

    mul-float v0, v0, v10

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :cond_28
    int-to-float v13, v12

    mul-float v0, v13, v8

    add-float v3, p0, v0

    move-object/from16 v0, p6

    move v1, v3

    move v2, p1

    move/from16 v4, p3

    move-object/from16 v5, p7

    move-object/from16 v5, p7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v13, v13, v9

    add-float v4, p1, v13

    move v1, p0

    move v2, v4

    move/from16 v3, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v12, v12, 0x1

    goto :goto_15

    :cond_48
    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public static drawGrid(Landroid/graphics/RectF;IZLandroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 14

    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Landroid/graphics/RectF;->right:F

    const/4 v8, 0x2

    iget v3, p0, Landroid/graphics/RectF;->bottom:F

    const/4 v8, 0x6

    move v4, p1

    move v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v7, p4

    const/4 v8, 0x7

    invoke-static/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->drawGrid(FFFFIZLandroid/graphics/Canvas;Landroid/graphics/Paint;)V

    const/4 v8, 0x1

    return-void
.end method

.method public static drawRoundedRectCustom(Landroid/graphics/RectF;FZZLandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .registers 14

    if-nez p2, :cond_b

    const/4 v7, 0x4

    if-nez p3, :cond_b

    const/4 v7, 0x1

    invoke-virtual {p5, p0, p4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v7, 0x3

    goto :goto_3d

    :cond_b
    invoke-virtual {p5, p0, p1, p1, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v7, 0x3

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    const/4 v7, 0x3

    if-nez p2, :cond_28

    iget p2, p0, Landroid/graphics/RectF;->left:F

    sub-float v2, p2, v0

    iget v3, p0, Landroid/graphics/RectF;->top:F

    iget p2, p0, Landroid/graphics/RectF;->left:F

    add-float v4, p2, p1

    iget v5, p0, Landroid/graphics/RectF;->bottom:F

    move-object v1, p5

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_28
    if-nez p3, :cond_3d

    iget p2, p0, Landroid/graphics/RectF;->right:F

    sub-float v2, p2, p1

    iget v3, p0, Landroid/graphics/RectF;->top:F

    iget p1, p0, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x4

    add-float v4, p1, v0

    iget v5, p0, Landroid/graphics/RectF;->bottom:F

    move-object v1, p5

    move-object v1, p5

    move-object v6, p4

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_3d
    :goto_3d
    return-void
.end method

.method public static drawSquare(FFFLandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .registers 12

    sub-float v1, p0, p2

    sub-float v2, p1, p2

    const/4 v6, 0x1

    add-float v3, p0, p2

    const/4 v6, 0x5

    add-float v4, p1, p2

    move-object v0, p4

    move-object v5, p3

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static equalBundles(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    .registers 5

    const/4 v2, 0x2

    if-eqz p0, :cond_25

    const/4 v2, 0x4

    if-eqz p1, :cond_25

    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result v1

    const/4 v2, 0x4

    if-ne v0, v1, :cond_25

    const/4 v2, 0x0

    invoke-virtual {p0}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v2, 0x0

    if-eqz p0, :cond_25

    const/4 p0, 0x5

    const/4 p0, 0x1

    goto :goto_26

    :cond_25
    const/4 p0, 0x0

    :goto_26
    return p0
.end method

.method public static equalsRectF(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    .registers 5

    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x4

    cmpl-float v0, v0, v1

    const/4 v2, 0x6

    if-nez v0, :cond_28

    const/4 v2, 0x0

    iget v0, p0, Landroid/graphics/RectF;->top:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    cmpl-float v0, v0, v1

    const/4 v2, 0x4

    if-nez v0, :cond_28

    iget v0, p0, Landroid/graphics/RectF;->right:F

    iget v1, p1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_28

    const/4 v2, 0x0

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    cmpl-float p0, p0, p1

    if-nez p0, :cond_28

    const/4 v2, 0x3

    const/4 p0, 0x1

    goto :goto_29

    :cond_28
    const/4 p0, 0x0

    :goto_29
    return p0
.end method

.method public static findExtremaCubicCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)Ljava/util/ArrayList;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget v1, p0, Landroid/graphics/PointF;->x:F

    neg-float v1, v1

    iget v2, p1, Landroid/graphics/PointF;->x:F

    const/high16 v3, 0x40400000    # 3.0f

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/PointF;->x:F

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iget v2, p3, Landroid/graphics/PointF;->x:F

    add-float/2addr v1, v2

    mul-float v1, v1, v3

    iget v2, p0, Landroid/graphics/PointF;->x:F

    iget v4, p1, Landroid/graphics/PointF;->x:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v4, v4, v5

    sub-float/2addr v2, v4

    iget v4, p2, Landroid/graphics/PointF;->x:F

    add-float/2addr v2, v4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v2, v2, v4

    iget v6, p1, Landroid/graphics/PointF;->x:F

    iget v7, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v6, v7

    mul-float v6, v6, v3

    invoke-static {v1, v2, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->solveQuadratic(FFF)[F

    move-result-object v1

    array-length v2, v1

    const/4 v6, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v7, 0x0

    :goto_39
    const/4 v8, 0x0

    const/4 v8, 0x4

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x1

    const/4 v10, 0x0

    if-ge v7, v2, :cond_55

    aget v11, v1, v7

    invoke-static {v11, v10, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->inRange(FFFZ)Z

    move-result v9

    if-eqz v9, :cond_52

    invoke-static {p0, p1, p2, p3, v11}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;

    move-result-object v9

    aget-object v8, v9, v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_52
    add-int/lit8 v7, v7, 0x1

    goto :goto_39

    :cond_55
    iget v1, p0, Landroid/graphics/PointF;->y:F

    neg-float v1, v1

    iget v2, p1, Landroid/graphics/PointF;->y:F

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/PointF;->y:F

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    iget v2, p3, Landroid/graphics/PointF;->y:F

    add-float/2addr v1, v2

    mul-float v1, v1, v3

    iget v2, p0, Landroid/graphics/PointF;->y:F

    iget v7, p1, Landroid/graphics/PointF;->y:F

    mul-float v7, v7, v5

    sub-float/2addr v2, v7

    iget v5, p2, Landroid/graphics/PointF;->y:F

    add-float/2addr v2, v5

    mul-float v2, v2, v4

    iget v4, p1, Landroid/graphics/PointF;->y:F

    iget v5, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    mul-float v4, v4, v3

    invoke-static {v1, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->solveQuadratic(FFF)[F

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x6

    const/4 v3, 0x0

    :goto_81
    if-ge v3, v2, :cond_97

    aget v4, v1, v3

    invoke-static {v4, v10, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->inRange(FFFZ)Z

    move-result v5

    if-eqz v5, :cond_94

    invoke-static {p0, p1, p2, p3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;

    move-result-object v4

    aget-object v4, v4, v8

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_94
    add-int/lit8 v3, v3, 0x1

    goto :goto_81

    :cond_97
    return-object v0
.end method

.method public static fitTextInRect(Ljava/lang/String;Landroid/graphics/Paint;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .registers 8

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, p0, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    :goto_15
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-gt v1, v3, :cond_31

    const/4 v4, 0x2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/4 v4, 0x1

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    const/4 v4, 0x1

    if-le v1, v3, :cond_2f

    const/4 v4, 0x1

    goto :goto_31

    :cond_2f
    const/4 v4, 0x7

    return-object v0

    :cond_31
    :goto_31
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v1, v3

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, p0, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    goto :goto_15
.end method

.method public static flipPortion(Landroid/graphics/RectF;ZZ)V
    .registers 7

    const/high16 v0, 0x42c80000    # 100.0f

    if-eqz p1, :cond_9

    iget v1, p0, Landroid/graphics/RectF;->right:F

    sub-float v1, v0, v1

    goto :goto_b

    :cond_9
    iget v1, p0, Landroid/graphics/RectF;->left:F

    :goto_b
    if-eqz p2, :cond_13

    iget v2, p0, Landroid/graphics/RectF;->bottom:F

    const/4 v3, 0x4

    sub-float v2, v0, v2

    goto :goto_15

    :cond_13
    iget v2, p0, Landroid/graphics/RectF;->top:F

    :goto_15
    if-eqz p1, :cond_1e

    iget p1, p0, Landroid/graphics/RectF;->left:F

    const/4 v3, 0x3

    sub-float p1, v0, p1

    const/4 v3, 0x1

    goto :goto_20

    :cond_1e
    iget p1, p0, Landroid/graphics/RectF;->right:F

    :goto_20
    const/4 v3, 0x7

    if-eqz p2, :cond_27

    iget p2, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p2

    goto :goto_2a

    :cond_27
    const/4 v3, 0x0

    iget v0, p0, Landroid/graphics/RectF;->bottom:F

    :goto_2a
    invoke-virtual {p0, v1, v2, p1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v3, 0x2

    return-void
.end method

.method public static floorConvert(F)I
    .registers 4

    float-to-double v0, p0

    const/4 v2, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method public static fromHex(Ljava/lang/String;)I
    .registers 2

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x6

    return p0
.end method

.method public static generateName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x4

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p0, 0x6

    const/4 p0, 0x4

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getRandomString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAngleThreePoints(FFFFFF)F
    .registers 9

    const/4 v2, 0x0

    sub-float/2addr p1, p3

    float-to-double v0, p1

    sub-float/2addr p0, p2

    const/4 v2, 0x2

    float-to-double p0, p0

    const/4 v2, 0x6

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p0

    const/4 v2, 0x7

    sub-float/2addr p5, p3

    const/4 v2, 0x0

    float-to-double v0, p5

    const/4 v2, 0x2

    sub-float/2addr p4, p2

    float-to-double p2, p4

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p2

    sub-double/2addr p0, p2

    const/4 v2, 0x5

    invoke-static {p0, p1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    const/4 v1, 0x0

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v1, 0x4

    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getCacheFile(Ljava/lang/String;)Ljava/io/File;
    .registers 5

    const/4 v3, 0x1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    const/4 v3, 0x3

    new-instance v1, Ljava/io/File;

    const/4 v3, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/pixelLab/.cache"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    new-instance v0, Ljava/io/File;

    const-string v2, ".nomedia"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_2d
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_30
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_30} :catch_32

    const/4 v3, 0x5

    goto :goto_36

    :catch_32
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_36
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_3b
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_3b .. :try_end_3e} :catch_3e

    :catch_3e
    return-object v0
.end method

.method public static getContrastColor(I)I
    .registers 5

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-nez v0, :cond_c

    const/4 p0, 0x0

    const/4 v3, 0x7

    invoke-static {p0, p0, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    :cond_c
    const/4 v3, 0x4

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/4 v3, 0x3

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float v0, v0

    const/4 v3, 0x2

    const v2, 0x3e991687    # 0.299f

    mul-float v0, v0, v2

    const/4 v3, 0x7

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    const/4 v3, 0x4

    int-to-float p0, p0

    const v1, 0x3de978d5    # 0.114f

    mul-float p0, p0, v1

    const/4 v3, 0x4

    add-float/2addr v0, p0

    const/high16 p0, 0x433a0000    # 186.0f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_3d

    const/4 v3, 0x1

    const p0, -0xbbbbbc

    goto :goto_3e

    :cond_3d
    const/4 p0, -0x1

    :goto_3e
    const/4 v3, 0x4

    return p0
.end method

.method public static getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const/4 v3, 0x3

    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    const/4 v3, 0x5

    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v1, 0x0

    const/4 v3, 0x7

    invoke-static {p0, v1, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    const/4 v3, 0x6

    iget p0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x6

    const/4 v2, 0x0

    aput p0, v1, v2

    aput p1, v1, v0

    return-object v1
.end method

.method static getDimensionsFromFile(Ljava/lang/String;)[I
    .registers 6

    const/4 v0, 0x7

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    new-instance v2, Ljava/io/FileInputStream;

    new-instance v3, Ljava/io/File;

    const/4 v4, 0x3

    invoke-direct {v3, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-boolean v0, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v4, 0x0

    const/4 v3, 0x0

    invoke-static {v2, v3, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    const/4 v4, 0x5

    iget v2, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    :try_end_1d
    .catch Ljava/io/FileNotFoundException; {:try_start_3 .. :try_end_1d} :catch_23

    :try_start_1d
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    :try_end_1f
    .catch Ljava/io/FileNotFoundException; {:try_start_1d .. :try_end_1f} :catch_20

    goto :goto_2c

    :catch_20
    move-exception p0

    const/4 v4, 0x7

    goto :goto_26

    :catch_23
    move-exception p0

    const/4 v4, 0x6

    const/4 v2, 0x0

    :goto_26
    const/4 v4, 0x1

    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    const/4 v4, 0x1

    const/4 p0, 0x0

    :goto_2c
    const/4 v3, 0x2

    const/4 v4, 0x3

    new-array v3, v3, [I

    aput v2, v3, v1

    const/4 v4, 0x2

    aput p0, v3, v0

    return-object v3
.end method

.method public static getDimensionsFromPath(Ljava/lang/String;)[I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x6

    const/4 v1, 0x1

    const/4 v4, 0x5

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v4, 0x1

    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    const/4 v4, 0x2

    aput p0, v2, v3

    const/4 v4, 0x0

    aput v0, v2, v1

    const/4 v4, 0x5

    return-object v2
.end method

.method public static getFileExtension(Ljava/io/File;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x6

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    return-object p0
.end method

.method public static getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    const-string v0, ""

    :try_start_2
    const/4 v3, 0x6

    const-string v1, "."

    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1e

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1e

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1d} :catch_1e

    return-object p0

    :catch_1e
    :cond_1e
    return-object v0
.end method

.method public static getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;
    .registers 2

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const/4 v4, 0x7

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x3

    const/4 v1, 0x0

    :goto_9
    :try_start_9
    const/4 v4, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_27

    const/4 v4, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v4, 0x0

    const/16 v3, 0x2e

    const/4 v4, 0x6

    if-eq v2, v3, :cond_27

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_22} :catch_2d

    const/4 v4, 0x6

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x7

    goto :goto_9

    :cond_27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x1

    return-object p0

    :catch_2d
    const-string p0, ""

    return-object p0
.end method

.method public static getFileOnStorage(Ljava/lang/String;)Ljava/io/File;
    .registers 4

    const/4 v2, 0x7

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x7

    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_17
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_17 .. :try_end_1a} :catch_1a

    :catch_1a
    const/4 v2, 0x0

    return-object v0
.end method

.method public static getInSampleAssetFromFile(Landroid/content/Context;Ljava/lang/String;II)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const/4 v1, 0x0

    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v1, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x5

    invoke-static {p0, v0, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    const/4 v1, 0x5

    invoke-static {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p1

    const/4 v1, 0x3

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return p1
.end method

.method public static getInSampleFromFile(Ljava/lang/String;II)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/FileInputStream;

    const/4 v2, 0x2

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 v2, 0x0

    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    const/4 v2, 0x2

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v2, 0x7

    const/4 v1, 0x0

    invoke-static {v0, v1, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    const/4 v2, 0x6

    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const/4 v2, 0x4

    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v1, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return p0
.end method

.method public static getInSampleFromPath(Ljava/lang/String;Landroid/content/Context;II)I
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object p0

    const/4 v1, 0x2

    const/4 p1, 0x0

    aget p1, p0, p1

    const/4 v0, 0x1

    const/4 v1, 0x4

    aget p0, p0, v0

    invoke-static {p1, p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p0

    return p0
.end method

.method public static getInSampleSize(IIII)I
    .registers 5

    invoke-static {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->imgContainerScaleFactor(IIII)F

    move-result p0

    const/4 v0, 0x6

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->NearestPowerOf2LessThan32(F)I

    move-result p0

    return p0
.end method

.method public static getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;
    .registers 8

    const/4 v2, 0x2

    invoke-static {p0, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p0

    const/4 v2, 0x0

    invoke-static {p1, p2, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p1

    invoke-static {p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p2

    invoke-static {p0, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p3

    invoke-static {p1, p2, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p1

    invoke-static {p3, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p4

    const/4 v2, 0x1

    const/4 v0, 0x5

    new-array v0, v0, [Landroid/graphics/PointF;

    const/4 v1, 0x0

    const/4 v2, 0x1

    aput-object p0, v0, v1

    const/4 p0, 0x1

    const/4 v2, 0x5

    aput-object p2, v0, p0

    const/4 p0, 0x2

    aput-object p3, v0, p0

    const/4 p0, 0x3

    aput-object p1, v0, p0

    const/4 v2, 0x3

    const/4 p0, 0x4

    aput-object p4, v0, p0

    const/4 v2, 0x4

    return-object v0
.end method

.method public static getRandomString(I)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x4

    const/4 v1, 0x0

    :goto_7
    if-ge v1, p0, :cond_20

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rnd:Ljava/security/SecureRandom;

    const/4 v4, 0x4

    sget v3, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->abLength:I

    invoke-virtual {v2, v3}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v2

    const/4 v4, 0x7

    const-string v3, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_20
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRectFromCircle(FFF)Landroid/graphics/RectF;
    .registers 7

    const/4 v3, 0x1

    new-instance v0, Landroid/graphics/RectF;

    const/4 v3, 0x1

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v3, 0x4

    mul-float p2, p2, v1

    const/4 v3, 0x6

    sub-float v1, p0, p2

    const/4 v3, 0x4

    sub-float v2, p1, p2

    add-float/2addr p0, p2

    const/4 v3, 0x2

    add-float/2addr p1, p2

    invoke-direct {v0, v1, v2, p0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public static varargs getSelected(FFFLandroid/graphics/PointF;[Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .registers 10

    array-length v0, p4

    const/4 v4, 0x0

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v0, :cond_17

    const/4 v4, 0x5

    aget-object v2, p4, v1

    invoke-static {v2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;FF)F

    move-result v3

    const/4 v4, 0x3

    cmpg-float v3, v3, p2

    const/4 v4, 0x4

    if-gez v3, :cond_13

    return-object v2

    :cond_13
    const/4 v4, 0x5

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_17
    const/4 v4, 0x0

    return-object p3
.end method

.method public static growRectBounded(Landroid/graphics/Rect;Landroid/graphics/Rect;I)V
    .registers 6

    iget v0, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, p2

    iget v1, p1, Landroid/graphics/Rect;->left:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v2, 0x3

    iput v0, p0, Landroid/graphics/Rect;->left:I

    iget v0, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, p2

    const/4 v2, 0x7

    iget v1, p1, Landroid/graphics/Rect;->top:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v2, 0x4

    iput v0, p0, Landroid/graphics/Rect;->top:I

    iget v0, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, p2

    iget v1, p1, Landroid/graphics/Rect;->right:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Landroid/graphics/Rect;->right:I

    iget v0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, p2

    const/4 v2, 0x5

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v2, 0x0

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public static imgContainerScaleFactor(IIII)F
    .registers 5

    const/4 v0, 0x4

    int-to-float p0, p0

    int-to-float p2, p2

    div-float/2addr p0, p2

    int-to-float p1, p1

    int-to-float p2, p3

    div-float/2addr p1, p2

    const/4 v0, 0x5

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x7

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/4 v0, 0x6

    return p0
.end method

.method public static inRange(FFFZ)Z
    .registers 7

    const/4 v0, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    if-eqz p3, :cond_f

    cmpl-float p1, p0, p1

    const/4 v2, 0x2

    if-ltz p1, :cond_1b

    cmpg-float p0, p0, p2

    if-gtz p0, :cond_1b

    goto :goto_1d

    :cond_f
    cmpl-float p1, p0, p1

    const/4 v2, 0x4

    if-lez p1, :cond_1b

    const/4 v2, 0x7

    cmpg-float p0, p0, p2

    if-gez p0, :cond_1b

    const/4 v2, 0x1

    goto :goto_1d

    :cond_1b
    const/4 v2, 0x0

    const/4 v0, 0x0

    :goto_1d
    return v0
.end method

.method public static intersect(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)Z
    .registers 7

    invoke-static {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result v0

    const/4 v2, 0x2

    invoke-static {p0, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {p2, p3, p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result p0

    const/4 v2, 0x7

    invoke-static {p2, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result p1

    if-eq v0, v1, :cond_1a

    const/4 v2, 0x4

    if-eq p0, p1, :cond_1a

    const/4 p0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 p0, 0x0

    :goto_1b
    return p0
.end method

.method public static invertColor(I)I
    .registers 5

    const/4 v3, 0x4

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    rsub-int v1, v1, 0xff

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    const/4 v3, 0x6

    rsub-int v2, v2, 0xff

    const/4 v3, 0x3

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    const/4 v3, 0x7

    rsub-int p0, p0, 0xff

    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static invertPath(Landroid/graphics/Path;FFFF)Landroid/graphics/Path;
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x5

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->invertPath(Ljava/util/ArrayList;FFFF)Landroid/graphics/Path;

    move-result-object p0

    return-object p0
.end method

.method public static invertPath(Ljava/util/ArrayList;FFFF)Landroid/graphics/Path;
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;FFFF)",
            "Landroid/graphics/Path;"
        }
    .end annotation

    const/4 v7, 0x3

    new-instance v6, Landroid/graphics/Path;

    const/4 v7, 0x4

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    sget-object v0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v6, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v7, 0x5

    if-eqz v0, :cond_22

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v7, 0x0

    check-cast v0, Landroid/graphics/Path;

    invoke-virtual {v6, v0}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    goto :goto_10

    :cond_22
    const/4 p0, 0x1

    int-to-float p0, p0

    const/4 v7, 0x7

    sub-float v1, p1, p0

    sub-float v2, p2, p0

    add-float v3, p3, p0

    add-float v4, p4, p0

    sget-object v5, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-object v6
.end method

.method public static isDarkColor(I)Z
    .registers 5

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    const/4 v3, 0x6

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    const/4 v3, 0x5

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    const/4 v3, 0x7

    int-to-float v0, v0

    const/4 v3, 0x7

    const v2, 0x3e991687    # 0.299f

    mul-float v0, v0, v2

    const/4 v3, 0x4

    int-to-float v1, v1

    const/4 v3, 0x4

    const v2, 0x3f1645a2    # 0.587f

    const/4 v3, 0x6

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    const/4 v3, 0x3

    int-to-float p0, p0

    const v1, 0x3de978d5    # 0.114f

    mul-float p0, p0, v1

    const/4 v3, 0x3

    add-float/2addr v0, p0

    const/high16 p0, 0x433a0000    # 186.0f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_31

    const/4 p0, 0x1

    goto :goto_32

    :cond_31
    const/4 p0, 0x0

    :goto_32
    return p0
.end method

.method public static isValidImage(Landroid/graphics/Bitmap;)Z
    .registers 3

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_12

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    const/4 v1, 0x3

    if-lez p0, :cond_12

    const/4 v1, 0x3

    const/4 p0, 0x1

    goto :goto_13

    :cond_12
    const/4 p0, 0x0

    :goto_13
    return p0
.end method

.method public static isValidRect(Landroid/graphics/Rect;)Z
    .registers 4

    if-eqz p0, :cond_15

    const/4 v2, 0x7

    iget v0, p0, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x5

    iget v1, p0, Landroid/graphics/Rect;->right:I

    const/4 v2, 0x7

    if-ge v0, v1, :cond_15

    iget v0, p0, Landroid/graphics/Rect;->top:I

    const/4 v2, 0x3

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    if-ge v0, p0, :cond_15

    const/4 p0, 0x1

    const/4 p0, 0x1

    goto :goto_17

    :cond_15
    const/4 p0, 0x4

    const/4 p0, 0x0

    :goto_17
    return p0
.end method

.method public static isValidRect(Landroid/graphics/RectF;)Z
    .registers 4

    if-eqz p0, :cond_17

    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->right:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_17

    const/4 v2, 0x3

    iget v0, p0, Landroid/graphics/RectF;->top:F

    const/4 v2, 0x5

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p0, v0, p0

    if-gez p0, :cond_17

    const/4 v2, 0x3

    const/4 p0, 0x1

    goto :goto_19

    :cond_17
    const/4 v2, 0x3

    const/4 p0, 0x0

    :goto_19
    const/4 v2, 0x3

    return p0
.end method

.method public static loadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/FileInputStream;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x2

    if-lt p1, v1, :cond_14

    iput p1, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_14
    const/4 p1, 0x0

    const/4 v2, 0x3

    invoke-static {v0, p1, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    const/4 v2, 0x5

    return-object p0
.end method

.method public static loadBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const/4 v1, 0x0

    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x2

    const/4 v1, 0x3

    if-lt p2, v0, :cond_14

    iput p2, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_14
    const/4 p2, 0x0

    invoke-static {p0, p2, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1
.end method

.method public static max3(III)I
    .registers 4

    if-le p0, p1, :cond_6

    if-le p0, p2, :cond_a

    const/4 v0, 0x1

    goto :goto_c

    :cond_6
    if-le p1, p2, :cond_a

    move p0, p1

    goto :goto_c

    :cond_a
    move p0, p2

    move p0, p2

    :goto_c
    const/4 v0, 0x3

    return p0
.end method

.method public static maxArr([I)I
    .registers 5

    array-length v0, p0

    const/4 v3, 0x3

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    const/4 v3, 0x3

    aget v0, p0, v1

    const/4 v1, 0x1

    :goto_a
    array-length v2, p0

    if-ge v1, v2, :cond_17

    const/4 v3, 0x7

    aget v2, p0, v1

    if-le v2, v0, :cond_14

    aget v0, p0, v1

    :cond_14
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_17
    return v0
.end method

.method public static varargs maxId([F)I
    .registers 6

    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_6

    const/4 v4, 0x7

    return v1

    :cond_6
    aget v0, p0, v1

    move v2, v0

    move v2, v0

    const/4 v4, 0x2

    const/4 v0, 0x0

    :goto_c
    array-length v3, p0

    if-ge v1, v3, :cond_1f

    aget v3, p0, v1

    cmpl-float v3, v3, v2

    const/4 v4, 0x4

    if-lez v3, :cond_1a

    aget v0, p0, v1

    move v2, v0

    move v0, v1

    :cond_1a
    const/4 v4, 0x2

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x5

    goto :goto_c

    :cond_1f
    return v0
.end method

.method public static min3Id(FFF)I
    .registers 5

    const/4 v1, 0x3

    cmpg-float v0, p0, p1

    if-gez v0, :cond_c

    cmpg-float p0, p0, p2

    if-gez p0, :cond_c

    const/4 v1, 0x7

    const/4 p0, 0x1

    goto :goto_16

    :cond_c
    const/4 v1, 0x3

    cmpg-float p0, p1, p2

    const/4 v1, 0x3

    if-gez p0, :cond_14

    const/4 p0, 0x2

    goto :goto_16

    :cond_14
    const/4 v1, 0x5

    const/4 p0, 0x3

    :goto_16
    return p0
.end method

.method public static minOrMax(FFZ)F
    .registers 4

    const/4 v0, 0x7

    if-eqz p2, :cond_9

    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x1

    goto :goto_d

    :cond_9
    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    :goto_d
    const/4 v0, 0x5

    return p0
.end method

.method public static normalizeAngle(F)I
    .registers 4

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    rem-int/lit16 p0, p0, 0x168

    add-int/lit16 p0, p0, 0x168

    rem-int/lit16 p0, p0, 0x168

    const/16 v0, 0xb4

    const/4 v2, 0x2

    if-le p0, v0, :cond_13

    add-int/lit16 p0, p0, -0x168

    :cond_13
    const/4 v2, 0x4

    return p0
.end method

.method public static orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I
    .registers 7

    const/4 v3, 0x2

    iget v0, p1, Landroid/graphics/PointF;->y:F

    iget v1, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, v1

    iget v1, p2, Landroid/graphics/PointF;->x:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float v0, v0, v1

    const/4 v3, 0x1

    iget v1, p1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x2

    iget p0, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, p0

    iget p0, p2, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p1

    mul-float v1, v1, p0

    sub-float/2addr v0, v1

    float-to-double p0, v0

    const-wide/16 v0, 0x0

    const-wide/16 v0, 0x0

    cmpl-double p2, p0, v0

    if-nez p2, :cond_28

    const/4 p0, 0x3

    const/4 p0, 0x0

    return p0

    :cond_28
    cmpl-double p2, p0, v0

    if-lez p2, :cond_30

    const/4 p0, 0x5

    const/4 p0, 0x1

    const/4 v3, 0x1

    goto :goto_31

    :cond_30
    const/4 p0, 0x2

    :goto_31
    return p0
.end method

.method public static pointAlongSegment(FFFFF)Landroid/graphics/PointF;
    .registers 12

    const/4 v5, 0x0

    move v0, p0

    move v1, p1

    move v2, p2

    move v2, p2

    move v3, p3

    move v3, p3

    move v4, p4

    const/4 v6, 0x7

    invoke-static/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(FFFFFF)Landroid/graphics/PointF;

    move-result-object p0

    const/4 v6, 0x3

    return-object p0
.end method

.method public static pointAlongSegment(FFFFFF)Landroid/graphics/PointF;
    .registers 10

    const/4 v3, 0x5

    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result p5

    const/4 v3, 0x5

    new-instance v0, Landroid/graphics/PointF;

    sub-float/2addr p2, p0

    sub-float/2addr p3, p1

    const/4 v3, 0x4

    invoke-direct {v0, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance p2, Landroid/graphics/PointF;

    iget p3, v0, Landroid/graphics/PointF;->x:F

    mul-float p3, p3, p4

    add-float/2addr p0, p3

    iget p3, v0, Landroid/graphics/PointF;->y:F

    mul-float p3, p3, p4

    add-float/2addr p1, p3

    const/4 v3, 0x1

    invoke-direct {p2, p0, p1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x1

    iget p0, v0, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x3

    const/4 p1, 0x0

    cmpl-float p0, p0, p1

    if-eqz p0, :cond_43

    iget p0, v0, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x3

    iget p1, v0, Landroid/graphics/PointF;->x:F

    div-float/2addr p0, p1

    float-to-double p3, p5

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p5, p0, p0

    add-float/2addr p5, p1

    float-to-double v1, p5

    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr p3, v1

    double-to-float p1, p3

    mul-float p0, p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p5

    :cond_43
    const/4 v3, 0x1

    iget p0, v0, Landroid/graphics/PointF;->x:F

    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    mul-float p0, p0, p1

    iget p1, v0, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    mul-float p1, p1, p5

    invoke-virtual {p2, p0, p1}, Landroid/graphics/PointF;->offset(FF)V

    return-object p2
.end method

.method public static pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;
    .registers 5

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method public static pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;
    .registers 11

    const/4 v6, 0x5

    iget v0, p0, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x7

    iget v1, p0, Landroid/graphics/PointF;->y:F

    const/4 v6, 0x6

    iget v2, p1, Landroid/graphics/PointF;->x:F

    iget v3, p1, Landroid/graphics/PointF;->y:F

    move v4, p2

    move v4, p2

    move v5, p3

    const/4 v6, 0x5

    invoke-static/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(FFFFFF)Landroid/graphics/PointF;

    move-result-object p0

    const/4 v6, 0x3

    return-object p0
.end method

.method public static putEmptyFileHere(Ljava/io/File;Ljava/lang/String;)V
    .registers 4

    if-eqz p0, :cond_20

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x6

    if-eqz v0, :cond_20

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_20

    const/4 v1, 0x3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_15
    const/4 v1, 0x7

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_19
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_19} :catch_1b

    const/4 v1, 0x7

    goto :goto_20

    :catch_1b
    move-exception p0

    const/4 v1, 0x4

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_20
    :goto_20
    const/4 v1, 0x6

    return-void
.end method

.method public static putNoMediaHere(Ljava/io/File;)V
    .registers 4

    if-eqz p0, :cond_1d

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1d

    new-instance v0, Ljava/io/File;

    const-string v1, ".nomedia"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_15
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_18} :catch_19

    goto :goto_1d

    :catch_19
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public static pxToDp(I)F
    .registers 3

    int-to-float p0, p0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p0, v0

    return p0
.end method

.method public static rectFToArr(Landroid/graphics/RectF;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/RectF;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_9

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x7

    return-object p0

    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v2, 0x0

    iget v3, p0, Landroid/graphics/RectF;->left:F

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Landroid/graphics/RectF;->top:F

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x7

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const/4 v2, 0x2

    iget v3, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v1, v2

    const/4 v2, 0x3

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    const/4 v4, 0x7

    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    const/4 v4, 0x5

    aput-object p0, v1, v2

    const/4 v4, 0x2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    const/4 v4, 0x6

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static returnAvailableFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 7

    const-string v0, ""

    const-string v0, ""

    const/4 v1, 0x0

    :goto_5
    new-instance v2, Ljava/io/File;

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->suffixifyFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1c

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x4

    goto :goto_5

    :cond_1c
    const/4 v4, 0x6

    new-instance v1, Ljava/io/File;

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->suffixifyFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v4, 0x1

    return-object v1
.end method

.method public static rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;
    .registers 6

    const/4 v2, 0x2

    float-to-double v0, p2

    const/4 v2, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundRadians(Landroid/graphics/PointF;Landroid/graphics/PointF;D)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method public static rotateAroundFloat(FFFFI[F)V
    .registers 21

    move/from16 v0, p4

    const/4 v1, 0x5

    const/4 v1, 0x1

    const/4 v2, 0x7

    const/4 v2, 0x0

    if-nez v0, :cond_d

    aput p0, p5, v2

    aput p1, p5, v1

    return-void

    :cond_d
    sub-float v3, p0, p2

    sub-float v4, p1, p3

    int-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    float-to-double v9, v3

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v11, v9, v7

    float-to-double v3, v4

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v13, v3, v5

    sub-double/2addr v11, v13

    double-to-float v0, v11

    add-float v0, v0, p2

    aput v0, p5, v2

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v5

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v7

    add-double/2addr v9, v3

    double-to-float v0, v9

    add-float v0, v0, p3

    aput v0, p5, v1

    return-void
.end method

.method public static rotateAroundRadians(Landroid/graphics/PointF;Landroid/graphics/PointF;D)Landroid/graphics/PointF;
    .registers 12

    new-instance v0, Landroid/graphics/PointF;

    iget v1, p0, Landroid/graphics/PointF;->x:F

    iget p0, p0, Landroid/graphics/PointF;->y:F

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    iget p0, p1, Landroid/graphics/PointF;->x:F

    neg-float p0, p0

    iget v1, p1, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x2

    neg-float v1, v1

    invoke-virtual {v0, p0, v1}, Landroid/graphics/PointF;->offset(FF)V

    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    const/4 v7, 0x3

    iget p0, v0, Landroid/graphics/PointF;->x:F

    float-to-double v3, p0

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v1

    iget p0, v0, Landroid/graphics/PointF;->y:F

    float-to-double v5, p0

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, p2

    const/4 v7, 0x7

    sub-double/2addr v3, v5

    double-to-float p0, v3

    iget v3, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, p2

    iget p2, v0, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x3

    float-to-double p2, p2

    invoke-static {p2, p3}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v7, 0x0

    mul-double p2, p2, v1

    add-double/2addr v3, p2

    double-to-float p2, v3

    invoke-virtual {v0, p0, p2}, Landroid/graphics/PointF;->set(FF)V

    const/4 v7, 0x6

    iget p0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, p0, p1}, Landroid/graphics/PointF;->offset(FF)V

    const/4 v7, 0x4

    return-object v0
.end method

.method public static rotateRect(Landroid/graphics/RectF;I)Landroid/graphics/RectF;
    .registers 6

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p1, p1

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    const/4 v3, 0x2

    invoke-virtual {v1, p1, v2, p0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-object v0
.end method

.method public static sampleSegment(FFFF[F)V
    .registers 9

    array-length v0, p4

    int-to-float v0, v0

    const/4 v3, 0x6

    cmpl-float v1, p0, p2

    if-gez v1, :cond_3a

    array-length v1, p4

    const/4 v2, 0x2

    if-lt v1, v2, :cond_30

    const/4 v3, 0x7

    sub-float v1, p0, p2

    const/4 v3, 0x5

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v0, v2

    div-float/2addr v1, v0

    sub-float/2addr p3, p1

    const/4 v3, 0x5

    sub-float/2addr p2, p0

    div-float/2addr p3, p2

    mul-float p2, p3, p0

    sub-float/2addr p1, p2

    const/4 p2, 0x6

    const/4 p2, 0x0

    :goto_20
    array-length v0, p4

    if-ge p2, v0, :cond_2f

    int-to-float v0, p2

    mul-float v0, v0, v1

    add-float/2addr v0, p0

    mul-float v0, v0, p3

    add-float/2addr v0, p1

    aput v0, p4, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_20

    :cond_2f
    return-void

    :cond_30
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "b>sm=tt detguh sl e2ns e"

    const-string p1, "dest length must be >= 2"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3a
    const/4 v3, 0x5

    new-instance p0, Ljava/lang/IllegalArgumentException;

    const/4 v3, 0x1

    const-string p1, "x0 must be < x1"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    goto :goto_45

    :goto_44
    throw p0

    :goto_45
    goto :goto_44
.end method

.method public static saveDebugBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x3

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_22
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/4 v3, 0x3

    const/16 v1, 0x64

    const/4 v3, 0x7

    invoke-virtual {p0, v0, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_30
    .catch Ljava/io/FileNotFoundException; {:try_start_22 .. :try_end_30} :catch_32

    const/4 v3, 0x3

    goto :goto_37

    :catch_32
    move-exception p0

    const/4 v3, 0x4

    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_37
    return-void
.end method

.method public static saveFile(Landroid/graphics/Bitmap;Ljava/io/File;I)V
    .registers 6

    :try_start_0
    const/4 v2, 0x2

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 p1, 0x1

    const/4 p1, 0x1

    const/4 v2, 0x6

    const/16 v1, 0x64

    if-ne p2, p1, :cond_13

    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, p1, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    goto :goto_1b

    :cond_13
    const/4 p1, 0x2

    if-ne p2, p1, :cond_1b

    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, p1, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    :cond_1b
    :goto_1b
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1e
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_1e} :catch_24
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1e} :catch_1f

    goto :goto_29

    :catch_1f
    move-exception p0

    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_29

    :catch_24
    move-exception p0

    const/4 v2, 0x1

    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_29
    const/4 v2, 0x6

    return-void
.end method

.method public static shuffleJsonArray(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Random;->setSeed(J)V

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v5, 0x1

    add-int/lit8 v1, v1, -0x1

    :goto_13
    if-ltz v1, :cond_30

    const/4 v5, 0x3

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {v0, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    const/4 v5, 0x3

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    invoke-virtual {p0, v1, v3}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    const/4 v5, 0x2

    add-int/lit8 v1, v1, -0x1

    goto :goto_13

    :cond_30
    return-object p0
.end method

.method public static solveQuadratic(FFF)[F
    .registers 14

    mul-float v0, p1, p1

    const/high16 v1, 0x40800000    # 4.0f

    mul-float v1, v1, p0

    const/4 v10, 0x7

    mul-float v1, v1, p2

    const/4 v10, 0x6

    sub-float/2addr v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    cmpl-float v4, p0, v2

    if-nez v4, :cond_21

    cmpl-float p0, p1, v2

    if-eqz p0, :cond_1e

    const/4 v10, 0x1

    new-array p0, v1, [F

    neg-float p2, p2

    div-float/2addr p2, p1

    aput p2, p0, v3

    goto :goto_20

    :cond_1e
    new-array p0, v3, [F

    :goto_20
    return-object p0

    :cond_21
    cmpg-float p2, v0, v2

    if-gez p2, :cond_28

    new-array p0, v3, [F

    return-object p0

    :cond_28
    const/high16 p2, 0x40000000    # 2.0f

    cmpl-float v2, v0, v2

    if-nez v2, :cond_39

    new-array v0, v1, [F

    const/4 v10, 0x5

    neg-float p1, p1

    const/4 v10, 0x0

    mul-float p0, p0, p2

    div-float/2addr p1, p0

    aput p1, v0, v3

    return-object v0

    :cond_39
    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v10, 0x4

    neg-float p1, p1

    float-to-double v4, p1

    float-to-double v6, v0

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    const/4 v10, 0x0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    sub-double v8, v4, v8

    mul-float p0, p0, p2

    float-to-double p0, p0

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v8, p0

    const/4 v10, 0x4

    double-to-float p2, v8

    aput p2, v2, v3

    invoke-static {v6, v7}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v6

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v10, 0x3

    add-double/2addr v4, v6

    invoke-static {p0, p1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, p0

    double-to-float p0, v4

    aput p0, v2, v1

    return-object v2
.end method

.method public static spToPx(I)F
    .registers 4

    int-to-float p0, p0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x2

    const/4 v1, 0x2

    const/4 v2, 0x5

    invoke-static {v1, p0, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    const/4 v2, 0x0

    return p0
.end method

.method public static strToInt(Ljava/lang/String;I)I
    .registers 3

    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    const/4 v0, 0x3

    return p1
.end method

.method public static stringToBool(Ljava/lang/String;)Z
    .registers 2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    const/4 v0, 0x3

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static stringToDirection(Ljava/lang/String;)Landroid/graphics/Path$Direction;
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    const/4 v0, 0x7

    sget-object p0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    goto :goto_e

    :cond_b
    const/4 v0, 0x0

    sget-object p0, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    :goto_e
    return-object p0
.end method

.method public static stripAlpha(I)I
    .registers 5

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    const/4 v3, 0x5

    const/16 v2, 0xff

    invoke-static {v2, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static suffixifyFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x5

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ""

    const/4 v2, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v2, 0x0

    if-nez p0, :cond_34

    new-instance p0, Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_34
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v2, 0x0

    return-object p0
.end method

.method public static touchedRectSide(Landroid/graphics/PointF;Landroid/graphics/RectF;I)I
    .registers 7

    const/4 v3, 0x5

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    new-instance v1, Landroid/graphics/RectF;

    const/4 v3, 0x5

    invoke-direct {v1, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    const/4 v3, 0x5

    mul-int/lit8 p1, p2, -0x2

    int-to-float p1, p1

    invoke-virtual {v0, p1, p1}, Landroid/graphics/RectF;->inset(FF)V

    const/4 p1, 0x2

    mul-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    invoke-virtual {v1, p2, p2}, Landroid/graphics/RectF;->inset(FF)V

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, p0, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x0

    invoke-virtual {v1, p2, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_27

    const/4 p1, -0x1

    goto :goto_73

    :cond_27
    const/4 v3, 0x4

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v0, Landroid/graphics/RectF;->left:F

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_3a

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v1, Landroid/graphics/RectF;->left:F

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_3a

    const/4 p1, 0x0

    goto :goto_73

    :cond_3a
    iget p2, p0, Landroid/graphics/PointF;->y:F

    iget v2, v0, Landroid/graphics/RectF;->top:F

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_4c

    iget p2, p0, Landroid/graphics/PointF;->y:F

    iget v2, v1, Landroid/graphics/RectF;->top:F

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_4c

    const/4 p1, 0x1

    goto :goto_73

    :cond_4c
    const/4 v3, 0x3

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v1, Landroid/graphics/RectF;->right:F

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_5e

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v0, Landroid/graphics/RectF;->right:F

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_5e

    goto :goto_73

    :cond_5e
    iget p1, p0, Landroid/graphics/PointF;->y:F

    iget p2, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_72

    iget p0, p0, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x2

    iget p1, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_72

    const/4 p1, 0x6

    const/4 p1, 0x3

    goto :goto_73

    :cond_72
    const/4 p1, -0x2

    :goto_73
    return p1
.end method

.method public static translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V
    .registers 10

    const/4 v5, 0x5

    new-instance v0, Landroid/graphics/PointF;

    iget v1, p2, Landroid/graphics/PointF;->x:F

    const/4 v5, 0x3

    iget v2, p1, Landroid/graphics/PointF;->x:F

    const/4 v5, 0x1

    sub-float/2addr v1, v2

    const/4 v5, 0x5

    iget p2, p2, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x4

    iget p1, p1, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x7

    sub-float/2addr p2, p1

    invoke-direct {v0, v1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x3

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/4 v5, 0x2

    iget p2, v0, Landroid/graphics/PointF;->x:F

    const/4 v5, 0x4

    const/4 p3, 0x0

    cmpl-float p2, p2, p3

    if-eqz p2, :cond_41

    iget p2, v0, Landroid/graphics/PointF;->y:F

    iget p3, v0, Landroid/graphics/PointF;->x:F

    const/4 v5, 0x3

    div-float/2addr p2, p3

    float-to-double v1, p1

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p3, p2, p2

    add-float/2addr p3, p1

    const/4 v5, 0x4

    float-to-double v3, p3

    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v1, v3

    const/4 v5, 0x6

    double-to-float p3, v1

    mul-float p2, p2, p3

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    :cond_41
    iget p2, v0, Landroid/graphics/PointF;->x:F

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    mul-float p2, p2, p3

    iget p3, v0, Landroid/graphics/PointF;->y:F

    invoke-static {p3}, Ljava/lang/Math;->signum(F)F

    move-result p3

    const/4 v5, 0x7

    mul-float p3, p3, p1

    invoke-virtual {p0, p2, p3}, Landroid/graphics/PointF;->offset(FF)V

    const/4 v5, 0x5

    return-void
.end method

.method public static unionRects(Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .registers 7

    if-eqz p0, :cond_55

    if-eqz p1, :cond_55

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    const/4 v4, 0x1

    cmpl-float v0, v0, v1

    if-nez v0, :cond_18

    const/4 v4, 0x7

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_18

    goto :goto_55

    :cond_18
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v4, 0x3

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2f

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v4, 0x5

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2f

    const/4 v4, 0x6

    invoke-virtual {p0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void

    :cond_2f
    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v4, 0x7

    iget v1, p0, Landroid/graphics/RectF;->top:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v4, 0x6

    iget v2, p0, Landroid/graphics/RectF;->right:F

    iget v3, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/4 v4, 0x6

    iget v3, p0, Landroid/graphics/RectF;->bottom:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_55
    :goto_55
    const/4 v4, 0x4

    return-void
.end method

.method public static unzipFile(Ljava/io/File;Ljava/io/File;)Z
    .registers 9

    const/4 v6, 0x0

    const/4 v0, 0x0

    :try_start_2
    const/4 v6, 0x0

    new-instance v1, Ljava/util/zip/ZipInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p0, 0x800

    new-array p0, p0, [B

    :cond_16
    :goto_16
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_5b

    const/4 v6, 0x4

    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x6

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v6, 0x0

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    const/4 v6, 0x5

    if-eqz v4, :cond_32

    move-object v4, v3

    const/4 v6, 0x4

    goto :goto_36

    :cond_32
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    :goto_36
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_43

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_43

    goto :goto_16

    :cond_43
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_4a

    goto :goto_16

    :cond_4a
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    :goto_4f
    invoke-virtual {v1, p0}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_16

    const/4 v6, 0x5

    invoke-virtual {v2, p0, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5a} :catch_5e

    goto :goto_4f

    :cond_5b
    const/4 p0, 0x0

    const/4 p0, 0x1

    return p0

    :catch_5e
    return v0
.end method

.method public static zipFolder(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 11

    const/4 v0, 0x4

    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x1

    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x7

    new-instance p1, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    const/4 v8, 0x1

    invoke-direct {v2, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p1, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v8, 0x1

    array-length v1, p0

    const/4 v2, 0x0

    :goto_20
    if-ge v2, v1, :cond_68

    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    const/4 v8, 0x3

    if-eqz v4, :cond_39

    invoke-virtual {v3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v8, 0x0

    invoke-static {p1, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->zipSubFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V

    const/4 v8, 0x7

    goto :goto_65

    :cond_39
    const/16 v4, 0x800

    new-array v5, v4, [B

    new-instance v6, Ljava/io/FileInputStream;

    const/4 v8, 0x6

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    new-instance v7, Ljava/io/BufferedInputStream;

    invoke-direct {v7, v6, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    new-instance v6, Ljava/util/zip/ZipEntry;

    const/4 v8, 0x0

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x5

    invoke-virtual {p1, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    :goto_5a
    invoke-virtual {v7, v5, v0, v4}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v3

    const/4 v6, -0x1

    if-eq v3, v6, :cond_65

    invoke-virtual {p1, v5, v0, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_5a

    :cond_65
    :goto_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_68
    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_6b
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_6b} :catch_6e

    const/4 p0, 0x1

    const/4 v8, 0x5

    return p0

    :catch_6e
    move-exception p0

    const/4 v8, 0x7

    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v8, 0x6

    return v0
.end method

.method private static zipSubFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_7
    const/4 v8, 0x1

    if-ge v2, v0, :cond_4d

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_17

    invoke-static {p0, v3, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->zipSubFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V

    const/4 v8, 0x7

    goto :goto_49

    :cond_17
    const/16 v4, 0x800

    const/4 v8, 0x7

    new-array v5, v4, [B

    const/4 v8, 0x6

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x6

    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, v7, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    new-instance v7, Ljava/util/zip/ZipEntry;

    invoke-direct {v7, v6}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v7}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    :goto_38
    invoke-virtual {v3, v5, v1, v4}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v6

    const/4 v7, -0x1

    const/4 v8, 0x1

    if-eq v6, v7, :cond_46

    const/4 v8, 0x2

    invoke-virtual {p0, v5, v1, v6}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    const/4 v8, 0x1

    goto :goto_38

    :cond_46
    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V

    :goto_49
    const/4 v8, 0x2

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_4d
    return-void
.end method
