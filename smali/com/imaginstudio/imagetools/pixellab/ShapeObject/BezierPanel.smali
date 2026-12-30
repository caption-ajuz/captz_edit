###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;
.super Landroid/view/View;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;
.implements Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;
    }
.end annotation


# instance fields
.field currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

.field public customBeziers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;",
            ">;"
        }
    .end annotation
.end field

.field defaultOffset:F

.field dx:F

.field dy:F

.field public editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field fingerPos:Landroid/graphics/PointF;

.field isMotionMove:Z

.field listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

.field maskMode:Z

.field maskOffsetCounter:I

.field needNotifyMaskedObject:Z

.field objectAngle:F

.field objectPivot:Landroid/graphics/PointF;

.field pntBezier:Landroid/graphics/Paint;

.field pntBezierSelected:Landroid/graphics/Paint;

.field prevX:F

.field prevY:F

.field private renderMode:Z

.field shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

.field zoomF:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x5

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->isMotionMove:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dx:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dy:F

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance p1, Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezierSelected:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezierSelected:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    return-object v0
.end method

.method private getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v3, 0x6

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    const/4 v3, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v2, :cond_7

    goto :goto_1c

    :cond_1a
    const/4 v1, 0x4

    const/4 v1, 0x0

    :goto_1c
    if-eqz v1, :cond_23

    if-eqz p1, :cond_23

    invoke-interface {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;->doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_23
    return-object v1
.end method

.method private notifyMaskedObject()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getAllPaths()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setBezierMaskPath(Ljava/util/ArrayList;)V

    :cond_c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v0, :cond_18

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getAllPaths()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setBezierMaskPath(Ljava/util/ArrayList;)V

    :cond_18
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    return-void
.end method

.method private startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 5

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    const/4 v3, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v2, 0x5

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v3, 0x4

    goto :goto_7

    :cond_1c
    const/4 v3, 0x0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v3, 0x3

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private startNew(FF)V
    .registers 6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    const/4 v2, 0x7

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, p1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addPointLast(Landroid/graphics/PointF;)Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method


# virtual methods
.method public addAfterSelected()V
    .registers 3

    const/4 v1, 0x1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    const/4 v1, 0x0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public addFromStringArrayList(Ljava/util/ArrayList;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/os/Bundle;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_4b

    if-eqz p2, :cond_4b

    const/4 v9, 0x6

    if-eqz p3, :cond_4b

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidRect(Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-static {p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidRect(Landroid/graphics/RectF;)Z

    move-result v0

    const/4 v9, 0x6

    if-nez v0, :cond_16

    const/4 v9, 0x5

    goto :goto_4b

    :cond_16
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v1

    if-eqz p4, :cond_21

    const/4 v9, 0x4

    invoke-virtual {v1, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setStyleFromBundle(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    goto :goto_24

    :cond_21
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setStyleForMask()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    :goto_24
    iget p4, p2, Landroid/graphics/RectF;->left:F

    const/4 v9, 0x7

    neg-float v3, p4

    iget p4, p2, Landroid/graphics/RectF;->top:F

    neg-float v4, p4

    iget v5, p3, Landroid/graphics/RectF;->left:F

    iget v6, p3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p4

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float v7, p4, v0

    const/4 v9, 0x0

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result p3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    div-float v8, p3, p2

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dataFromStringArrayList(Ljava/util/ArrayList;FFFFFF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    :cond_4b
    :goto_4b
    return-void
.end method

.method public addNew()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    if-eqz v0, :cond_25

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-nez v0, :cond_10

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v1, 0x4

    if-nez v0, :cond_10

    goto :goto_25

    :cond_10
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v0

    const/4 v1, 0x3

    goto :goto_20

    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v0

    :goto_20
    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNewDefaultForMask(Landroid/graphics/RectF;)V

    goto :goto_2a

    :cond_25
    :goto_25
    const/4 v0, 0x3

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNewDefault(Z)V

    :goto_2a
    const/4 v1, 0x6

    return-void
.end method

.method public clearMe()V
    .registers 4

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v2, 0x4

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v2, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v0, 0x2

    const/4 v0, 0x0

    const/4 v2, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v1, :cond_1b

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->restoreRotations()V

    :cond_1b
    const/4 v2, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v1, :cond_24

    const/4 v2, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->restoreRotations()V

    :cond_24
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v2, 0x3

    if-eqz v1, :cond_30

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unhideTemp()V

    :cond_30
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v2, 0x7

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/PointF;->set(FF)V

    const/4 v2, 0x0

    return-void
.end method

.method public closeSelected()V
    .registers 3

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$5;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    const/4 v1, 0x2

    return-void
.end method

.method public commitTransform(Z)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v2, 0x4

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->commitTransforms(Z)V

    goto :goto_6

    :cond_17
    const/4 v2, 0x2

    return-void
.end method

.method public copySelected()V
    .registers 5

    const/4 v3, 0x0

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    const/4 v3, 0x6

    if-nez v0, :cond_9

    return-void

    :cond_9
    const/high16 v1, 0x40000000    # 2.0f

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    const/4 v3, 0x3

    mul-float v2, v2, v1

    invoke-virtual {v0, p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->copy(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;F)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    const/4 v3, 0x4

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v3, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method

.method public defaultOnSelected()V
    .registers 3

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;

    const/4 v1, 0x1

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v1, 0x2

    return-void
.end method

.method public divideNext()V
    .registers 3

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$4;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v1, 0x2

    return-void
.end method

.method getAllPaths()Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x7

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_13
    const/4 v3, 0x3

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x3

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getPath()Landroid/graphics/Path;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13

    :cond_2b
    const/4 v3, 0x7

    return-object v0
.end method

.method public getBitmapFromBezierPanel(I)Landroid/graphics/Bitmap;
    .registers 8

    new-instance v0, Landroid/graphics/Rect;

    const/4 v5, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result v1

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getHeight()I

    move-result v2

    const/4 v5, 0x2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/4 v5, 0x4

    mul-int v1, v1, p1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    const/4 v5, 0x2

    mul-int v2, v2, p1

    const/4 v5, 0x0

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v5, 0x4

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v5, 0x2

    int-to-float p1, p1

    invoke-virtual {v2, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    const/4 v5, 0x1

    iget p1, v0, Landroid/graphics/Rect;->left:I

    mul-int/lit8 p1, p1, -0x1

    int-to-float p1, p1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    mul-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 p1, 0x1

    const/4 v5, 0x2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->toggleRenderMode(Z)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->toggleRenderMode(Z)V

    return-object v1
.end method

.method public initiate()V
    .registers 4

    const/4 v0, 0x5

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    const/4 v2, 0x3

    invoke-virtual {v1, v0, v0}, Landroid/graphics/PointF;->set(FF)V

    const/4 v0, 0x4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    const/4 v2, 0x0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public initiateMaskMode(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 11

    if-nez p1, :cond_6

    const/4 v7, 0x2

    if-nez p2, :cond_6

    return-void

    :cond_6
    const/4 v0, 0x0

    const/4 v7, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/PointF;->set(FF)V

    const/4 v0, 0x0

    const/4 v7, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v7, 0x3

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x1

    if-eqz p2, :cond_40

    invoke-virtual {p2, v0, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRotations(ZZZ)V

    iget v3, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    const/4 v7, 0x6

    int-to-float v3, v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    const/4 v7, 0x3

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v4

    iget v5, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v5, v5, v1

    const/4 v7, 0x6

    add-float/2addr v4, v5

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v5

    iget v6, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v6, v6, v1

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/PointF;->set(FF)V

    :cond_40
    if-eqz p1, :cond_69

    const/4 v7, 0x2

    invoke-virtual {p1, v0, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisableRotations(ZZZ)V

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    int-to-float v3, v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v4

    const/4 v7, 0x5

    iget v5, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v5, v5

    mul-float v5, v5, v1

    const/4 v7, 0x6

    add-float/2addr v4, v5

    const/4 v7, 0x5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v5

    iget v6, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v6, v6

    mul-float v6, v6, v1

    const/4 v7, 0x2

    add-float/2addr v5, v6

    const/4 v7, 0x6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/PointF;->set(FF)V

    :cond_69
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v7, 0x1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v7, 0x4

    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    if-eqz p2, :cond_79

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v1

    const/4 v7, 0x2

    goto :goto_7d

    :cond_79
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v1

    :goto_7d
    const/4 v7, 0x0

    if-eqz p2, :cond_84

    const/4 v7, 0x0

    iget-object p1, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    goto :goto_87

    :cond_84
    const/4 v7, 0x0

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    :goto_87
    if-eqz p1, :cond_d5

    const-string p2, "BcR2"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v7, 0x2

    if-eqz v2, :cond_d5

    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result v2

    const/4 v3, 0x2

    const/4 v7, 0x6

    if-ge v2, v3, :cond_9b

    goto :goto_d5

    :cond_9b
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v7, 0x6

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_ac
    :goto_ac
    const/4 v7, 0x6

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x7

    check-cast v4, Ljava/lang/String;

    const/4 v7, 0x3

    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v7, 0x0

    if-nez v5, :cond_ac

    const/4 v7, 0x7

    const-string v5, "st"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_ac

    const/4 v7, 0x5

    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v2, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->addFromStringArrayList(Ljava/util/ArrayList;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/os/Bundle;)V

    goto :goto_ac

    :cond_d5
    :goto_d5
    const/4 v7, 0x0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNewDefaultForMask(Landroid/graphics/RectF;)V

    :cond_d9
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_ec

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_ec
    return-void
.end method

.method public isCurrBezierClosed()Z
    .registers 3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    if-eqz v0, :cond_f

    const/4 v1, 0x3

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v1, 0x7

    if-eqz v0, :cond_f

    const/4 v0, 0x2

    const/4 v0, 0x1

    goto :goto_11

    :cond_f
    const/4 v1, 0x2

    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method public notifySelectionChanged()V
    .registers 5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    if-eqz v1, :cond_15

    const/4 v3, 0x6

    if-eqz v0, :cond_15

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v3, 0x2

    invoke-interface {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->selectionChanged(I)V

    :cond_15
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1b

    const/4 v7, 0x0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    :cond_1b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_21
    :goto_21
    const/4 v7, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v7, 0x1

    if-eqz v2, :cond_63

    const/4 v7, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v7, 0x1

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->drawPath(Landroid/graphics/Canvas;)V

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    const/4 v7, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_4d

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v7, 0x2

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v7, 0x0

    if-ne v3, v6, :cond_46

    const/4 v7, 0x2

    const/4 v3, 0x1

    goto :goto_48

    :cond_46
    const/4 v3, 0x0

    const/4 v3, 0x0

    :goto_48
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v2, p1, v3, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->drawPathPoints(Landroid/graphics/Canvas;ZZF)V

    :cond_4d
    const/4 v7, 0x5

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    if-nez v3, :cond_21

    const/4 v7, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v7, 0x2

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne v3, v6, :cond_5b

    const/4 v5, 0x1

    :cond_5b
    const/4 v7, 0x0

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v2, p1, v5, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->drawPathPoints(Landroid/graphics/Canvas;ZZF)V

    const/4 v7, 0x3

    goto :goto_21

    :cond_63
    const/4 v7, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_6d

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_6d
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v7, 0x5

    const/4 v1, 0x2

    const/4 v7, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    const/4 v7, 0x6

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->isMotionMove:Z

    const/4 v7, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    const/4 v7, 0x2

    const/4 v3, 0x0

    cmpl-float v4, v0, v3

    if-eqz v4, :cond_35

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    const/high16 v6, -0x40800000    # -1.0f

    mul-float v0, v0, v6

    invoke-static {v4, v5, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v7, 0x1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    :cond_35
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_49

    invoke-direct {p0, v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNew(FF)V

    :cond_49
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v5

    if-nez v5, :cond_51

    const/4 v7, 0x7

    return v2

    :cond_51
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v7, 0x4

    if-eqz p1, :cond_95

    if-eq p1, v2, :cond_7c

    if-eq p1, v1, :cond_62

    const/4 v7, 0x0

    const/4 v0, 0x3

    if-eq p1, v0, :cond_7c

    goto/16 :goto_10c

    :cond_62
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    sub-float p1, v0, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dx:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    sub-float p1, v4, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dy:F

    const/4 v7, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dx:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dy:F

    invoke-virtual {v5, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dragCurrent(FF)V

    goto/16 :goto_10c

    :cond_7c
    const/4 v7, 0x7

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setX(F)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setY(F)V

    const/4 v7, 0x3

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->resetDragTarget()V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    if-eqz p1, :cond_10c

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifyMaskedObject()V

    const/4 v7, 0x3

    goto :goto_10c

    :cond_95
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v7, 0x0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne p1, v1, :cond_d6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a2
    const/4 v7, 0x5

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v7, 0x1

    if-eqz v1, :cond_d0

    const/4 v7, 0x1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v7, 0x7

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v7, 0x7

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v1, v0, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectPoint(FFF)Z

    move-result v6

    if-eqz v6, :cond_a2

    if-eq v1, v5, :cond_a2

    const/4 v7, 0x6

    const/4 p1, 0x0

    iput-object p1, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    const/4 v7, 0x4

    if-eqz p1, :cond_d1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-interface {p1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->selectionChanged(I)V

    goto :goto_d1

    :cond_d0
    move-object v1, v5

    :cond_d1
    :goto_d1
    const/4 v7, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragWhole()V

    goto :goto_103

    :cond_d6
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne p1, v1, :cond_eb

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v5, v0, v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectPoint(FFF)Z

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    const/4 v7, 0x5

    invoke-virtual {v5, v0, v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragTarget(FFF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    goto :goto_103

    :cond_eb
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, v0, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v5, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addPointLast(Landroid/graphics/PointF;)Z

    move-result p1

    if-eqz p1, :cond_fb

    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    goto :goto_fe

    :cond_fb
    invoke-direct {p0, v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNew(FF)V

    :goto_fe
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v5, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragTarget(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;)V

    :goto_103
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dx:F

    const/4 v7, 0x4

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dy:F

    :cond_10c
    :goto_10c
    return v2
.end method

.method public openSelected()V
    .registers 3

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$6;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    const/4 v1, 0x3

    return-void
.end method

.method public pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->isMotionMove:Z

    const/4 v0, 0x7

    if-eqz p1, :cond_e

    const/4 p1, 0x1

    const/4 v0, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    const/4 v0, 0x5

    goto :goto_11

    :cond_e
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifyMaskedObject()V

    :goto_11
    const/4 v0, 0x4

    return-void
.end method

.method public pathsToBundle(Z)Landroid/os/Bundle;
    .registers 10

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    if-eqz v0, :cond_66

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v7, 0x2

    if-eqz v0, :cond_d

    goto :goto_66

    :cond_d
    new-instance v0, Landroid/os/Bundle;

    const/4 v7, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v7, 0x7

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_21
    const/4 v7, 0x0

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v7, 0x2

    if-eqz v3, :cond_65

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    const/4 v7, 0x3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3, v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addToArrayList(Ljava/util/ArrayList;Z)V

    if-eqz p1, :cond_58

    new-instance v5, Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "st"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->styleToBundle()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_58
    add-int/lit8 v3, v1, 0x1

    const/4 v7, 0x4

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x0

    invoke-virtual {v0, v1, v4}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    move v1, v3

    goto :goto_21

    :cond_65
    return-object v0

    :cond_66
    :goto_66
    const/4 p1, 0x1

    const/4 p1, 0x0

    return-object p1
.end method

.method public prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 3

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-void
.end method

.method public removeSelected()V
    .registers 5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    if-eqz v1, :cond_16

    const/4 v3, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getCount()I

    move-result v1

    const/4 v3, 0x3

    const/4 v2, 0x3

    if-ge v1, v2, :cond_16

    const/4 v3, 0x5

    return-void

    :cond_16
    const/4 v3, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    const/4 v2, 0x2

    const/4 v3, 0x6

    if-ge v1, v2, :cond_2c

    const/4 v3, 0x5

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v1

    const/4 v3, 0x1

    if-lt v1, v2, :cond_5a

    :cond_2c
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->removeSelected()Z

    move-result v1

    if-nez v1, :cond_5a

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v3, 0x6

    if-nez v0, :cond_54

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x4

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_54
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    :cond_5a
    return-void
.end method

.method public removeSelectedBezier()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    const/4 v3, 0x4

    if-ge v0, v1, :cond_b

    return-void

    :cond_b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v1

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v3, 0x5

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4b

    add-int/lit8 v1, v0, -0x1

    if-ltz v1, :cond_20

    const/4 v3, 0x7

    goto :goto_31

    :cond_20
    const/4 v3, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v3, 0x2

    add-int/lit8 v2, v0, 0x1

    const/4 v3, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    :goto_31
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v3, 0x5

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x6

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v3, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    const/4 v3, 0x0

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifyMaskedObject()V

    :cond_4b
    return-void
.end method

.method public removeSelectedPoint()V
    .registers 2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->removeSelected()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    return-void
.end method

.method reportActionability()V
    .registers 10

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    if-eqz v1, :cond_35

    if-nez v0, :cond_b

    goto :goto_35

    :cond_b
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getCount()I

    move-result v2

    const/4 v8, 0x3

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v8, 0x0

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x5

    const/4 v5, 0x1

    const/4 v8, 0x5

    const/4 v6, 0x0

    const/4 v8, 0x3

    if-ne v3, v4, :cond_22

    const/4 v3, 0x2

    const/4 v3, 0x1

    const/4 v8, 0x4

    goto :goto_24

    :cond_22
    const/4 v8, 0x2

    const/4 v3, 0x0

    :goto_24
    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v8, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v8, 0x2

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne v4, v7, :cond_30

    const/4 v8, 0x6

    goto :goto_32

    :cond_30
    const/4 v5, 0x6

    const/4 v5, 0x0

    :goto_32
    invoke-interface {v1, v2, v3, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->pathChanged(IZZZ)V

    :cond_35
    :goto_35
    return-void
.end method

.method public restoreOptions()V
    .registers 2

    const/4 v0, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->clearMe()V

    return-void
.end method

.method public rotateBezier(I)V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public scaleBezier(I)V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    const/4 v3, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    if-eq v1, p1, :cond_19

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_6

    :cond_19
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    goto :goto_6

    :cond_1d
    return-void
.end method

.method public selectNextBezier()V
    .registers 6

    const/4 v0, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_3
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x4

    sub-int/2addr v2, v3

    const/4 v4, 0x3

    if-ge v1, v2, :cond_42

    const/4 v4, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v4, 0x5

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x1

    if-eqz v2, :cond_3e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x4

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v2, 0x0

    const/4 v4, 0x0

    iput-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v4, 0x5

    add-int/2addr v1, v3

    const/4 v4, 0x3

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x4

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    const/4 v4, 0x0

    const/4 v0, 0x1

    goto :goto_42

    :cond_3e
    const/4 v4, 0x0

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_42
    :goto_42
    const/4 v4, 0x1

    if-eqz v0, :cond_48

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    :cond_48
    return-void
.end method

.method public selectPrevBezier()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v4, 0x2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x1

    const/4 v1, 0x1

    const/4 v4, 0x5

    sub-int/2addr v0, v1

    :goto_b
    if-lez v0, :cond_3f

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v4, 0x1

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v4, 0x0

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x2

    if-eqz v2, :cond_3c

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x4

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v4, 0x4

    const/4 v3, 0x0

    iput-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    const/4 v4, 0x0

    sub-int/2addr v0, v1

    const/4 v4, 0x3

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x6

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    const/4 v4, 0x6

    goto :goto_40

    :cond_3c
    add-int/lit8 v0, v0, -0x1

    goto :goto_b

    :cond_3f
    const/4 v1, 0x0

    :goto_40
    if-eqz v1, :cond_45

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    :cond_45
    return-void
.end method

.method public setCurrMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v0, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method

.method public setFill(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v1, 0x1

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setFillOpacity(I)V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v1, 0x2

    return-void
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    return-void
.end method

.method public setStroke(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v1, 0x5

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v1, 0x1

    return-void
.end method

.method public setStrokeCap(Landroid/graphics/Paint$Cap;)V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;Landroid/graphics/Paint$Cap;)V

    const/4 v1, 0x5

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setStrokeOpacity(I)V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    const/4 v1, 0x0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setStrokeWidth(I)V
    .registers 4

    const/4 v1, 0x4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public startNewDefault(Z)V
    .registers 12

    const/4 v0, 0x0

    if-eqz p1, :cond_b0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v9, 0x6

    if-eqz p1, :cond_b0

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    const/4 v9, 0x6

    if-eqz p1, :cond_b0

    new-instance p1, Landroid/graphics/RectF;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    int-to-float v1, v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    const/4 v9, 0x6

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {p1, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v9, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v9, 0x1

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    const/4 v9, 0x7

    if-eqz v1, :cond_b0

    const-string v2, "2RcB"

    const-string v2, "BcR2"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v9, 0x7

    if-eqz v3, :cond_b0

    invoke-virtual {v1}, Landroid/os/Bundle;->size()I

    move-result v3

    const/4 v9, 0x6

    const/4 v4, 0x2

    if-lt v3, v4, :cond_b0

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v9, 0x6

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v4

    const/4 v9, 0x5

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_50
    :goto_50
    const/4 v9, 0x7

    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const/4 v9, 0x4

    check-cast v5, Ljava/lang/String;

    const/4 v9, 0x0

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    const/4 v9, 0x4

    if-nez v6, :cond_50

    const-string v6, "st"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_50

    const/4 v9, 0x0

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    const/4 v9, 0x0

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    const/4 v9, 0x6

    invoke-virtual {p0, v7, v3, p1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->addFromStringArrayList(Ljava/util/ArrayList;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/os/Bundle;)V

    goto :goto_50

    :cond_8c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_9f
    const/4 v9, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    const/4 v9, 0x5

    if-eqz p1, :cond_ab

    const/4 v9, 0x5

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->updateMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V

    :cond_ab
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    const/4 v9, 0x0

    return-void

    :cond_b0
    const/4 v9, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result p1

    const/4 v9, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getHeight()I

    move-result v1

    new-instance v2, Landroid/graphics/PointF;

    int-to-float p1, p1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v4, p1, v3

    const/4 v9, 0x4

    int-to-float v1, v1

    mul-float v1, v1, v3

    invoke-direct {v2, v4, v1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v9, 0x1

    const/4 v1, 0x0

    const/4 v3, 0x3

    const/4 v3, 0x0

    :goto_cc
    const/4 v9, 0x4

    add-int/lit8 v4, v1, 0x1

    const/4 v9, 0x2

    const/16 v5, 0x64

    const/4 v9, 0x0

    if-ge v1, v5, :cond_11a

    if-nez v3, :cond_11a

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_dd
    const/4 v9, 0x3

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_114

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v3, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->isStillDefault(Landroid/graphics/PointF;F)Z

    move-result v3

    if-eqz v3, :cond_dd

    iget v1, v2, Landroid/graphics/PointF;->x:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    const/4 v9, 0x1

    add-float/2addr v1, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result v3

    const/4 v9, 0x7

    int-to-float v3, v3

    const/4 v9, 0x1

    rem-float/2addr v1, v3

    iget v3, v2, Landroid/graphics/PointF;->y:F

    const/high16 v5, 0x40400000    # 3.0f

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    mul-float v6, v6, v5

    add-float/2addr v3, v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getHeight()I

    move-result v5

    int-to-float v5, v5

    rem-float/2addr v3, v5

    const/4 v9, 0x6

    invoke-virtual {v2, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    const/4 v9, 0x7

    const/4 v3, 0x0

    goto :goto_117

    :cond_114
    const/4 v1, 0x1

    const/4 v9, 0x6

    const/4 v3, 0x1

    :goto_117
    move v1, v4

    const/4 v9, 0x2

    goto :goto_cc

    :cond_11a
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    invoke-virtual {v0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->doDefaultPreset(Landroid/graphics/PointF;F)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method

.method public startNewDefaultForMask(Landroid/graphics/RectF;)V
    .registers 7

    const/4 v4, 0x1

    if-nez p1, :cond_4

    return-void

    :cond_4
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setStyleForMask()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    int-to-float v2, v2

    const/4 v4, 0x4

    mul-float v1, v1, v2

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->doDefaultPresetMask(Landroid/graphics/RectF;F)V

    const/4 v4, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    const/4 v4, 0x2

    return-void
.end method

.method public toggleRenderMode(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    const/4 v0, 0x7

    return-void
.end method

.method public zoomChanged(F)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    const/4 v0, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$1)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->initiate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v2, 0x1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNewDefault(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass10 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$10)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setStrokeOpacity(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$opacity:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;->val$opacity:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;->val$opacity:I

    const/4 v1, 0x1

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    const/4 v1, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v1, 0x3

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    const/4 v1, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass11 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$11)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setStroke(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$color:I

.field final synthetic val$gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$type:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$color:I

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$type:I

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne v0, v1, :cond_13

    const/4 v2, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$color:I

    const/4 v2, 0x1

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    goto :goto_17

    :cond_13
    const/16 v0, 0xff

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    :goto_17
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$color:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_color(I)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v2, 0x7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object p1

    const/4 v2, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->val$type:I

    const/4 v2, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_type(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass12 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$12)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setStrokeCap(Landroid/graphics/Paint$Cap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$cap:Landroid/graphics/Paint$Cap;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;Landroid/graphics/Paint$Cap;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;->val$cap:Landroid/graphics/Paint$Cap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;->val$cap:Landroid/graphics/Paint$Cap;

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_cap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass13 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$13)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->scaleBezier(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$factor:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;->val$factor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;->val$factor:I

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->scale(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass14 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$14)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->rotateBezier(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$angle:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;->val$angle:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;->val$angle:I

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->rotate(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$2)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->addAfterSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addPointAfterSelected()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$3)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOnSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 7

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v1, v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v4, 0x7

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getHeight()I

    move-result v3

    const/4 v4, 0x1

    int-to-float v3, v3

    const/4 v4, 0x0

    mul-float v3, v3, v2

    invoke-direct {v0, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->doDefaultPreset(Landroid/graphics/PointF;F)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$4)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->divideNext()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addPointAfterSelected()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$5)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->closeSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->close(Z)V

    const/4 v1, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$6)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->openSelected()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->close(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass7 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$7)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setFillOpacity(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$opacity:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;->val$opacity:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;->val$opacity:I

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    const/4 v1, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass8 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$8)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setFill(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$color:I

.field final synthetic val$gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$type:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$color:I

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$type:I

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne v0, v1, :cond_12

    const/4 v2, 0x1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$color:I

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    goto :goto_16

    :cond_12
    const/16 v0, 0xff

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    :goto_16
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v0

    const/4 v2, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$color:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_color(I)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v0

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object p1

    const/4 v2, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->val$type:I

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_type(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.AnonymousClass9 (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$9)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setStrokeWidth(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field final synthetic val$width:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;->val$width:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v0

    const/4 v2, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;->val$width:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_width(I)V

    const/4 v0, 0x1

    const/4 v2, 0x0

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    const/4 v2, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.BezierMode (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$BezierMode)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BezierMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

.field public static final enum addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

.field public static final enum dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

.field public static final enum moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v1, 0x0

    const-string v2, "addP"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v2, 0x1

    const-string v3, "dragP"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v3, 0x2

    const-string v4, "moveB"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    aput-object v4, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    aput-object v1, v0, v3

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v1, 0x6

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v1, 0x2

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x4

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$OnBezierPanelAction)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnBezierPanelAction"
.end annotation


# virtual methods
.method public abstract pathChanged(IZZZ)V
.end method

.method public abstract selectionChanged(I)V
.end method

.method public abstract updateMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.SelectedBezierAction (com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel$SelectedBezierAction)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "SelectedBezierAction"
.end annotation


# virtual methods
.method public abstract doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
.end method
