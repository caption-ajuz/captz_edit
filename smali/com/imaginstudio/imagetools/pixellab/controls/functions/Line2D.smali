###### Class com.imaginstudio.imagetools.pixellab.controls.functions.Line2D (com.imaginstudio.imagetools.pixellab.controls.functions.Line2D)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;
.super Ljava/lang/Object;


# instance fields
.field private x1:F

.field private x2:F

.field private y1:F

.field private y2:F


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    return-void
.end method

.method public constructor <init>(FFFF)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->set(FFFF)V

    return-void
.end method


# virtual methods
.method public getX1()F
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    return v0
.end method

.method public getX2()F
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    return v0
.end method

.method public getY1()F
    .registers 3

    const/4 v1, 0x3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    const/4 v1, 0x5

    return v0
.end method

.method public getY2()F
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    return v0
.end method

.method public set(FFFF)V
    .registers 6

    const/4 v0, 0x6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    const/4 v0, 0x1

    return-void
.end method
