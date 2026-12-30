###### Class com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals (com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
.super Ljava/lang/Object;


# instance fields
.field intervals:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;"
        }
    .end annotation
.end field

.field tmpIntervals:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V
    .registers 7

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v0

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->isInterval()Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x7

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v2

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->contains(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Z

    move-result v2

    const/4 v4, 0x1

    if-nez v2, :cond_13

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x6

    goto :goto_13

    :cond_36
    const/4 v4, 0x2

    new-instance v0, Ljava/util/ArrayList;

    const/4 v4, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v4, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    const/4 v4, 0x5

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4d
    const/4 v4, 0x2

    return-void
.end method

.method public addIntervalNoCheck(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clear()V
    .registers 3

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    const/4 v1, 0x5

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 5

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    const/4 v3, 0x4

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x7

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x6

    goto :goto_b

    :cond_22
    const/4 v3, 0x3

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->setIntervals(Ljava/util/List;)V

    return-object v1
.end method

.method public getIntervals()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    return-object v0
.end method

.method public getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1a

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x3

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    :goto_1b
    return-object v0
.end method

.method public getLastColor()I
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    const/4 v1, 0x7

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    const/4 v1, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v0

    const/4 v1, 0x4

    goto :goto_14

    :cond_12
    const/high16 v0, -0x1000000

    :goto_14
    const/4 v1, 0x7

    return v0
.end method

.method public isCoverAll(I)Z
    .registers 6

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    const/4 v3, 0x3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    const/4 v3, 0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    const/4 v3, 0x7

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v0

    if-eqz v0, :cond_3d

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    const/4 v3, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v0

    const/4 v3, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getLength()I

    move-result v0

    const/4 v3, 0x3

    if-ne v0, p1, :cond_3d

    return v2

    :cond_3d
    const/4 p1, 0x0

    const/4 p1, 0x0

    return p1
.end method

.method public removeInterval(II)V
    .registers 10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_63

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->isNoOverlapInterval(II)Z

    move-result v2

    const/4 v6, 0x4

    if-eqz v2, :cond_23

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_23
    const/4 v6, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-direct {v2, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    const/4 v6, 0x3

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->removeInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Ljava/util/List;

    move-result-object v1

    const/4 v6, 0x7

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_37
    :goto_37
    const/4 v6, 0x2

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v6, 0x3

    if-eqz v2, :cond_6

    const/4 v6, 0x2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    const/4 v6, 0x2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->isInterval()Z

    move-result v3

    if-eqz v3, :cond_37

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v5

    const/4 v6, 0x2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v2

    const/4 v6, 0x2

    invoke-direct {v4, v5, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x4

    goto :goto_37

    :cond_63
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method public setIntervals(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    return-void
.end method

.method public updateEnds(II)V
    .registers 7

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_29

    const/4 v3, 0x3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x7

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    const/4 v3, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v2

    if-ne v2, p1, :cond_7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v1

    const/4 v3, 0x6

    invoke-virtual {v1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->setEnd(I)V

    goto :goto_7

    :cond_29
    return-void
.end method
