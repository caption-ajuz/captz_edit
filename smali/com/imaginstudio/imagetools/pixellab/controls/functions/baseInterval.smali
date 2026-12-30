###### Class com.imaginstudio.imagetools.pixellab.controls.functions.baseInterval (com.imaginstudio.imagetools.pixellab.controls.functions.baseInterval)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;
.super Ljava/lang/Object;


# instance fields
.field end:I

.field start:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    return-void
.end method


# virtual methods
.method public contains(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Z
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    const/4 v2, 0x1

    if-gt v0, v1, :cond_1d

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p1

    const/4 v2, 0x7

    if-lt v0, p1, :cond_1d

    const/4 v2, 0x4

    const/4 p1, 0x1

    goto :goto_1f

    :cond_1d
    const/4 p1, 0x0

    const/4 p1, 0x0

    :goto_1f
    return p1
.end method

.method public describe()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x6

    const-string v1, "-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    return-object v0
.end method

.method public getEnd()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    const/4 v1, 0x7

    return v0
.end method

.method public getLength()I
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v0

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    const/4 v2, 0x5

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v2, 0x1

    return v0
.end method

.method public getStart()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    return v0
.end method

.method intersect(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;
    .registers 7

    const/4 v3, 0x6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    const/4 v3, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    const/4 v3, 0x4

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v2

    const/4 v3, 0x4

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p1

    const/4 v3, 0x3

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p2

    const/4 v3, 0x3

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    return-object v0
.end method

.method public isInterval()Z
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    if-ge v0, v1, :cond_9

    const/4 v2, 0x0

    const/4 v0, 0x1

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public isNoOverlapInterval(II)Z
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v0

    if-lt p2, v0, :cond_13

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p2

    const/4 v1, 0x5

    if-le p1, p2, :cond_10

    const/4 v1, 0x4

    goto :goto_13

    :cond_10
    const/4 p1, 0x0

    const/4 v1, 0x1

    goto :goto_15

    :cond_13
    :goto_13
    const/4 v1, 0x0

    const/4 p1, 0x1

    :goto_15
    return p1
.end method

.method public removeInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;",
            ")",
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v3

    const/4 v4, 0x4

    invoke-direct {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    const/4 v4, 0x6

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x7

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p1

    const/4 v4, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v2

    const/4 v4, 0x3

    invoke-direct {v1, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public setEnd(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    const/4 v0, 0x0

    return-void
.end method

.method public setStart(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    const/4 v0, 0x5

    return-void
.end method
