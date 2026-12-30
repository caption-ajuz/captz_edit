###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel (com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;
.super Landroid/view/View;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;
    }
.end annotation


# static fields
.field private static final DEFAULT_TOUCH_TOLERANCE:F

.field private static final MAXP:F = 0.75f

.field private static final MINP:F = 0.25f

.field private static final TAG:Ljava/lang/String; = "DrawView"

.field private static final maxTolerance:F

.field private static final minTolerance:F = 0.1f


# instance fields
.field private TOUCH_TOLERANCE:F

.field private currBlur:I

.field private currColor:I

.field private currDashed:Z

.field private currFill:Z

.field private currNeon:Z

.field private currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

.field private currStrokeWidth:I

.field currX:F

.field currY:F

.field private drawings:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;",
            ">;"
        }
    .end annotation
.end field

.field isDrawing:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mX:F

.field private mY:F

.field pntEraser:Landroid/graphics/Paint;

.field pntEraserBorder:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->DEFAULT_TOUCH_TOLERANCE:F

    const/16 v0, 0xc

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->maxTolerance:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    sget p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->DEFAULT_TOUCH_TOLERANCE:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setFocusableInTouchMode(Z)V

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currColor:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    invoke-virtual {p0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraser:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraser:Landroid/graphics/Paint;

    const/16 p3, 0xff

    const/16 v1, 0xb4

    invoke-static {v1, p3, p3, p3}, Landroid/graphics/Color;->argb(IIII)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraserBorder:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraserBorder:Landroid/graphics/Paint;

    const/16 p3, 0x40

    invoke-static {p3, p1, p1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraserBorder:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private getCurrDrawing()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    const/4 v1, 0x2

    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    goto :goto_18

    :cond_16
    const/4 v1, 0x7

    const/4 v0, 0x0

    :goto_18
    return-object v0
.end method

.method private getCurrPath()Landroid/graphics/Path;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getPath()Landroid/graphics/Path;

    move-result-object v0

    const/4 v1, 0x3

    goto :goto_1b

    :cond_19
    const/4 v0, 0x6

    const/4 v0, 0x0

    :goto_1b
    return-object v0
.end method

.method private touch_move(FF)V
    .registers 10

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    if-eqz v0, :cond_3d

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    sub-float v0, p1, v0

    const/4 v6, 0x6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v6, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    sub-float v1, p2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/4 v6, 0x1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    cmpl-float v0, v0, v2

    if-gez v0, :cond_24

    cmpl-float v0, v1, v2

    const/4 v6, 0x3

    if-ltz v0, :cond_3d

    :cond_24
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    const/4 v6, 0x6

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    add-float v3, p1, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float v5, p2, v2

    div-float/2addr v5, v4

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    const/4 v6, 0x0

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    :cond_3d
    return-void
.end method

.method private touch_start(FF)V
    .registers 19

    move-object/from16 v12, p0

    move/from16 v13, p1

    move/from16 v13, p1

    move/from16 v14, p2

    iget-object v15, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    iget v2, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currBlur:I

    iget v3, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currColor:I

    iget-boolean v4, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currDashed:Z

    iget-boolean v5, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currFill:Z

    iget-boolean v6, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currNeon:Z

    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    iget v8, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    iget-object v9, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    move-object v0, v11

    move-object/from16 v1, p0

    move/from16 v10, p1

    move-object v12, v11

    move/from16 v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;IIZZZLandroid/graphics/Path;ILcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;FF)V

    invoke-virtual {v15, v12}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    if-eqz v0, :cond_48

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Landroid/graphics/Path;->moveTo(FF)V

    move-object/from16 v0, p0

    iput v13, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    iput v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    goto :goto_4a

    :cond_48
    move-object/from16 v0, p0

    :goto_4a
    return-void
.end method

.method private touch_up()V
    .registers 5

    const/4 v3, 0x5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    const/4 v3, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    :cond_13
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrDrawing()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    move-result-object v0

    if-eqz v0, :cond_21

    const/4 v3, 0x3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrDrawing()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->doneDrawing()V

    :cond_21
    const/4 v3, 0x7

    return-void
.end method


# virtual methods
.method public clearMe()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    :cond_10
    return-void
.end method

.method public drawingsEmpty()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public getCurrStrokeWidth()I
    .registers 3

    const/4 v1, 0x1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    return v0
.end method

.method public getSmoothness()I
    .registers 5

    const/4 v3, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    const v1, 0x3dcccccd    # 0.1f

    sub-float/2addr v0, v1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->maxTolerance:F

    const/4 v3, 0x1

    sub-float/2addr v2, v1

    div-float/2addr v0, v2

    const/4 v3, 0x6

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    float-to-int v0, v0

    const/4 v3, 0x7

    return v0
.end method

.method public isDrawing()Z
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawingsEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    const/4 v8, 0x2

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->type:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_24

    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    goto :goto_25

    :cond_24
    move-object v3, v5

    :goto_25
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isFill()Z

    move-result v2

    if-eqz v2, :cond_41

    iget-boolean v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->stillDrawing:Z

    if-nez v2, :cond_41

    const/4 v8, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_41
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isDashed()Z

    move-result v2

    if-eqz v2, :cond_70

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/DashPathEffect;

    const/4 v4, 0x2

    const/4 v8, 0x0

    new-array v4, v4, [F

    const/4 v6, 0x0

    const/4 v8, 0x4

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getStrokeWidth()I

    move-result v7

    add-int/lit8 v7, v7, 0xa

    int-to-float v7, v7

    const/4 v8, 0x0

    aput v7, v4, v6

    const/4 v8, 0x5

    const/4 v6, 0x1

    const/4 v8, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getStrokeWidth()I

    move-result v7

    add-int/lit8 v7, v7, 0x14

    const/4 v8, 0x0

    int-to-float v7, v7

    const/4 v8, 0x0

    aput v7, v4, v6

    const/4 v6, 0x0

    invoke-direct {v3, v4, v6}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    :cond_70
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isFill()Z

    move-result v3

    if-nez v3, :cond_7e

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getStrokeWidth()I

    move-result v3

    int-to-float v3, v3

    goto :goto_80

    :cond_7e
    const/high16 v3, 0x40800000    # 4.0f

    :goto_80
    const/4 v8, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getColor()I

    move-result v3

    const/4 v8, 0x3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isNeon()Z

    move-result v2

    if-eqz v2, :cond_ae

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v8, 0x1

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 v8, 0x0

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getPath()Landroid/graphics/Path;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    const/4 v8, 0x1

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_ae
    const/4 v8, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getBlur()I

    move-result v3

    if-eqz v3, :cond_c6

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getBlur()I

    move-result v4

    const/4 v8, 0x1

    int-to-float v4, v4

    const/4 v8, 0x0

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    goto :goto_c8

    :cond_c6
    move-object v3, v5

    move-object v3, v5

    :goto_c8
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 v8, 0x1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getPath()Landroid/graphics/Path;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v8, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto/16 :goto_7

    :cond_e2
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    if-eqz v0, :cond_10e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    if-ne v0, v1, :cond_10e

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currX:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currY:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    const/4 v8, 0x2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v2, v2, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraserBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currX:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currY:F

    const/4 v8, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    const/4 v8, 0x1

    int-to-float v2, v2

    const/4 v8, 0x0

    mul-float v2, v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraser:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_10e
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currX:F

    const/4 v4, 0x2

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currY:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v1, 0x4

    const/4 v1, 0x1

    if-eqz p2, :cond_46

    const/4 v2, 0x4

    const/4 v2, 0x0

    const/4 v4, 0x2

    if-eq p2, v1, :cond_37

    const/4 v4, 0x3

    const/4 v3, 0x2

    if-eq p2, v3, :cond_23

    const/4 v4, 0x3

    const/4 p1, 0x3

    if-eq p2, p1, :cond_37

    goto :goto_50

    :cond_23
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result p1

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->touch_move(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    const/4 v4, 0x0

    goto :goto_50

    :cond_37
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->touch_up()V

    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    const/4 v4, 0x4

    goto :goto_50

    :cond_46
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->touch_start(FF)V

    const/4 v4, 0x5

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    :goto_50
    const/4 v4, 0x3

    return v1
.end method

.method public restoreOptions()V
    .registers 3

    const/4 v1, 0x0

    sget v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->DEFAULT_TOUCH_TOLERANCE:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 v1, 0x4

    return-void
.end method

.method public setCurrBlur(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currBlur:I

    return-void
.end method

.method public setCurrColor(I)V
    .registers 3

    const/4 v0, 0x5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currColor:I

    const/4 v0, 0x1

    return-void
.end method

.method public setCurrDashed(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currDashed:Z

    return-void
.end method

.method public setCurrFill(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currFill:Z

    return-void
.end method

.method public setCurrNeon(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currNeon:Z

    return-void
.end method

.method public setCurrPenType(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    return-void
.end method

.method public setCurrStrokeWidth(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    return-void
.end method

.method public setSmoothness(I)V
    .registers 5

    sget v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->maxTolerance:F

    const v1, 0x3dcccccd    # 0.1f

    sub-float/2addr v0, v1

    int-to-float p1, p1

    const/4 v2, 0x7

    mul-float v0, v0, p1

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr v0, p1

    add-float/2addr v0, v1

    const/4 v2, 0x7

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    return-void
.end method

.method public undo()V
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    :cond_f
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel.PenType (com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel$PenType)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "PenType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

.field public static final enum default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

.field public static final enum eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 v1, 0x0

    const-string v2, "default_pen"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 v2, 0x1

    const-string v3, "eraser"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    aput-object v3, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    aput-object v1, v0, v2

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x7

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel.drawing (com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel$drawing)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "drawing"
.end annotation


# instance fields
.field blur:I

.field color:I

.field dashed:Z

.field fill:Z

.field private initX:F

.field private initY:F

.field neon:Z

.field path:Landroid/graphics/Path;

.field public stillDrawing:Z

.field strokeWidth:I

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

.field type:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;IIZZZLandroid/graphics/Path;ILcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;FF)V
    .registers 12

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->initY:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->initX:F

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->stillDrawing:Z

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->type:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->blur:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->color:I

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->dashed:Z

    iput-boolean p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->fill:Z

    iput-boolean p6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->neon:Z

    iput-object p7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->path:Landroid/graphics/Path;

    iput p8, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->strokeWidth:I

    iput-object p9, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->type:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    iput p10, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->initX:F

    iput p11, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->initY:F

    return-void
.end method


# virtual methods
.method public doneDrawing()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    const/4 v1, 0x2

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->stillDrawing:Z

    const/4 v1, 0x6

    return-void
.end method

.method public getBlur()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->blur:I

    return v0
.end method

.method public getColor()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->color:I

    return v0
.end method

.method public getPath()Landroid/graphics/Path;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->path:Landroid/graphics/Path;

    return-object v0
.end method

.method public getStrokeWidth()I
    .registers 3

    const/4 v1, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->strokeWidth:I

    return v0
.end method

.method public isDashed()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->dashed:Z

    return v0
.end method

.method public isFill()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->fill:Z

    return v0
.end method

.method public isNeon()Z
    .registers 3

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->neon:Z

    const/4 v1, 0x1

    return v0
.end method
