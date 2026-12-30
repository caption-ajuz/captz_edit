###### Class com.imaginstudio.imagetools.pixellab.controls.functions.interval (com.imaginstudio.imagetools.pixellab.controls.functions.interval)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;
.super Ljava/lang/Object;


# instance fields
.field private base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

.field private color:I

.field private font:Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;


# direct methods
.method public constructor <init>(II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->color:I

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-direct {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    return-void
.end method

.method public constructor <init>(III)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->color:I

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-direct {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->color:I

    return-void
.end method

.method public constructor <init>(IILcom/imaginstudio/imagetools/pixellab/font/customTypeface;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->color:I

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-direct {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->font:Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    return-void
.end method


# virtual methods
.method copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v1

    const/4 v3, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->setColor(I)V

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->setFont(Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;)V

    const/4 v3, 0x1

    return-object v0
.end method

.method public getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    return-object v0
.end method

.method public getColor()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->color:I

    return v0
.end method

.method public getEnd()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v0

    const/4 v1, 0x3

    return v0
.end method

.method public getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->font:Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    const/4 v1, 0x2

    return-object v0
.end method

.method public getStart()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    const/4 v1, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v0

    return v0
.end method

.method public setBase(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    const/4 v0, 0x5

    return-void
.end method

.method public setColor(I)V
    .registers 3

    const/4 v0, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->color:I

    const/4 v0, 0x4

    return-void
.end method

.method public setFont(Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->font:Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    return-void
.end method

.method public setStart(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->base:Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->setStart(I)V

    return-void
.end method
