###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$defaultDirections;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;
    }
.end annotation


# instance fields
.field private final DRAG_ID_HANDLE_END:I

.field private final DRAG_ID_HANDLE_START:I

.field private final DRAG_ID_NOTHING:I

.field arrowHeadSize:I

.field dragId:I

.field public drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field final gridSquare:I

.field handleRadius:I

.field private initializedColors:Z

.field pEnd:Landroid/graphics/PointF;

.field pStart:Landroid/graphics/PointF;

.field pnGridBlack:Landroid/graphics/Paint;

.field pnGridWhite:Landroid/graphics/Paint;

.field pnHandles:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dpToPixels(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->gridSquare:I

    const/16 p2, 0x19

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dpToPixels(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->initializedColors:Z

    const/4 p1, -0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dragId:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->DRAG_ID_NOTHING:I

    const/4 p2, 0x1

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->DRAG_ID_HANDLE_START:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->DRAG_ID_HANDLE_END:I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnGridBlack:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnGridBlack:Landroid/graphics/Paint;

    const-string v1, "#bdbdbd"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnGridWhite:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnGridWhite:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method


# virtual methods
.method dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 7

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    const/4 v3, 0x7

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget v2, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float v0, v0, v1

    const/4 v3, 0x4

    iget v1, p1, Landroid/graphics/PointF;->y:F

    iget v2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x2

    iget p2, p2, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x3

    sub-float/2addr p1, p2

    mul-float v1, v1, p1

    add-float/2addr v0, v1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    const/4 v3, 0x6

    double-to-float p1, p1

    return p1
.end method

.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x2

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x1

    float-to-int p1, p1

    return p1
.end method

.method public getCurrentGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public modifyDirectionsWithDefault(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$defaultDirections;->modifyGradientWith(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->updatePointsFromGradient()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getWidth()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->initializedColors:Z

    if-eqz v2, :cond_29a

    new-instance v2, Landroid/graphics/Paint;

    const/4 v8, 0x0

    const/4 v8, 0x1

    invoke-direct {v2, v8}, Landroid/graphics/Paint;-><init>(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    invoke-virtual {v3, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/Shader;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    const v9, -0xbbbbbc

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    const/16 v2, 0x64

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    const/4 v10, 0x0

    const/4 v10, 0x4

    invoke-virtual {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dpToPixels(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    const/4 v11, 0x5

    const/4 v11, 0x2

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    sub-float/2addr v2, v3

    float-to-double v2, v2

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->x:F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    sub-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    const-wide v5, 0x3ff921fb54442d18L    # 1.5707963267948966

    add-double v12, v2, v5

    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    invoke-direct {v14, v0, v2, v3, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;DLandroid/graphics/PointF;)V

    new-instance v15, Landroid/graphics/PointF;

    invoke-direct {v15}, Landroid/graphics/PointF;-><init>()V

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v2, v2

    invoke-virtual {v14, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {v15, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v6}, Landroid/graphics/PointF;-><init>()V

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v2, v2

    add-float/2addr v2, v1

    invoke-virtual {v14, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    const/4 v2, 0x0

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_bd

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    mul-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    div-float v2, v1, v2

    float-to-int v2, v2

    invoke-static {v10, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    move v5, v4

    move v5, v4

    goto :goto_bf

    :cond_bd
    const/4 v5, 0x1

    const/4 v5, 0x0

    :goto_bf
    int-to-float v2, v5

    div-float v16, v1, v2

    const/4 v4, 0x4

    const/4 v4, 0x1

    :goto_c4
    if-gt v4, v5, :cond_152

    int-to-float v1, v4

    mul-float v1, v1, v16

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    int-to-float v3, v3

    sub-float v3, v1, v3

    invoke-virtual {v14, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {v14, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;

    invoke-direct {v8, v0, v12, v13, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;DLandroid/graphics/PointF;)V

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    int-to-float v2, v2

    invoke-virtual {v8, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    iget v2, v3, Landroid/graphics/PointF;->x:F

    iget v10, v3, Landroid/graphics/PointF;->y:F

    iget v9, v1, Landroid/graphics/PointF;->x:F

    iget v11, v1, Landroid/graphics/PointF;->y:F

    move-object/from16 v20, v6

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    move-wide/from16 v21, v12

    move-object v12, v1

    move-object/from16 v1, p1

    move-object v13, v3

    move-object/from16 v17, v14

    const/4 v14, -0x3

    const/4 v14, -0x1

    move v3, v10

    move v3, v10

    move v10, v4

    move v4, v9

    move v9, v5

    move v5, v11

    move v5, v11

    move-object/from16 v11, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    mul-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    invoke-virtual {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    iget v2, v13, Landroid/graphics/PointF;->x:F

    iget v3, v13, Landroid/graphics/PointF;->y:F

    iget v4, v12, Landroid/graphics/PointF;->x:F

    iget v5, v12, Landroid/graphics/PointF;->y:F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v10, 0x1

    move v5, v9

    move v5, v9

    move-object v6, v11

    move-object v6, v11

    move-object/from16 v14, v17

    move-object/from16 v14, v17

    move-wide/from16 v12, v21

    const/4 v8, 0x7

    const/4 v8, 0x1

    const v9, -0xbbbbbc

    const/4 v10, 0x4

    const/4 v10, 0x4

    const/4 v11, 0x2

    const/4 v11, 0x2

    goto/16 :goto_c4

    :cond_152
    move v9, v5

    move-object v11, v6

    move-wide/from16 v21, v12

    move-object/from16 v17, v14

    const/4 v14, -0x1

    const/4 v14, -0x1

    iget v2, v15, Landroid/graphics/PointF;->x:F

    iget v3, v15, Landroid/graphics/PointF;->y:F

    iget v4, v11, Landroid/graphics/PointF;->x:F

    iget v5, v11, Landroid/graphics/PointF;->y:F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    invoke-virtual {v1, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    const/16 v2, 0xe6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    const/4 v2, 0x6

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dpToPixels(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v8, 0x0

    const/4 v8, 0x1

    :goto_1b1
    if-gt v8, v9, :cond_231

    int-to-float v1, v8

    mul-float v1, v1, v16

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    int-to-float v3, v3

    sub-float v3, v1, v3

    move-object/from16 v10, v17

    invoke-virtual {v10, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    new-instance v12, Landroid/graphics/PointF;

    invoke-direct {v12}, Landroid/graphics/PointF;-><init>()V

    invoke-virtual {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    new-instance v13, Landroid/graphics/PointF;

    invoke-direct {v13}, Landroid/graphics/PointF;-><init>()V

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;

    move-wide/from16 v4, v21

    invoke-direct {v6, v0, v4, v5, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;DLandroid/graphics/PointF;)V

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    int-to-float v1, v1

    invoke-virtual {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    iget v2, v12, Landroid/graphics/PointF;->x:F

    iget v3, v12, Landroid/graphics/PointF;->y:F

    iget v1, v13, Landroid/graphics/PointF;->x:F

    iget v14, v13, Landroid/graphics/PointF;->y:F

    move-object/from16 v18, v6

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    move/from16 v19, v1

    move-object/from16 v1, p1

    move-wide/from16 v20, v4

    move/from16 v4, v19

    move v5, v14

    move-object/from16 v14, v18

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->arrowHeadSize:I

    const/16 v17, -0x1

    mul-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    invoke-virtual {v14, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->getPointAtDistance(F)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v13, v1}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    iget v2, v12, Landroid/graphics/PointF;->x:F

    iget v3, v12, Landroid/graphics/PointF;->y:F

    iget v4, v13, Landroid/graphics/PointF;->x:F

    iget v5, v13, Landroid/graphics/PointF;->y:F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v17, v10

    move-wide/from16 v21, v20

    const/4 v14, -0x7

    const/4 v14, -0x1

    goto :goto_1b1

    :cond_231
    iget v2, v15, Landroid/graphics/PointF;->x:F

    iget v3, v15, Landroid/graphics/PointF;->y:F

    iget v4, v11, Landroid/graphics/PointF;->x:F

    iget v5, v11, Landroid/graphics/PointF;->y:F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v3, v3

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    const v2, -0xbbbbbc

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    const/4 v4, 0x5

    const/4 v4, 0x4

    div-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    div-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pnHandles:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_29a
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    const/4 v6, 0x3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v6, 0x3

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v6, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    const/4 v6, 0x3

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getHeight()I

    move-result v2

    const/4 v6, 0x0

    int-to-float v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v6, 0x0

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v6, 0x5

    and-int/lit16 p1, p1, 0xff

    const/4 v0, -0x1

    const/4 v6, 0x0

    const/4 v1, 0x2

    const/4 v6, 0x5

    const/4 v3, 0x1

    if-eqz p1, :cond_65

    if-eq p1, v3, :cond_61

    if-eq p1, v1, :cond_43

    const/4 v6, 0x2

    goto :goto_98

    :cond_43
    const/4 v6, 0x7

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dragId:I

    if-eq p1, v0, :cond_98

    if-ne p1, v3, :cond_51

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    const/4 v6, 0x7

    invoke-virtual {p1, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    goto :goto_59

    :cond_51
    if-ne p1, v1, :cond_59

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    const/4 v6, 0x3

    invoke-virtual {p1, v2}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    :cond_59
    :goto_59
    const/4 v6, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->updateGradientDirectionFromPoints()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->invalidate()V

    goto :goto_98

    :cond_61
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dragId:I

    const/4 v6, 0x2

    goto :goto_98

    :cond_65
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    const/4 v6, 0x1

    invoke-virtual {p0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result p1

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v4, v4

    const/4 v6, 0x1

    const/4 v5, 0x0

    cmpg-float p1, p1, v4

    const/4 v6, 0x6

    if-gtz p1, :cond_79

    const/4 v6, 0x5

    const/4 p1, 0x1

    goto :goto_7b

    :cond_79
    const/4 p1, 0x7

    const/4 p1, 0x0

    :goto_7b
    if-nez p1, :cond_8d

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    invoke-virtual {p0, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v2

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->handleRadius:I

    int-to-float v4, v4

    cmpg-float v2, v2, v4

    const/4 v6, 0x4

    if-gtz v2, :cond_8d

    const/4 v6, 0x5

    const/4 v5, 0x1

    :cond_8d
    const/4 v6, 0x5

    if-eqz p1, :cond_92

    const/4 v0, 0x1

    goto :goto_96

    :cond_92
    if-eqz v5, :cond_96

    const/4 v6, 0x2

    const/4 v0, 0x2

    :cond_96
    :goto_96
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->dragId:I

    :cond_98
    :goto_98
    return v3
.end method

.method public setColors([I[F)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Colors([I[F)V

    const/4 p1, 0x1

    const/4 p1, 0x1

    const/4 v1, 0x3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->initializedColors:Z

    return-void
.end method

.method public setDirection(I[I)V
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;I[I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->post(Ljava/lang/Runnable;)Z

    const/4 v1, 0x5

    return-void
.end method

.method updateGradientDirectionFromPoints()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v4, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x6

    aput v1, v0, v3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v4, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v0

    const/4 v4, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    const/4 v4, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getHeight()I

    move-result v3

    const/4 v4, 0x7

    int-to-float v3, v3

    div-float/2addr v1, v3

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v3, 0x1

    const/4 v4, 0x3

    aput v1, v0, v3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getWidth()I

    move-result v3

    const/4 v4, 0x3

    int-to-float v3, v3

    const/4 v4, 0x4

    div-float/2addr v1, v3

    mul-float v1, v1, v2

    const/4 v4, 0x4

    float-to-int v1, v1

    const/4 v3, 0x5

    const/4 v3, 0x2

    aput v1, v0, v3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v4, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    const/4 v4, 0x6

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x6

    div-float/2addr v1, v3

    const/4 v4, 0x6

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v2, 0x5

    const/4 v2, 0x3

    aput v1, v0, v2

    const/4 v4, 0x4

    return-void
.end method

.method updatePointsFromGradient()V
    .registers 7

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pStart:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v5, 0x6

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v1

    const/4 v5, 0x6

    const/4 v2, 0x0

    aget v1, v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getWidth()I

    move-result v3

    const/4 v5, 0x3

    int-to-float v3, v3

    mul-float v1, v1, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v5, 0x1

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v3

    const/4 v5, 0x7

    const/4 v4, 0x1

    const/4 v5, 0x0

    aget v3, v3, v4

    const/4 v5, 0x0

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float v3, v3, v4

    invoke-virtual {v0, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->pEnd:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v1

    const/4 v3, 0x5

    const/4 v3, 0x2

    aget v1, v1, v3

    int-to-float v1, v1

    div-float/2addr v1, v2

    const/4 v5, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v1, v1, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v5, 0x3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v3

    const/4 v5, 0x6

    const/4 v4, 0x3

    aget v3, v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getHeight()I

    move-result v2

    const/4 v5, 0x3

    int-to-float v2, v2

    const/4 v5, 0x0

    mul-float v3, v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->setDirection(I[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

.field final synthetic val$direction:[I

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;I[I)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$type:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$direction:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$type:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$direction:[I

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Direction(I[I)V

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->updatePointsFromGradient()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->postInvalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview.defaultDirections (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview$defaultDirections)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$defaultDirections;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "defaultDirections"
.end annotation


# static fields
.field public static final LIN_1:I = 0x1

.field public static final LIN_2:I = 0x2

.field public static final LIN_3:I = 0x3

.field public static final RAD_1:I = 0x4

.field public static final RAD_2:I = 0x5

.field public static final RAD_3:I = 0x6


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static modifyGradientWith(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;I)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x3

    const/4 v1, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x0

    packed-switch p1, :pswitch_data_42

    new-array p1, v1, [I

    const/4 v2, 0x1

    fill-array-data p1, :array_52

    const/4 v2, 0x0

    goto :goto_3d

    :pswitch_11
    const/4 v2, 0x5

    new-array p1, v1, [I

    const/4 v2, 0x2

    fill-array-data p1, :array_5e

    const/4 v2, 0x5

    goto :goto_29

    :pswitch_1a
    const/4 v2, 0x7

    new-array p1, v1, [I

    const/4 v2, 0x7

    fill-array-data p1, :array_6a

    const/4 v2, 0x7

    goto :goto_29

    :pswitch_23
    const/4 v2, 0x0

    new-array p1, v1, [I

    fill-array-data p1, :array_76

    :goto_29
    const/4 v0, 0x4

    goto :goto_3d

    :pswitch_2b
    new-array p1, v1, [I

    fill-array-data p1, :array_82

    goto :goto_3d

    :pswitch_31
    const/4 v2, 0x5

    new-array p1, v1, [I

    fill-array-data p1, :array_8e

    goto :goto_3d

    :pswitch_38
    new-array p1, v1, [I

    fill-array-data p1, :array_9a

    :goto_3d
    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Direction(I[I)V

    return-void

    nop

    :pswitch_data_42
    .packed-switch 0x1
        :pswitch_38
        :pswitch_31
        :pswitch_2b
        :pswitch_23
        :pswitch_1a
        :pswitch_11
    .end packed-switch

    :array_52
    .array-data 4
        0x0
        0x32
        0x64
        0x32
    .end array-data

    :array_5e
    .array-data 4
        0x0
        0x32
        0x64
        0x32
    .end array-data

    :array_6a
    .array-data 4
        0x32
        0x0
        0x32
        0x64
    .end array-data

    :array_76
    .array-data 4
        0x32
        0x32
        0x64
        0x64
    .end array-data

    :array_82
    .array-data 4
        0x0
        0x0
        0x64
        0x64
    .end array-data

    :array_8e
    .array-data 4
        0x32
        0x0
        0x32
        0x64
    .end array-data

    :array_9a
    .array-data 4
        0x0
        0x32
        0x64
        0x32
    .end array-data
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview.lineEquation (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_Preview$lineEquation)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "lineEquation"
.end annotation


# instance fields
.field angle:D

.field cosAlpha:F

.field pointAlongLine:Landroid/graphics/PointF;

.field sinAlpha:F

.field startingPoint:Landroid/graphics/PointF;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;DLandroid/graphics/PointF;)V
    .registers 7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->angle:D

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->startingPoint:Landroid/graphics/PointF;

    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    double-to-float p1, v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->cosAlpha:F

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    double-to-float p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->sinAlpha:F

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->pointAlongLine:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method getPointAtDistance(F)Landroid/graphics/PointF;
    .registers 7

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->pointAlongLine:Landroid/graphics/PointF;

    const/4 v4, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->startingPoint:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->cosAlpha:F

    mul-float v2, v2, p1

    add-float/2addr v1, v2

    const/4 v4, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->startingPoint:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->sinAlpha:F

    mul-float v3, v3, p1

    add-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$lineEquation;->pointAlongLine:Landroid/graphics/PointF;

    return-object p1
.end method
