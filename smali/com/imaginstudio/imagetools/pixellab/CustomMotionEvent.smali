###### Class com.imaginstudio.imagetools.pixellab.CustomMotionEvent (com.imaginstudio.imagetools.pixellab.CustomMotionEvent)
.class public Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;
.super Ljava/lang/Object;


# instance fields
.field private action:I

.field private actionMasked:I

.field private rawX:F

.field private rawY:F

.field private relX:F

.field private relY:F


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/view/MotionEvent;Landroid/view/View;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->updateWith(Landroid/view/MotionEvent;Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public getAction()I
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->action:I

    return v0
.end method

.method public getActionMasked()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->actionMasked:I

    return v0
.end method

.method public getRawX()F
    .registers 3

    const/4 v1, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->rawX:F

    return v0
.end method

.method public getRawY()F
    .registers 3

    const/4 v1, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->rawY:F

    const/4 v1, 0x0

    return v0
.end method

.method public getRelX()F
    .registers 3

    const/4 v1, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relX:F

    return v0
.end method

.method public getRelY()F
    .registers 3

    const/4 v1, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relY:F

    return v0
.end method

.method public updateWith(Landroid/view/MotionEvent;Landroid/view/View;)V
    .registers 16

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    const/4 v12, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->rawX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    const/4 v12, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->rawY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->action:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->actionMasked:I

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v12, 0x1

    invoke-virtual {p2}, Landroid/view/View;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v12, 0x5

    invoke-virtual {p2}, Landroid/view/View;->getY()F

    move-result v0

    sub-float/2addr p1, v0

    const/4 v12, 0x6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relY:F

    invoke-virtual {p2}, Landroid/view/View;->getRotation()F

    move-result p1

    float-to-double v0, p1

    const/4 v12, 0x5

    const-wide/16 v2, 0x0

    cmpl-double p1, v0, v2

    if-eqz p1, :cond_8d

    const/4 v12, 0x0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    neg-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    const/4 v12, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    const/4 v12, 0x4

    invoke-virtual {p2}, Landroid/view/View;->getPivotX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/View;->getPivotY()F

    move-result p2

    const/4 v12, 0x6

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relX:F

    const/4 v12, 0x3

    sub-float/2addr v4, p1

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relY:F

    sub-float/2addr v5, p2

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v6, v2

    float-to-double v4, v5

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v4, v0

    sub-double/2addr v8, v10

    float-to-double v10, p1

    const/4 v12, 0x5

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v8, v10

    double-to-float p1, v8

    const/4 v12, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relX:F

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v2

    add-double/2addr v6, v4

    float-to-double p1, p2

    const/4 v12, 0x7

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v6, p1

    double-to-float p1, v6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->relY:F

    :cond_8d
    return-void
.end method
