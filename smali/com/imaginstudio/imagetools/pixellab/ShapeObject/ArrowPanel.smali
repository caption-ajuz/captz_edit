###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead7;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead6;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead5;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead4;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead3;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;
    }
.end annotation


# static fields
.field public static final defaultArrowMultiplier:I = 0x2

.field public static final defaultMiddleSize:I


# instance fields
.field PathBounds:Landroid/graphics/RectF;

.field beginArrowMultiplier:F

.field public changedGeometry:Z

.field dragged:Landroid/graphics/PointF;

.field dx:F

.field dy:F

.field public editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field end:Landroid/graphics/PointF;

.field endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

.field endArrowMultiplier:F

.field endPath:Landroid/graphics/Path;

.field farthest:Landroid/graphics/PointF;

.field public fillAlpha:I

.field public fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

.field handleRad:F

.field listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

.field middle:Landroid/graphics/PointF;

.field middlePath:Landroid/graphics/Path;

.field middleSize:F

.field needUpdateEnd:Z

.field needUpdateMiddle:Z

.field needUpdateStart:Z

.field origin:Landroid/graphics/PointF;

.field pntArrow:Landroid/graphics/Paint;

.field pntArrowStroke:Landroid/graphics/Paint;

.field pntHandles:Landroid/graphics/Paint;

.field pntHandlesStroke:Landroid/graphics/Paint;

.field prevX:F

.field prevY:F

.field renderMode:Z

.field start:Landroid/graphics/PointF;

.field startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

.field startPath:Landroid/graphics/Path;

.field public strokeAlpha:I

.field tmpPath:Landroid/graphics/Path;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    float-to-int v0, v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    sget p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    int-to-float p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/high16 p1, 0x40000000    # 2.0f

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const/4 p1, 0x6

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandles:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->origin:Landroid/graphics/PointF;

    new-instance v2, Landroid/graphics/PointF;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-direct {v2, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->farthest:Landroid/graphics/PointF;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    const/4 v2, 0x0

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    const/16 v2, 0x64

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    const/16 v2, 0x32

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setLayerType(ILandroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandles:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    const/16 v0, 0xa0

    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;IILjava/util/ArrayList;)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->updatePositions(IILjava/util/ArrayList;)V

    return-void
.end method

.method private drawPaths(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 5

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    const/4 v1, 0x5

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    const/4 v1, 0x2

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private getArrowHeadById(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    .registers 4

    :try_start_0
    const/4 v1, 0x0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_c} :catch_d

    return-object p1

    :catch_d
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    return-object p1
.end method

.method public static getArrowInstances()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    .registers 4

    const/4 v3, 0x2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    const/4 v3, 0x2

    array-length v0, v0

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v1, 0x5

    const/4 v1, 0x0

    :goto_9
    array-length v2, v0

    if-ge v1, v2, :cond_25

    :try_start_c
    const/4 v3, 0x6

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    const/4 v3, 0x0

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    aput-object v2, v0, v1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_1a} :catch_1b

    goto :goto_22

    :catch_1b
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    aput-object v2, v0, v1

    :goto_22
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_25
    const/4 v3, 0x1

    return-object v0
.end method

.method private getIdFromArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)I
    .registers 7

    const/4 v4, 0x3

    const/4 v0, 0x0

    const/4 v4, 0x2

    if-eqz p1, :cond_23

    const/4 v4, 0x7

    const/4 v1, 0x0

    :goto_7
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    const/4 v4, 0x1

    array-length v2, v2

    const/4 v4, 0x4

    if-ge v1, v2, :cond_23

    const/4 v4, 0x6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    const/4 v4, 0x0

    return v1

    :cond_1f
    const/4 v4, 0x7

    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_23
    return v0
.end method

.method private getPositions(II)Ljava/util/ArrayList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    const/4 v4, 0x6

    new-array v1, v1, [Ljava/lang/String;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v4, 0x6

    iget v2, v2, Landroid/graphics/PointF;->x:F

    const/4 v4, 0x5

    int-to-float p1, p1

    div-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    int-to-float p2, p2

    div-float/2addr v2, p2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v1, v3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    const/4 v4, 0x2

    div-float/2addr v2, p1

    const/4 v4, 0x5

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    aput-object p1, v1, v2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->y:F

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x7

    const/4 p2, 0x3

    const/4 v4, 0x6

    aput-object p1, v1, p2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private initDefaultStyle()V
    .registers 12

    sget v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    const/4 v10, 0x7

    int-to-float v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/high16 v0, 0x40000000    # 2.0f

    const/4 v10, 0x7

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const/4 v10, 0x0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;-><init>()V

    const/4 v10, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v10, 0x5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v10, 0x0

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    sget v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const-string v1, "#212121"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    const/4 v10, 0x1

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v8

    sget-object v9, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    const/4 v3, -0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;-><init>(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ILandroid/graphics/Paint$Cap;)V

    const/4 v10, 0x7

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;

    const/4 v10, 0x0

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->post(Ljava/lang/Runnable;)Z

    const/4 v10, 0x0

    return-void
.end method

.method private updatePaint()V
    .registers 9

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->computeBounds()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    const/4 v7, 0x7

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_22

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    const/4 v7, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_34

    :cond_22
    const/4 v7, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v7, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    :goto_34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    int-to-double v3, v1

    const-wide v5, 0x4004666666666666L    # 2.55

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    const/4 v7, 0x1

    double-to-int v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    const/4 v7, 0x0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_67

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    const/4 v7, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    const/4 v7, 0x7

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_7a

    :cond_67
    const/4 v7, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    const/4 v7, 0x3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v1

    const/4 v7, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    :goto_7a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    const/4 v7, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    int-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v7, 0x3

    mul-double v1, v1, v5

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method private updatePositions(IILjava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p3, :cond_56

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_a

    goto :goto_56

    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v3, 0x3

    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v3, 0x2

    int-to-float p1, p1

    mul-float v1, v1, p1

    const/4 v2, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x7

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/4 v3, 0x5

    int-to-float p2, p2

    mul-float v2, v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/4 v1, 0x2

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x7

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v3, 0x1

    mul-float v1, v1, p1

    const/4 v3, 0x7

    const/4 p1, 0x3

    const/4 v3, 0x7

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x3

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    const/4 v3, 0x1

    mul-float p1, p1, p2

    const/4 v3, 0x4

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_56} :catch_56

    :catch_56
    :cond_56
    :goto_56
    return-void
.end method


# virtual methods
.method public clearMe()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unhideTemp()V

    :cond_7
    const/4 v0, 0x5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    const/4 v1, 0x2

    return-void
.end method

.method computeBounds()V
    .registers 6

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    if-nez v0, :cond_46

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    if-nez v0, :cond_46

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    if-nez v0, :cond_46

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    const/4 v4, 0x6

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    const/4 v4, 0x1

    if-eq v0, v1, :cond_25

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v4, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    const/4 v4, 0x6

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_46

    :cond_25
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    const/4 v1, 0x4

    const/4 v1, 0x3

    new-array v1, v1, [Landroid/graphics/Path;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const/4 v4, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    const/4 v4, 0x4

    aput-object v3, v1, v2

    const/4 v4, 0x3

    const/4 v2, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    aput-object v3, v1, v2

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->computePathsBounds(Landroid/graphics/RectF;[Landroid/graphics/Path;)V

    :cond_46
    return-void
.end method

.method public constructFinalPath()Landroid/graphics/Path;
    .registers 4

    const/4 v2, 0x7

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/4 v2, 0x1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    const/4 v2, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    return-object v0
.end method

.method public drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v3, 0x5

    iget v0, v0, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v3, 0x4

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public fromBundle(Landroid/os/Bundle;)V
    .registers 8

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    const/4 v5, 0x7

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    const/4 v5, 0x4

    const/16 v2, 0xc8

    const/4 v5, 0x5

    const-string v3, "KIo9"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v5, 0x2

    int-to-float v3, v3

    const/4 v5, 0x1

    const/high16 v4, 0x42c80000    # 100.0f

    const/4 v5, 0x6

    div-float/2addr v3, v4

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const-string v3, "eP5VGFx"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    const-string v2, "Hhkf80"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x3

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    int-to-float v3, v0

    mul-float v2, v2, v3

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/4 v2, 0x1

    const/4 v2, 0x0

    const/4 v5, 0x5

    const-string v3, "tZP1b"

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v5, 0x0

    invoke-direct {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getArrowHeadById(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    move-result-object v3

    const/4 v5, 0x6

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v5, 0x2

    const-string v3, "OgjZ25L5"

    const/4 v5, 0x2

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v5, 0x2

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getArrowHeadById(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    move-result-object v2

    const/4 v5, 0x4

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v5, 0x3

    const-string v3, "amVtWE"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fromBundle(Landroid/os/Bundle;)V

    const-string v2, "W1Ma0Tw"

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    const-string v2, "hXt84b"

    const/16 v3, 0xff

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v5, 0x1

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    const/4 v5, 0x3

    const-string v2, "7fQv5"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    const/4 v5, 0x6

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;

    const/4 v5, 0x0

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;IILjava/util/ArrayList;)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->post(Ljava/lang/Runnable;)Z

    const/4 v5, 0x1

    return-void
.end method

.method public getBitmapFromBezierPanel(I)Landroid/graphics/Bitmap;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getHeight()I

    move-result v2

    const/4 v5, 0x6

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v5, 0x5

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/4 v5, 0x2

    mul-int v1, v1, p1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int v2, v2, p1

    const/4 v5, 0x6

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p1, p1

    invoke-virtual {v2, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    const/4 v5, 0x3

    iget p1, v0, Landroid/graphics/Rect;->left:I

    mul-int/lit8 p1, p1, -0x1

    int-to-float p1, p1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    mul-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 p1, 0x1

    const/4 v5, 0x5

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->draw(Landroid/graphics/Canvas;)V

    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    return-object v1
.end method

.method public init()V
    .registers 2

    return-void
.end method

.method public initiate(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;)V
    .registers 4

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_17

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    const/4 v1, 0x1

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fromBundle(Landroid/os/Bundle;)V

    const/4 v1, 0x6

    goto :goto_1a

    :cond_17
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->initDefaultStyle()V

    :goto_1a
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    if-eqz p1, :cond_24

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v1, 0x4

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->startChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    :cond_24
    if-eqz p1, :cond_2c

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->endChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    :cond_2c
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->changedGeometry:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->updatePaths()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->updatePaint()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v0

    if-lez v0, :cond_16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawPaths(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    :cond_16
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawPaths(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    if-nez v0, :cond_2a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandles:Landroid/graphics/Paint;

    const/4 v1, 0x7

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    :cond_2a
    const/4 v1, 0x5

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    const/4 v8, 0x0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x3

    const/4 v8, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz p1, :cond_ab

    if-eq p1, v4, :cond_a0

    if-eq p1, v3, :cond_1c

    const/4 v8, 0x1

    if-eq p1, v2, :cond_a0

    goto/16 :goto_d5

    :cond_1c
    const/4 v8, 0x6

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    sub-float p1, v0, p1

    const/4 v8, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    sub-float p1, v1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    if-eqz p1, :cond_d5

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    add-float/2addr v1, v2

    invoke-virtual {v0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result v0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    add-float/2addr v2, v3

    invoke-virtual {v1, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result v1

    const/4 v8, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->set(FF)V

    const/4 v8, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    if-ne p1, v0, :cond_82

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/4 v8, 0x7

    iget v0, p1, Landroid/graphics/PointF;->x:F

    const/4 v8, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    const/4 v8, 0x7

    add-float/2addr v1, v2

    const/4 v8, 0x2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->set(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    const/4 v8, 0x0

    add-float/2addr v0, v1

    const/4 v8, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    const/4 v8, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    add-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->set(FF)V

    const/4 v8, 0x5

    goto :goto_90

    :cond_82
    const/4 v8, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p1

    const/4 v8, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    :goto_90
    const/4 v8, 0x6

    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    const/4 v8, 0x7

    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->changedGeometry:Z

    const/4 v8, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    const/4 v8, 0x7

    goto :goto_d5

    :cond_a0
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v8, 0x5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    const/4 p1, 0x7

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    goto :goto_d5

    :cond_ab
    const/4 v8, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    const/4 v8, 0x6

    const/high16 p1, 0x40800000    # 4.0f

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    mul-float v5, v5, p1

    const/4 v8, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    new-array v2, v2, [Landroid/graphics/PointF;

    const/4 v6, 0x0

    const/4 v8, 0x0

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    aput-object v7, v2, v6

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/4 v8, 0x1

    aput-object v6, v2, v4

    aput-object p1, v2, v3

    const/4 v8, 0x7

    invoke-static {v0, v1, v5, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getSelected(FFFLandroid/graphics/PointF;[Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    :cond_d5
    :goto_d5
    const/4 v8, 0x3

    return v4
.end method

.method public prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-void
.end method

.method public setArrowSize(I)V
    .registers 3

    const/4 v0, 0x1

    int-to-float p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    const/4 v0, 0x6

    return-void
.end method

.method public setBeginArrowMultiplier(F)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    const/4 v0, 0x2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setEndArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    if-eqz v0, :cond_8

    const/4 v1, 0x2

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->endChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    :cond_8
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    const/4 v1, 0x6

    return-void
.end method

.method public setEndArrowMultiplier(F)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const/4 p1, 0x1

    const/4 v0, 0x5

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setFill(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 7

    const/4 v2, 0x7

    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne p1, v0, :cond_19

    const/4 v2, 0x0

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/4 v2, 0x2

    int-to-float v0, v0

    const v1, 0x3ec8c8c9

    const/4 v2, 0x7

    mul-float v0, v0, v1

    const/4 v2, 0x5

    float-to-int v0, v0

    const/4 v2, 0x5

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    const/4 v2, 0x0

    goto :goto_1e

    :cond_19
    const/16 v0, 0x64

    const/4 v2, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    :goto_1e
    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, 0x1

    invoke-virtual {v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_color(I)V

    const/4 v2, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v2, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, 0x5

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_type(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setFillOpacity(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setStartArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->startChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    :cond_7
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setStroke(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 7

    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v2, 0x4

    if-ne p1, v0, :cond_15

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ec8c8c9

    mul-float v0, v0, v1

    const/4 v2, 0x2

    float-to-int v0, v0

    const/4 v2, 0x2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    goto :goto_1a

    :cond_15
    const/4 v2, 0x1

    const/16 v0, 0x64

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    :goto_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_color(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, 0x4

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_type(I)V

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    const/4 v2, 0x6

    return-void
.end method

.method public setStrokeOpacity(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setStrokeWidth(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_width(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 7

    const/4 v5, 0x6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v5, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    const/4 v5, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "VWstmE"

    const-string v4, "amVtWE"

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-direct {p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getPositions(II)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v5, 0x5

    const-string v3, "7fQv5"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const/4 v5, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v5, 0x4

    const-string v4, "KIo9"

    invoke-virtual {v0, v4, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x6

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    mul-float v2, v2, v3

    const/4 v5, 0x2

    float-to-int v2, v2

    const-string v3, "eP5VGFx"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    int-to-float v1, v1

    div-float/2addr v2, v1

    const/4 v5, 0x4

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x7

    const-string v2, "Hhkf80"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v5, 0x2

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getIdFromArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)I

    move-result v1

    const-string v2, "tZP1b"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v5, 0x1

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getIdFromArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)I

    move-result v1

    const/4 v5, 0x7

    const-string v2, "OgLmZ5j5"

    const-string v2, "OgjZ25L5"

    const/4 v5, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    const-string v2, "W1Ma0Tw"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    const-string v2, "hXt84b"

    const/4 v5, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x6

    return-object v0
.end method

.method updatePaths()V
    .registers 9

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_8d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/4 v7, 0x2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    invoke-static {v0, v2, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/4 v7, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    invoke-static {v2, v3, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-static {v0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/high16 v6, -0x3d4c0000    # -90.0f

    invoke-static {v0, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v7, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-static {v2, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-static {v2, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v7, 0x7

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    invoke-static {v3, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    const/4 v7, 0x6

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v7, 0x5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    invoke-static {v0, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/4 v7, 0x4

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-static {v4, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    const/4 v7, 0x2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v7, 0x0

    invoke-static {v2, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    const/4 v7, 0x3

    iget v6, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v5, v6, v3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    iget v5, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {v3, v5, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    iget v3, v4, Landroid/graphics/PointF;->x:F

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    const/4 v7, 0x1

    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    const/4 v7, 0x4

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    :cond_8d
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    if-eqz v0, :cond_b3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v7, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->isAdjustableSize()Z

    move-result v5

    const/4 v7, 0x2

    if-eqz v5, :cond_a9

    const/4 v7, 0x5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    mul-float v5, v5, v6

    goto :goto_ab

    :cond_a9
    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    :goto_ab
    invoke-static {v4, v3, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v4

    const/4 v7, 0x7

    invoke-virtual {v0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->getPath(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    :cond_b3
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    if-eqz v0, :cond_da

    const/4 v7, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->isAdjustableSize()Z

    move-result v5

    if-eqz v5, :cond_d0

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    const/4 v7, 0x5

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/4 v7, 0x4

    mul-float v5, v5, v6

    const/4 v7, 0x1

    goto :goto_d2

    :cond_d0
    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    :goto_d2
    invoke-static {v4, v3, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v7, 0x0

    invoke-virtual {v0, v2, v3, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->getPath(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    :cond_da
    const/4 v7, 0x7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    const/4 v7, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$1)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->initDefaultStyle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->farthest:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/4 v4, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->farthest:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->origin:Landroid/graphics/PointF;

    const v3, 0x3ecccccd    # 0.4f

    const/4 v4, 0x7

    invoke-static {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v4, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    const/4 v4, 0x0

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->farthest:Landroid/graphics/PointF;

    const/4 v4, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->origin:Landroid/graphics/PointF;

    const/high16 v3, 0x3f000000    # 0.5f

    invoke-static {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->farthest:Landroid/graphics/PointF;

    const/4 v4, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->origin:Landroid/graphics/PointF;

    const/4 v4, 0x0

    const v3, 0x3f19999a    # 0.6f

    invoke-static {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {v0, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    const/4 v1, 0x6

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    const/4 v4, 0x5

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    const/4 v4, 0x3

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    const/4 v4, 0x6

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$2)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fromBundle(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

.field final synthetic val$h:I

.field final synthetic val$positions:Ljava/util/ArrayList;

.field final synthetic val$w:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;IILjava/util/ArrayList;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->val$w:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->val$h:I

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->val$positions:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->val$w:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->val$h:I

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->val$positions:Ljava/util/ArrayList;

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;IILjava/util/ArrayList;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    const/4 v1, 0x2

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    const/4 v4, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    const/4 v4, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    const/4 v4, 0x2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead)
.class public abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "ArrowHead"
.end annotation


# static fields
.field static subclasses:[Ljava/lang/Class;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead3;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead4;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead5;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead6;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead7;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method protected abstract doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/PointF;F)V
    .registers 12

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/graphics/RectF;

    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, p4

    const v2, 0x3f333333    # 0.7f

    mul-float v2, v2, p4

    const/4 v6, 0x7

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget v1, p3, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x2

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/4 v6, 0x7

    sub-float/2addr v1, v2

    iget v2, p3, Landroid/graphics/PointF;->y:F

    const v4, 0x3e4ccccd    # 0.2f

    mul-float v4, v4, p4

    add-float/2addr v2, v4

    const/4 v6, 0x1

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/4 v6, 0x3

    sub-float/2addr v2, v4

    const/4 v6, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v6, 0x2

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/4 v6, 0x3

    new-instance v1, Landroid/graphics/PointF;

    iget v2, p3, Landroid/graphics/PointF;->x:F

    iget v4, p3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->isAdjustableSize()Z

    move-result v5

    const/4 v6, 0x4

    if-eqz v5, :cond_4b

    const v5, 0x3ecccccd    # 0.4f

    const/4 v6, 0x6

    goto :goto_4e

    :cond_4b
    const v5, 0x3e19999a    # 0.15f

    :goto_4e
    const/4 v6, 0x1

    mul-float v5, v5, p4

    sub-float/2addr v4, v5

    const/4 v6, 0x5

    invoke-direct {v1, v2, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p0, v0, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->getPath(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    const/4 v6, 0x0

    const p3, -0x42333333    # -0.1f

    mul-float p4, p4, p3

    invoke-virtual {v0, v3, p4}, Landroid/graphics/Path;->offset(FF)V

    const/4 v6, 0x1

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v6, 0x7

    return-void
.end method

.method public getPath(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 7

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget v1, p3, Landroid/graphics/PointF;->x:F

    cmpl-float v0, v0, v1

    const/4 v2, 0x7

    if-nez v0, :cond_17

    iget v0, p2, Landroid/graphics/PointF;->y:F

    const/4 v2, 0x2

    iget v1, p3, Landroid/graphics/PointF;->y:F

    cmpl-float v0, v0, v1

    const/4 v2, 0x1

    if-nez v0, :cond_17

    return-void

    :cond_17
    invoke-virtual {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method

.method public isAdjustableSize()Z
    .registers 3

    const/4 v0, 0x1

    return v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead1 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead1)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArrowHead1"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;-><init>()V

    return-void
.end method


# virtual methods
.method protected doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public final isAdjustableSize()Z
    .registers 3

    const/4 v0, 0x6

    const/4 v0, 0x0

    return v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead2 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead2)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArrowHead2"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;-><init>()V

    return-void
.end method


# virtual methods
.method protected doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 7

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/high16 v0, 0x42b40000    # 90.0f

    const/4 v2, 0x5

    invoke-static {p3, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v2, 0x2

    const/high16 v1, -0x3d4c0000    # -90.0f

    invoke-static {p3, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p2

    const/4 v2, 0x0

    iget v1, v0, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x2

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v2, 0x4

    iget v0, p3, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x4

    iget p3, p3, Landroid/graphics/PointF;->y:F

    const/4 v2, 0x7

    invoke-virtual {p1, v0, p3}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v2, 0x6

    iget p3, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    const/4 v2, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead3 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead3)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead3;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArrowHead3"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;-><init>()V

    return-void
.end method


# virtual methods
.method protected doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 7

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->y:F

    invoke-static {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result p2

    const/4 v2, 0x4

    sget-object p3, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v0, v1, p2, p3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead4 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead4)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead4;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArrowHead4"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;-><init>()V

    return-void
.end method


# virtual methods
.method protected doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 8

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/high16 v0, 0x42340000    # 45.0f

    invoke-static {p3, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p3

    const/high16 v0, 0x42b40000    # 90.0f

    const/4 v3, 0x1

    invoke-static {p3, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    invoke-static {v1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v2

    invoke-static {v2, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p2

    iget v0, p3, Landroid/graphics/PointF;->x:F

    iget p3, p3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v0, p3}, Landroid/graphics/Path;->moveTo(FF)V

    iget p3, v1, Landroid/graphics/PointF;->x:F

    iget v0, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget p3, v2, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x7

    iget v0, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v3, 0x3

    iget p3, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x6

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead5 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead5)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead5;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArrowHead5"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;-><init>()V

    return-void
.end method


# virtual methods
.method protected doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 8

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/graphics/PointF;

    iget v1, p3, Landroid/graphics/PointF;->x:F

    iget p3, p3, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x5

    invoke-direct {v0, v1, p3}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 p3, 0x42b40000    # 90.0f

    invoke-static {v0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v3, 0x7

    invoke-static {v1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v2

    invoke-static {v2, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p2

    const/4 v3, 0x7

    iget p3, v0, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x5

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x3

    invoke-virtual {p1, p3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v3, 0x6

    iget p3, v1, Landroid/graphics/PointF;->x:F

    iget v0, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget p3, v2, Landroid/graphics/PointF;->x:F

    iget v0, v2, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x2

    invoke-virtual {p1, p3, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget p3, p2, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x1

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    const/4 v3, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead6 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead6)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead6;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArrowHead6"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;-><init>()V

    return-void
.end method


# virtual methods
.method protected doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 12

    const-string v7, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/high16 v0, -0x40800000    # -1.0f

    invoke-static {p2, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v7, 0x2

    const v1, 0x3fe66666    # 1.8f

    invoke-static {p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v7, 0x6

    const v2, 0x400ccccd    # 2.2f

    invoke-static {p2, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v2

    new-instance v3, Landroid/graphics/PointF;

    const/4 v7, 0x6

    iget v4, v1, Landroid/graphics/PointF;->x:F

    iget v5, v1, Landroid/graphics/PointF;->y:F

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v4, Landroid/graphics/PointF;

    iget v5, v2, Landroid/graphics/PointF;->x:F

    iget v6, v2, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x3

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v7, 0x2

    const/high16 v5, 0x42b40000    # 90.0f

    invoke-static {v1, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v7, 0x0

    invoke-static {v2, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v2

    const/high16 v5, -0x3d4c0000    # -90.0f

    invoke-static {v3, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v3

    invoke-static {v4, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    iget v4, p3, Landroid/graphics/PointF;->x:F

    iget p3, p3, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x5

    invoke-virtual {p1, v4, p3}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v7, 0x7

    iget p3, v2, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x6

    iget v2, v2, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x7

    invoke-virtual {p1, p3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget p3, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget p3, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    iget p2, v3, Landroid/graphics/PointF;->x:F

    iget p3, v3, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    iget p2, v0, Landroid/graphics/PointF;->x:F

    iget p3, v0, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.ArrowHead7 (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$ArrowHead7)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead7;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ArrowHead7"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;-><init>()V

    return-void
.end method


# virtual methods
.method protected doShapeSpecific(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 12

    const-string v7, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v0

    const/high16 v1, 0x42b40000    # 90.0f

    invoke-static {p3, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v7, 0x3

    new-instance v2, Landroid/graphics/PointF;

    iget v3, v1, Landroid/graphics/PointF;->x:F

    iget v4, v1, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v0, v0, v3

    const/4 v7, 0x2

    invoke-static {v2, p2, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    const/high16 v3, -0x3d4c0000    # -90.0f

    invoke-static {p3, p2, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v3

    new-instance v4, Landroid/graphics/PointF;

    const/4 v7, 0x1

    iget v5, v3, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x5

    iget v6, v3, Landroid/graphics/PointF;->y:F

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v4, p2, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    const/4 v7, 0x3

    iget p2, v1, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x6

    iget v0, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v7, 0x2

    iget p2, v2, Landroid/graphics/PointF;->x:F

    iget v0, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget p2, p3, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x1

    iget p3, p3, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    iget p2, v4, Landroid/graphics/PointF;->x:F

    iget p3, v4, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    iget p2, v3, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x5

    iget p3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    return-void
.end method

.method public final isAdjustableSize()Z
    .registers 3

    const/4 v1, 0x7

    const/4 v0, 0x0

    return v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.OnArrowListener (com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel$OnArrowListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnArrowListener"
.end annotation


# virtual methods
.method public abstract endChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
.end method

.method public abstract startChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
.end method
