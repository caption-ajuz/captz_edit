###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreator (com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreator)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;
.super Landroid/view/View;


# instance fields
.field HandlesActive:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field alpha:I

.field bounds:Landroid/graphics/RectF;

.field public changedGeometry:Z

.field currentlyDraggedPoint:Landroid/graphics/PointF;

.field dX:F

.field dY:F

.field public editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field private fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

.field private isRendering:Z

.field minDim:I

.field pnt:Landroid/graphics/Paint;

.field pntHandles:Landroid/graphics/Paint;

.field previousX:F

.field previousY:F

.field shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

.field shapePaint:Landroid/graphics/Paint;

.field strokePaint:Landroid/graphics/Paint;

.field stroke_alpha:I

.field stroke_blur:I

.field touchRadius:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 10

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->touchRadius:I

    const/4 v0, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->minDim:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->isRendering:Z

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/16 v1, 0xff

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_alpha:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->alpha:I

    const/4 v1, 0x0

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousX:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousY:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dX:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dY:F

    const/4 v2, 0x1

    invoke-virtual {p0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setLayerType(ILandroid/graphics/Paint;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pnt:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pnt:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pnt:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/DashPathEffect;

    const/4 v4, 0x2

    new-array v5, v4, [F

    const/16 v6, 0xa

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v7

    int-to-float v7, v7

    aput v7, v5, v0

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    int-to-float v0, v0

    aput v0, v5, v2

    invoke-direct {v3, v5, v1}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pnt:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pnt:Landroid/graphics/Paint;

    const v0, -0xbbbbbc

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pnt:Landroid/graphics/Paint;

    const/16 v1, 0xc8

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pntHandles:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pntHandles:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapePaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->restoreStyles()V

    return-void
.end method

.method private updateAvailableHandlesPos()V
    .registers 7

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    if-nez v0, :cond_8

    const/4 v5, 0x7

    return-void

    :cond_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v5, 0x7

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H0:Z

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    const/4 v5, 0x3

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_1H:Z

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    if-eqz v0, :cond_3a

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v3, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v5, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    const/4 v5, 0x1

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H1:Z

    if-eqz v0, :cond_4f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x7

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v5, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    const/4 v5, 0x1

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_0H:Z

    const/4 v5, 0x2

    if-eqz v0, :cond_65

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v2, v1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_65
    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_00:Z

    if-eqz v0, :cond_79

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    const/4 v5, 0x0

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_79
    const/4 v5, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v5, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_10:Z

    const/4 v5, 0x6

    if-eqz v0, :cond_8f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v3, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x2

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8f
    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_11:Z

    if-eqz v0, :cond_a2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a2
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v5, 0x2

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_01:Z

    if-eqz v0, :cond_b6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    const/4 v5, 0x3

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b6
    return-void
.end method


# virtual methods
.method public clearMe()V
    .registers 4

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unhideTemp()V

    :cond_c
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-void
.end method

.method dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 7

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x3

    iget v2, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float v0, v0, v1

    iget v1, p1, Landroid/graphics/PointF;->y:F

    iget v2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    const/4 v3, 0x2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    const/4 v3, 0x1

    mul-float v1, v1, p1

    add-float/2addr v0, v1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    const/4 v3, 0x2

    double-to-float p1, p1

    return p1
.end method

.method drawAvailableHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    const/4 v5, 0x4

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    const/4 v5, 0x6

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v5, 0x0

    check-cast v1, Landroid/graphics/PointF;

    const/4 v5, 0x1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->getAbsolutePoint(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v2

    const/4 v5, 0x4

    iget v3, v1, Landroid/graphics/PointF;->x:F

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x2

    cmpl-float v3, v3, v4

    if-eqz v3, :cond_2e

    const/4 v5, 0x6

    iget v1, v1, Landroid/graphics/PointF;->y:F

    cmpl-float v1, v1, v4

    const/4 v5, 0x7

    if-eqz v1, :cond_2e

    const/4 v1, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v1, 0x0

    :goto_2f
    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->touchRadius:I

    if-eqz v1, :cond_3c

    const/4 v5, 0x5

    const/4 v1, 0x2

    const/4 v5, 0x2

    goto :goto_3d

    :cond_3c
    const/4 v1, 0x3

    :goto_3d
    div-int/2addr v4, v1

    const/4 v5, 0x0

    int-to-float v1, v4

    const/4 v5, 0x7

    invoke-virtual {p1, v3, v2, v1, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_7

    :cond_45
    const/4 v5, 0x3

    return-void
.end method

.method drawShape(Landroid/graphics/Canvas;)V
    .registers 10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    if-eqz v0, :cond_ef

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-nez v1, :cond_b

    const/4 v7, 0x6

    goto/16 :goto_ef

    :cond_b
    const/4 v7, 0x2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->getPath(Landroid/graphics/RectF;)Landroid/graphics/Path;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v7, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v1

    const/high16 v2, -0x1000000

    const/4 v7, 0x7

    const/4 v3, 0x0

    if-eqz v1, :cond_a1

    const/4 v7, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->applyCapOnPaint(Landroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    const/4 v7, 0x4

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    const/4 v7, 0x5

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v7, 0x3

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v1

    sget v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne v1, v4, :cond_59

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    const/4 v7, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v7, 0x3

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v4

    const/4 v7, 0x1

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_7f

    :cond_59
    const/4 v7, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v7, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v1

    const/4 v7, 0x2

    sget v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v1, v4, :cond_7f

    const/4 v7, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    const/4 v7, 0x2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v4

    const/4 v7, 0x6

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_7f
    :goto_7f
    const/4 v7, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_alpha:I

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    if-eqz v4, :cond_96

    new-instance v5, Landroid/graphics/BlurMaskFilter;

    int-to-float v4, v4

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v5, v4, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    goto :goto_97

    :cond_96
    move-object v5, v3

    :goto_97
    const/4 v7, 0x5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->strokePaint:Landroid/graphics/Paint;

    const/4 v7, 0x5

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_a1
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v1

    sget v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne v1, v4, :cond_bf

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapePaint:Landroid/graphics/Paint;

    const/4 v7, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v2

    const/4 v7, 0x2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v7, 0x5

    goto :goto_e2

    :cond_bf
    const/4 v7, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v1

    sget v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v1, v3, :cond_e2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapePaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v7, 0x6

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v3

    const/4 v7, 0x6

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapePaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    :cond_e2
    :goto_e2
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapePaint:Landroid/graphics/Paint;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->alpha:I

    const/4 v7, 0x5

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_ef
    :goto_ef
    return-void
.end method

.method public fromBundle(Landroid/os/Bundle;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    :cond_3
    :try_start_3
    const-string v0, "Bbs2mpJf"

    const-string v0, "mfp2JbFB"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    move-result-object v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_10} :catch_12

    const/4 v3, 0x1

    goto :goto_14

    :catch_12
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    :goto_14
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;ZZ)V

    const-string v0, "SnvmxC1"

    const-string v0, "vCScn1x"

    const/4 v3, 0x7

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v3, 0x4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->absolutePortionF(Landroid/graphics/RectF;II)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v3, 0x1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v3, 0x6

    const-string v1, "nodmorPCt"

    const-string v1, "mrdCt2Pon"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fromBundle(Landroid/os/Bundle;)V

    const/16 v0, 0xff

    const/4 v3, 0x3

    const-string v1, "3GsP"

    const/4 v3, 0x6

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->alpha:I

    const-string v1, "3eJWab"

    const-string v1, "3JaWTe"

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_alpha:I

    const-string v0, "UTRQ"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const-string v1, "2Xskb7"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    const/4 v3, 0x6

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method getAbsolutePoint(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .registers 6

    new-instance v0, Landroid/graphics/PointF;

    const/4 v3, 0x6

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float v1, v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v3, 0x0

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float p1, p1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x1

    add-float/2addr p1, v2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public getBoundingBox()Landroid/graphics/Rect;
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_7

    const/4 v6, 0x6

    const/4 v0, 0x0

    return-object v0

    :cond_7
    new-instance v1, Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    const/4 v6, 0x3

    double-to-int v0, v2

    const/4 v6, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v6, 0x6

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/4 v6, 0x6

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v6, 0x0

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, v4

    const/4 v6, 0x5

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    const/4 v6, 0x3

    double-to-int v4, v4

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    const/4 v6, 0x2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    add-int/2addr v0, v2

    add-int/lit8 v0, v0, 0x1

    mul-int/lit8 v0, v0, -0x1

    const/4 v6, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v6, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v2

    const/4 v6, 0x7

    div-int/lit8 v2, v2, 0x2

    const/4 v6, 0x5

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    add-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x1

    mul-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Rect;->inset(II)V

    return-object v1
.end method

.method public init()V
    .registers 5

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setVisibility(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v1, :cond_16

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeDataBundle:Landroid/os/Bundle;

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeDataBundle:Landroid/os/Bundle;

    const/4 v3, 0x7

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fromBundle(Landroid/os/Bundle;)V

    const/4 v3, 0x5

    goto :goto_1d

    :cond_16
    const/4 v3, 0x7

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;ZZ)V

    :goto_1d
    const/4 v3, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->changedGeometry:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v2, 0x7

    if-eqz v0, :cond_1d

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->drawShape(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->isRendering:Z

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->pntHandles:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->drawAvailableHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    :cond_1d
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    const/4 v7, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/4 v1, 0x1

    if-eqz v0, :cond_1c1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    if-eqz v0, :cond_1c1

    const/4 v7, 0x3

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v7, 0x4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    const/4 v7, 0x6

    const/4 v3, 0x0

    if-eqz v2, :cond_1aa

    if-eq v2, v1, :cond_19f

    const/4 v0, 0x2

    if-eq v2, v0, :cond_2a

    const/4 v7, 0x5

    goto/16 :goto_1c1

    :cond_2a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v7, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousX:F

    const/4 v7, 0x7

    sub-float/2addr v0, v2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    const/4 v7, 0x6

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousY:F

    sub-float/2addr v0, v2

    const/4 v7, 0x4

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dY:F

    const/4 v7, 0x7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousX:F

    const/4 v7, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousY:F

    const/4 v7, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    const/high16 v2, 0x3f000000    # 0.5f

    if-eqz v0, :cond_15f

    const/4 v7, 0x7

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->changedGeometry:Z

    iget v0, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x2

    const/4 v4, 0x0

    const/4 v7, 0x7

    cmpl-float v0, v0, v3

    if-nez v0, :cond_64

    const/4 v7, 0x1

    const/4 v0, 0x1

    goto :goto_65

    :cond_64
    const/4 v0, 0x0

    :goto_65
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    const/4 v7, 0x7

    iget v5, v5, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x1

    cmpl-float v3, v5, v3

    const/4 v7, 0x4

    if-nez v3, :cond_73

    const/4 v3, 0x1

    const/4 v7, 0x1

    goto :goto_74

    :cond_73
    const/4 v3, 0x0

    :goto_74
    const/4 v7, 0x4

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result v5

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v6, p1, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result p1

    const/4 v7, 0x5

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->minDim:I

    int-to-float v4, v4

    if-eqz v0, :cond_98

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v7, 0x5

    iget v6, v6, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x4

    sub-float/2addr v6, v5

    goto :goto_9f

    :cond_98
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v7, 0x7

    iget v6, v6, Landroid/graphics/RectF;->left:F

    sub-float v6, v5, v6

    :goto_9f
    const/4 v7, 0x6

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/4 v7, 0x0

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->minDim:I

    int-to-float v5, v5

    const/4 v7, 0x0

    if-eqz v3, :cond_b4

    const/4 v7, 0x5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v7, 0x1

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, p1

    const/4 v7, 0x1

    goto :goto_ba

    :cond_b4
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    sub-float v6, p1, v6

    :goto_ba
    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v7, 0x3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    cmpl-float v5, v5, v2

    const/4 v7, 0x3

    if-nez v5, :cond_e3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v3, :cond_d1

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v7, 0x0

    sub-float/2addr v2, p1

    goto :goto_d3

    :cond_d1
    iget v2, v0, Landroid/graphics/RectF;->top:F

    :goto_d3
    iput v2, v0, Landroid/graphics/RectF;->top:F

    const/4 v7, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v3, :cond_dd

    iget p1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_e0

    :cond_dd
    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr p1, v2

    :goto_e0
    iput p1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_15b

    :cond_e3
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x4

    cmpl-float v2, v5, v2

    if-nez v2, :cond_10a

    const/4 v7, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_f6

    const/4 v7, 0x5

    iget v2, p1, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x6

    goto :goto_fa

    :cond_f6
    iget v2, p1, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x4

    add-float/2addr v2, v4

    :goto_fa
    iput v2, p1, Landroid/graphics/RectF;->right:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_105

    const/4 v7, 0x6

    iget v0, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v4

    goto :goto_107

    :cond_105
    iget v0, p1, Landroid/graphics/RectF;->left:F

    :goto_107
    iput v0, p1, Landroid/graphics/RectF;->left:F

    goto :goto_15b

    :cond_10a
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v7, 0x7

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/4 v7, 0x5

    div-float/2addr v4, v2

    div-float/2addr p1, v5

    invoke-static {v4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    mul-float v2, v2, p1

    mul-float p1, p1, v5

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v7, 0x2

    if-eqz v0, :cond_12a

    iget v5, v4, Landroid/graphics/RectF;->right:F

    goto :goto_12d

    :cond_12a
    iget v5, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v2

    :goto_12d
    iput v5, v4, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v3, :cond_138

    const/4 v7, 0x1

    iget v5, v4, Landroid/graphics/RectF;->bottom:F

    const/4 v7, 0x2

    goto :goto_13b

    :cond_138
    iget v5, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, p1

    :goto_13b
    const/4 v7, 0x5

    iput v5, v4, Landroid/graphics/RectF;->bottom:F

    const/4 v7, 0x1

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_147

    iget v0, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v2

    goto :goto_149

    :cond_147
    iget v0, v4, Landroid/graphics/RectF;->left:F

    :goto_149
    const/4 v7, 0x2

    iput v0, v4, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    if-eqz v3, :cond_157

    const/4 v7, 0x2

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v7, 0x0

    sub-float/2addr v2, p1

    const/4 v7, 0x5

    goto :goto_159

    :cond_157
    iget v2, v0, Landroid/graphics/RectF;->top:F

    :goto_159
    iput v2, v0, Landroid/graphics/RectF;->top:F

    :goto_15b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    goto :goto_1c1

    :cond_15f
    const/4 v7, 0x2

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->changedGeometry:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dX:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dY:F

    invoke-virtual {p1, v0, v3}, Landroid/graphics/RectF;->offset(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v7, 0x0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v7, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v7, 0x2

    iget v3, v3, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/4 v7, 0x4

    mul-float v4, v4, v2

    const/4 v7, 0x1

    invoke-virtual {v0, v3, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FFZ)F

    move-result v0

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v7, 0x3

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    mul-float v5, v5, v2

    invoke-virtual {v3, v4, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FFZ)F

    move-result v2

    invoke-virtual {p1, v0, v2}, Landroid/graphics/RectF;->offsetTo(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    goto :goto_1c1

    :cond_19f
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v7, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    const/4 p1, 0x3

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    goto :goto_1c1

    :cond_1aa
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dY:F

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dX:F

    const/4 v7, 0x7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v7, 0x4

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v7, 0x6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->previousY:F

    const/4 v7, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->updateCurrentlyDraggedPoint(Landroid/graphics/PointF;)V

    :cond_1c1
    :goto_1c1
    return v1
.end method

.method public prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-void
.end method

.method restoreStyles()V
    .registers 5

    const/16 v0, 0xff

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->alpha:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_cap(Landroid/graphics/Paint$Cap;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_color(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_type(I)V

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_width(I)V

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_alpha:I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_color(I)V

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_type(I)V

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    if-eqz v0, :cond_4f

    iput v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    :cond_4f
    return-void
.end method

.method public setBorderRadius(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    if-eqz v0, :cond_a

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->postInvalidate()V

    :cond_a
    const/4 v1, 0x1

    return-void
.end method

.method public setFillColor(I)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_type(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, 0x1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_color(I)V

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public setFillGradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_type(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, 0x6

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public setIsRendering(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->isRendering:Z

    return-void
.end method

.method public setOpacity(I)V
    .registers 5

    const/4 v2, 0x2

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    const/4 v2, 0x5

    div-float/2addr p1, v0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    const/4 v2, 0x6

    double-to-int p1, v0

    const/4 v2, 0x7

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->alpha:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    const/4 v2, 0x2

    return-void
.end method

.method public setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;ZZ)V
    .registers 7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;Z)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v2, 0x3

    if-eqz p2, :cond_10

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->restoreStyles()V

    :cond_10
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->updateAvailableHandlesPos()V

    const/4 v2, 0x5

    if-eqz p3, :cond_1e

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->post(Ljava/lang/Runnable;)Z

    :cond_1e
    const/4 v2, 0x5

    return-void
.end method

.method public setStrokeCap(Landroid/graphics/Paint$Cap;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_cap(Landroid/graphics/Paint$Cap;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public setStroke_alpha(I)V
    .registers 5

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    const/4 v2, 0x7

    div-float/2addr p1, v0

    const/4 v2, 0x6

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    const/4 v2, 0x5

    double-to-int p1, v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_alpha:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public setStroke_blur(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    const/4 v0, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public setStroke_colorFill(I)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_type(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, 0x2

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_color(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public setStroke_gradientFill(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_type(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public setStroke_width(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_width(I)V

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 10

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v8, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    if-nez v1, :cond_b

    return-object v0

    :cond_b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "mrdCt2Pon"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v8, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->alpha:I

    const-string v2, "3GsP"

    const/4 v8, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_alpha:I

    const-string v2, "3JaWTe"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v8, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    const-string v2, "UTRQ"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v8, 0x3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    const/4 v8, 0x2

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    const/4 v8, 0x0

    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float v4, v4, v5

    int-to-float v1, v1

    div-float/2addr v4, v1

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    mul-float v6, v6, v5

    const/4 v8, 0x2

    int-to-float v2, v2

    div-float/2addr v6, v2

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->right:F

    mul-float v7, v7, v5

    div-float/2addr v7, v1

    const/4 v8, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v8, 0x6

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    mul-float v1, v1, v5

    div-float/2addr v1, v2

    invoke-direct {v3, v4, v6, v7, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v8, 0x4

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rectFToArr(Landroid/graphics/RectF;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v8, 0x0

    const-string v2, "S1Ccvxt"

    const-string v2, "vCScn1x"

    const/4 v8, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v8, 0x7

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->name()Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x5

    const-string v2, "mb2JfFpp"

    const-string v2, "mfp2JbFB"

    const/4 v8, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    const/4 v8, 0x6

    const-string v2, "7sckbX"

    const-string v2, "2Xskb7"

    const/4 v8, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v8, 0x1

    return-object v0
.end method

.method public updateControlsFromBundle(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 25

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v3, :cond_e3

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeDataBundle:Landroid/os/Bundle;

    if-eqz v3, :cond_e3

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    move-object v4, p1

    invoke-virtual {p1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->setCurrShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    invoke-virtual {p3, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->alpha:I

    mul-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    const/high16 v4, 0x437f0000    # 255.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    move-object v5, p5

    invoke-virtual {p5, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v3

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v6

    iget-object v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v7

    move-object/from16 v8, p6

    invoke-virtual {v8, v3, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setParamsQuietly(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_alpha:I

    mul-int/lit8 v3, v3, 0x64

    int-to-float v3, v3

    div-float/2addr v3, v4

    float-to-int v3, v3

    move-object/from16 v4, p10

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v3

    move-object/from16 v6, p8

    move-object/from16 v6, p8

    invoke-virtual {v6, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v3

    iget-object v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v7

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v8

    move-object/from16 v9, p11

    invoke-virtual {v9, v3, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setParamsQuietly(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_cap()Landroid/graphics/Paint$Cap;

    move-result-object v3

    sget-object v7, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    const/4 v8, 0x7

    const/4 v8, 0x0

    if-ne v3, v7, :cond_81

    const/4 v3, 0x2

    const/4 v3, 0x2

    move-object/from16 v3, p12

    const/4 v7, 0x5

    const/4 v7, 0x2

    goto :goto_96

    :cond_81
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->fillInfo:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_cap()Landroid/graphics/Paint$Cap;

    move-result-object v3

    sget-object v7, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    if-ne v3, v7, :cond_92

    const/4 v3, 0x4

    const/4 v3, 0x1

    move-object/from16 v3, p12

    const/4 v7, 0x0

    const/4 v7, 0x1

    goto :goto_96

    :cond_92
    move-object/from16 v3, p12

    const/4 v7, 0x1

    const/4 v7, 0x0

    :goto_96
    invoke-virtual {v3, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->stroke_blur:I

    move-object/from16 v7, p14

    invoke-virtual {v7, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result v3

    invoke-virtual {p2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result v3

    move-object v5, p4

    invoke-virtual {p4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    invoke-virtual/range {p8 .. p8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result v3

    move-object/from16 v5, p7

    move-object/from16 v5, p7

    invoke-virtual {v5, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    invoke-virtual/range {p10 .. p10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result v3

    move-object/from16 v4, p9

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    invoke-virtual/range {p14 .. p14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result v3

    move-object/from16 v4, p13

    move-object/from16 v4, p13

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    if-ne v3, v4, :cond_d7

    goto :goto_d9

    :cond_d7
    const/16 v8, 0x8

    :goto_d9
    invoke-virtual {p2, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setVisibility(I)V

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->getVisibility()I

    move-result v1

    invoke-virtual {p3, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setVisibility(I)V

    :cond_e3
    return-void
.end method

.method updateCurrentlyDraggedPoint(Landroid/graphics/PointF;)V
    .registers 7

    const/4 v0, 0x0

    const/4 v4, 0x6

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    const/4 v4, 0x7

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v4, 0x5

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    const/4 v4, 0x0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->getAbsolutePoint(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {p0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v2

    const/4 v4, 0x6

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->touchRadius:I

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_a

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->currentlyDraggedPoint:Landroid/graphics/PointF;

    :cond_2c
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreator.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreator$1)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;ZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const/4 v5, 0x3

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const/4 v5, 0x5

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->shapeObject:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->getWidth()I

    move-result v2

    const/4 v5, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const/4 v5, 0x0

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->getHeight()I

    move-result v3

    const/4 v5, 0x7

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->getInitialArea(IIZ)Landroid/graphics/RectF;

    move-result-object v1

    const/4 v5, 0x7

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->bounds:Landroid/graphics/RectF;

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->invalidate()V

    :cond_2b
    return-void
.end method
