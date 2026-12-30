###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;
    }
.end annotation


# static fields
.field public static final defaultStrokeWidth:I


# instance fields
.field PathBounds:Landroid/graphics/RectF;

.field public actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

.field center:Landroid/graphics/PointF;

.field public closedContour:Z

.field private controlPnt:Landroid/graphics/Paint;

.field private controlPntInverted:Landroid/graphics/Paint;

.field private controlPntLast:Landroid/graphics/Paint;

.field private controlPntRest:Landroid/graphics/Paint;

.field private controlRad:F

.field public currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

.field currRot:I

.field currScale:I

.field private directionPath:Landroid/graphics/Path;

.field public fillAlpha:I

.field private fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

.field private handlePnt:Landroid/graphics/Paint;

.field private handlePntInverted:Landroid/graphics/Paint;

.field private listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

.field needRecreate:Z

.field path:Landroid/graphics/Path;

.field public pathFillPnt:Landroid/graphics/Paint;

.field public pathStrokePnt:Landroid/graphics/Paint;

.field private pntIndicator:Landroid/graphics/Paint;

.field private pointRad:F

.field public selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

.field public strokeAlpha:I

.field public updatedGeometry:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->defaultStrokeWidth:I

    return-void
.end method

.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V
    .registers 15

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/16 v3, 0xff

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    const/16 v5, 0x64

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->none:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/RectF;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v1, v7, v7, v6, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->directionPath:Landroid/graphics/Path;

    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    invoke-static {v5, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v5

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance p1, Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    invoke-direct {p1, v5}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pntIndicator:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pntIndicator:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pntIndicator:Landroid/graphics/Paint;

    const/4 v5, 0x4

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v5

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pntIndicator:Landroid/graphics/Paint;

    const/16 v5, 0x78

    invoke-static {v5, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v6

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntLast:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntLast:Landroid/graphics/Paint;

    const/16 v1, 0xc8

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntRest:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntRest:Landroid/graphics/Paint;

    const-string v1, "#00bcd4"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float v1, v1, v5

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    const/16 v1, 0x50

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    sget v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const-string v0, "#212121"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v10}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    sget v11, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->defaultStrokeWidth:I

    sget-object v12, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    move-object v4, p1

    invoke-direct/range {v4 .. v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;-><init>(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ILandroid/graphics/Paint$Cap;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)F
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    const/4 v0, 0x2

    return p0
.end method

.method static synthetic access$300(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    return-object p0
.end method

.method static synthetic access$400(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;
    .registers 2

    const/4 v0, 0x1

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    const/4 v0, 0x3

    return-object p0
.end method

.method static synthetic access$500(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Path;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->directionPath:Landroid/graphics/Path;

    return-object p0
.end method

.method static synthetic access$600(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;)Landroid/graphics/Path;
    .registers 6

    const/4 v0, 0x5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getDirectionPointer(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;)Landroid/graphics/Path;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$800(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntLast:Landroid/graphics/Paint;

    return-object p0
.end method

.method private getDefaultElements(Landroid/graphics/PointF;F)[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    .registers 23

    move-object/from16 v0, p1

    move-object/from16 v0, p1

    new-instance v1, Landroid/graphics/PointF;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, p2

    sub-float/2addr v2, v3

    iget v4, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v1, v2, v4}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v4, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v4, v3

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v4, v0}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v0, 0x2

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v9, v1, Landroid/graphics/PointF;->x:F

    iget v10, v2, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x7

    const/4 v7, 0x0

    const/4 v8, 0x7

    const/4 v8, 0x0

    move-object v3, v11

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v10}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    const/4 v3, 0x1

    const/4 v3, 0x0

    aput-object v11, v0, v3

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    const v5, 0x3e4ccccd    # 0.2f

    mul-float v5, v5, p2

    add-float v14, v4, v5

    iget v1, v1, Landroid/graphics/PointF;->y:F

    add-float v15, v1, v5

    iget v1, v2, Landroid/graphics/PointF;->x:F

    sub-float v16, v1, v5

    iget v1, v2, Landroid/graphics/PointF;->y:F

    sub-float v17, v1, v5

    iget v1, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    move-object v12, v3

    move-object/from16 v13, p0

    move/from16 v18, v1

    move/from16 v19, v2

    invoke-direct/range {v12 .. v19}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    const/4 v1, 0x6

    const/4 v1, 0x1

    aput-object v3, v0, v1

    return-object v0
.end method

.method private getDirectionPointer(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;)Landroid/graphics/Path;
    .registers 7

    if-nez p4, :cond_7

    new-instance p4, Landroid/graphics/Path;

    invoke-direct {p4}, Landroid/graphics/Path;-><init>()V

    :cond_7
    invoke-virtual {p4}, Landroid/graphics/Path;->reset()V

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p4, v0, p1}, Landroid/graphics/Path;->moveTo(FF)V

    iget p1, p2, Landroid/graphics/PointF;->x:F

    const/4 v1, 0x5

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p4, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    iget p1, p3, Landroid/graphics/PointF;->x:F

    iget p2, p3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p4, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p4}, Landroid/graphics/Path;->close()V

    const/4 v1, 0x5

    return-object p4
.end method

.method public static getPathFromStringArrayList(Ljava/util/ArrayList;)Landroid/graphics/Path;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/Path;"
        }
    .end annotation

    const/4 v2, 0x3

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v2, 0x6

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dataFromStringArrayList(Ljava/util/ArrayList;)V

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getPath()Landroid/graphics/Path;

    move-result-object p0

    return-object p0
.end method

.method private snapX(F)F
    .registers 5

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v1, 0x1

    const/4 v2, 0x7

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result p1

    return p1
.end method

.method private snapY(F)F
    .registers 5

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v2, 0x6

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result p1

    return p1
.end method

.method private updatePaint()V
    .registers 6

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    if-eqz v0, :cond_36

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-eq v0, v1, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v4, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_36

    :cond_19
    const/4 v4, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    const/4 v4, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v2

    const/4 v4, 0x0

    int-to-float v2, v2

    const/4 v4, 0x6

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v2, v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getBounds(Landroid/graphics/RectF;F)V

    const/4 v4, 0x2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    :cond_36
    const/4 v4, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v4, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    const/4 v4, 0x0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_5a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    const/4 v4, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    const/4 v4, 0x1

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    const/4 v4, 0x4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v4, 0x1

    goto :goto_6b

    :cond_5a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v4, 0x2

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    :goto_6b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    const/4 v4, 0x6

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    const/4 v4, 0x3

    if-ne v0, v1, :cond_94

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    const/4 v4, 0x3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v4, 0x3

    goto :goto_a5

    :cond_94
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v4, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    :goto_a5
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v1

    const/4 v4, 0x4

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v4, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    const/4 v4, 0x4

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->applyCapOnPaint(Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->applyCapOnPaint(Landroid/graphics/Paint;)V

    const/4 v4, 0x3

    return-void
.end method

.method private updatePathRecreate()V
    .registers 11

    const/4 v9, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    const/4 v9, 0x7

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v9, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    return-void

    :cond_11
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v1

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v9, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v2

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$6;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_74

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v9, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->fixLastPoint(Z)V

    const/4 v9, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    const/4 v9, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v9, 0x7

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v9, 0x7

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v9, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    :cond_74
    return-void
.end method


# virtual methods
.method public addPointAfterSelected()V
    .registers 10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v8, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    const/4 v8, 0x7

    const/4 v1, 0x2

    if-ge v0, v1, :cond_c

    return-void

    :cond_c
    const/4 v8, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v8, 0x4

    goto :goto_23

    :cond_1d
    const/4 v0, 0x0

    goto :goto_23

    :cond_1f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_23
    if-eqz v0, :cond_d6

    new-instance v2, Landroid/graphics/PointF;

    const/4 v8, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v8, 0x1

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v8, 0x2

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v8, 0x7

    new-instance v3, Landroid/graphics/PointF;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v8, 0x4

    new-instance v4, Landroid/graphics/PointF;

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v8, 0x4

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v5, Landroid/graphics/PointF;

    const/4 v8, 0x4

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v8, 0x5

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v6, 0x3f000000    # 0.5f

    const/4 v8, 0x4

    invoke-static {v2, v4, v5, v3, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;

    move-result-object v2

    const/4 v3, 0x3

    aget-object v4, v2, v3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    aget-object v3, v2, v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint1(FF)V

    const/4 v3, 0x3

    const/4 v3, 0x1

    const/4 v8, 0x6

    aget-object v4, v2, v3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    const/4 v8, 0x5

    aget-object v5, v2, v3

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint2(FF)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    new-instance v4, Landroid/graphics/PointF;

    const/4 v8, 0x2

    const/4 v5, 0x0

    const/4 v8, 0x5

    aget-object v6, v2, v5

    iget v6, v6, Landroid/graphics/PointF;->x:F

    aget-object v5, v2, v5

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-direct {v4, v6, v5}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v5, Landroid/graphics/PointF;

    aget-object v6, v2, v1

    iget v6, v6, Landroid/graphics/PointF;->x:F

    aget-object v1, v2, v1

    const/4 v8, 0x5

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-direct {v5, v6, v1}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v1, Landroid/graphics/PointF;

    const/4 v8, 0x6

    const/4 v6, 0x4

    const/4 v8, 0x0

    aget-object v7, v2, v6

    const/4 v8, 0x0

    iget v7, v7, Landroid/graphics/PointF;->x:F

    aget-object v2, v2, v6

    iget v2, v2, Landroid/graphics/PointF;->y:F

    const/4 v8, 0x2

    invoke-direct {v1, v7, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-direct {v0, p0, v4, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v1, :cond_c0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v8, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v8, 0x4

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :cond_c0
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v1, :cond_d0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :cond_d0
    const/4 v8, 0x1

    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    :cond_d6
    return-void
.end method

.method public addPointLast(Landroid/graphics/PointF;)Z
    .registers 7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v4, 0x4

    if-eqz v0, :cond_9

    const/4 v4, 0x3

    const/4 p1, 0x0

    const/4 v4, 0x1

    return p1

    :cond_9
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_1b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    const/4 v4, 0x4

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-static {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$1000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;FF)V

    const/4 v4, 0x0

    goto :goto_74

    :cond_1b
    const/4 v4, 0x7

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x5

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v4, 0x5

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v1, :cond_46

    const v1, 0x3e19999a    # 0.15f

    invoke-static {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const v2, 0x3f59999a    # 0.85f

    invoke-static {v0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    goto :goto_68

    :cond_46
    new-instance v1, Landroid/graphics/PointF;

    const/4 v4, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v4, 0x5

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v4, 0x0

    invoke-static {v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v4, 0x5

    const v2, 0x3f19999a    # 0.6f

    invoke-static {v0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    :goto_68
    const/4 v4, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    const/4 v4, 0x6

    invoke-static {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    :goto_74
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    const/4 v4, 0x5

    const/4 p1, 0x1

    return p1
.end method

.method public addToArrayList(Ljava/util/ArrayList;Z)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    const/4 v1, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Ljava/util/ArrayList;)V

    invoke-virtual {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    return-void
.end method

.method public close(Z)V
    .registers 4

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v1, 0x5

    const/4 v0, 0x1

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->fixLastPoint(Z)V

    const/4 v1, 0x0

    goto :goto_12

    :cond_d
    const/4 p1, 0x4

    const/4 p1, 0x0

    const/4 v1, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    :goto_12
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    const/4 v1, 0x7

    return-void
.end method

.method public commitTransforms(Z)V
    .registers 5

    const/4 v0, 0x0

    const/16 v1, 0x64

    if-eqz p1, :cond_a

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    goto :goto_10

    :cond_a
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->scale(I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->rotate(I)V

    :goto_10
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz p1, :cond_1b

    const/4 v2, 0x5

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_1b
    const/4 v2, 0x5

    return-void
.end method

.method public copy(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;F)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-direct {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    const/4 v2, 0x1

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->copyFrom(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;F)V

    const/4 p1, 0x1

    const/4 v2, 0x5

    iput-boolean p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v2, 0x3

    iput-boolean p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object p1

    const/4 v2, 0x7

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/4 v2, 0x4

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    return-object v0
.end method

.method public dataFromStringArrayList(Ljava/util/ArrayList;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v8, 0x7

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dataFromStringArrayList(Ljava/util/ArrayList;FFFFFF)V

    return-void
.end method

.method public dataFromStringArrayList(Ljava/util/ArrayList;FFFFFF)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;FFFFFF)V"
        }
    .end annotation

    move-object v8, p0

    move-object v9, p1

    move-object v9, p1

    if-eqz v9, :cond_99

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_99

    :cond_d
    iget-object v0, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->clear()V

    const/4 v0, 0x5

    const/4 v0, 0x0

    const/4 v10, 0x6

    const/4 v10, 0x0

    :goto_16
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v10, v0, :cond_92

    iget-object v11, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    invoke-virtual {p1, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, p2

    mul-float v0, v0, p6

    add-float v2, v0, p4

    add-int/lit8 v0, v10, 0x1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    add-float v0, v0, p3

    mul-float v0, v0, p7

    add-float v3, v0, p5

    add-int/lit8 v0, v10, 0x2

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, p2

    mul-float v0, v0, p6

    add-float v4, v0, p4

    add-int/lit8 v0, v10, 0x3

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    add-float v0, v0, p3

    mul-float v0, v0, p7

    add-float v5, v0, p5

    add-int/lit8 v0, v10, 0x4

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v0, p2

    mul-float v0, v0, p6

    add-float v6, v0, p4

    add-int/lit8 v0, v10, 0x5

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    add-float v0, v0, p3

    mul-float v0, v0, p7

    add-float v7, v0, p5

    move-object v0, v12

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    invoke-static {v11, v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    add-int/lit8 v10, v10, 0x6

    goto :goto_16

    :cond_92
    const/4 v0, 0x0

    const/4 v0, 0x1

    iput-boolean v0, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    :cond_99
    :goto_99
    return-void
.end method

.method doDefaultPreset(Landroid/graphics/PointF;F)V
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getDefaultElements(Landroid/graphics/PointF;F)[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->clear()V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-static {p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    const/4 v2, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v1, 0x4

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-static {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v2, 0x6

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void
.end method

.method doDefaultPresetMask(Landroid/graphics/RectF;F)V
    .registers 24

    move-object/from16 v8, p0

    move-object/from16 v0, p1

    iget-object v1, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->clear()V

    iget v9, v0, Landroid/graphics/RectF;->left:F

    iget v1, v0, Landroid/graphics/RectF;->top:F

    sub-float v10, v1, p2

    iget v11, v0, Landroid/graphics/RectF;->right:F

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v12, v0, p2

    sub-float v13, v11, v9

    sub-float v14, v12, v10

    iget-object v0, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-static {v0, v9, v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$1000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;FF)V

    iget-object v15, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const v0, 0x3f333333    # 0.7f

    mul-float v0, v0, v14

    add-float v16, v10, v0

    const v0, 0x3e4ccccd    # 0.2f

    mul-float v0, v0, v13

    add-float v4, v9, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float v1, v14, v0

    add-float v17, v10, v1

    add-float v1, v11, v9

    mul-float v18, v1, v0

    add-float v1, v10, v12

    mul-float v19, v1, v0

    move-object v0, v7

    move-object v0, v7

    move-object/from16 v1, p0

    move v2, v9

    move/from16 v3, v16

    move/from16 v3, v16

    move/from16 v5, v17

    move/from16 v6, v18

    move/from16 v20, v10

    move-object v10, v7

    move-object v10, v7

    move/from16 v7, v19

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    invoke-static {v15, v10}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    iget-object v10, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const v0, 0x3f4ccccd    # 0.8f

    mul-float v13, v13, v0

    add-float/2addr v9, v13

    move-object v0, v15

    move v2, v9

    move/from16 v3, v17

    move v4, v11

    move/from16 v5, v16

    move v6, v11

    move v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    invoke-static {v10, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    iget-object v10, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const v0, 0x3fa66666    # 1.3f

    mul-float v14, v14, v0

    add-float v3, v20, v14

    const/high16 v0, 0x41300000    # 11.0f

    mul-float v12, v12, v0

    sub-float v12, v12, v20

    const v0, 0x3dcccccd    # 0.1f

    mul-float v7, v12, v0

    move-object v0, v13

    move v2, v11

    move v4, v9

    move v5, v7

    move/from16 v6, v18

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    invoke-static {v10, v13}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    iget-object v0, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v0, 0x0

    const/4 v0, 0x1

    iput-boolean v0, v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void
.end method

.method dragCurrent(FF)V
    .registers 8

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->whole:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v2, 0x3

    const/4 v2, 0x1

    const/4 v4, 0x2

    if-ne v0, v1, :cond_47

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapEnabled()Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v4, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getCenteroid()Landroid/graphics/PointF;

    move-result-object v0

    const/4 v4, 0x7

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v3, p1

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result p1

    const/4 v4, 0x2

    iget v1, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget v3, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr v3, p2

    invoke-virtual {v1, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result p2

    const/4 v4, 0x7

    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, v0

    :cond_35
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;

    const/4 v4, 0x4

    invoke-direct {v1, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FF)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    const/4 v4, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void

    :cond_47
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_4d

    const/4 v4, 0x3

    return-void

    :cond_4d
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$7;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$customBezier$DragTarget:[I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v2, :cond_e6

    const/4 v4, 0x7

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c3

    const/4 v1, 0x3

    const/4 v4, 0x6

    if-eq v0, v1, :cond_64

    const/4 v4, 0x2

    goto/16 :goto_16d

    :cond_64
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x1

    if-eqz v0, :cond_94

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v4, 0x0

    add-float/2addr v1, p1

    const/4 v4, 0x5

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v4, 0x0

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    const/4 v4, 0x1

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    goto/16 :goto_16d

    :cond_94
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v4, 0x2

    if-eqz v0, :cond_16d

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v4, 0x2

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x4

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    add-float/2addr v1, p1

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    const/4 v4, 0x7

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v4, 0x5

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    goto/16 :goto_16d

    :cond_c3
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_cd

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_16d

    :cond_cd
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    add-float/2addr v1, p1

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    const/4 v4, 0x7

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    goto/16 :goto_16d

    :cond_e6
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x7

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    add-float/2addr v0, p1

    const/4 v4, 0x4

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    sub-float/2addr p1, v0

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    add-float/2addr v0, p2

    const/4 v4, 0x7

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v4, 0x6

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v4, 0x5

    add-float/2addr v1, p1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x7

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    add-float/2addr v1, p2

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_122

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v4, 0x5

    if-eqz v0, :cond_133

    :cond_122
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v4, 0x6

    add-float/2addr v1, p1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x4

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v4, 0x6

    add-float/2addr v1, p2

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    :cond_133
    const/4 v4, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_152

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x4

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    add-float/2addr v1, p1

    const/4 v4, 0x3

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float/2addr v0, p2

    const/4 v4, 0x0

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v4, 0x1

    goto :goto_16d

    :cond_152
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_16d

    const/4 v4, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v4, 0x0

    add-float/2addr v1, p1

    const/4 v4, 0x5

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v4, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v4, 0x7

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float/2addr v0, p2

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    :cond_16d
    :goto_16d
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void
.end method

.method public drawPath(Landroid/graphics/Canvas;)V
    .registers 5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePaint()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/4 v2, 0x1

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v2, 0x5

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    const/4 v2, 0x3

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_18
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    const/4 v2, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public drawPathPoints(Landroid/graphics/Canvas;ZZF)V
    .registers 16

    const/4 v10, 0x2

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result p4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    return-void

    :cond_10
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    const/4 v10, 0x5

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    const/4 v10, 0x6

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    div-float v5, v2, p4

    const/4 v10, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    div-float v5, v3, p4

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v10, 0x4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    const v5, 0x3fb33333    # 1.4f

    const/4 v10, 0x7

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz p3, :cond_42

    const/4 v10, 0x1

    const v7, 0x3fb33333    # 1.4f

    const/4 v10, 0x3

    goto :goto_44

    :cond_42
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_44
    mul-float v7, v7, p4

    div-float/2addr v4, v7

    const/4 v10, 0x1

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    if-eqz p3, :cond_50

    const/4 v10, 0x0

    goto :goto_52

    :cond_50
    const/high16 v5, 0x3f800000    # 1.0f

    :goto_52
    const/4 v10, 0x0

    mul-float p4, p4, v5

    div-float/2addr v4, p4

    const/4 v10, 0x3

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    if-eqz p2, :cond_141

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz p2, :cond_141

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v10, 0x3

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v10, 0x7

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eq p2, p4, :cond_141

    const/4 v10, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v10, 0x1

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez p2, :cond_78

    const/4 v10, 0x3

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz p2, :cond_b2

    :cond_78
    const/4 v10, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v5, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v10, 0x7

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v6, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v10, 0x3

    iget v7, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v8, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    if-eqz p3, :cond_91

    const/4 v10, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    goto :goto_93

    :cond_91
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    :goto_93
    move-object v9, p2

    move-object v4, p1

    const/4 v10, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v10, 0x5

    iget p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget p4, p4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v10, 0x4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    const/4 v10, 0x4

    if-eqz p3, :cond_ab

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    goto :goto_ae

    :cond_ab
    const/4 v10, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    :goto_ae
    const/4 v10, 0x3

    invoke-virtual {p1, p2, p4, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_b2
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz p2, :cond_fb

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v5, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v6, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v10, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v7, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v10, 0x1

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v10, 0x6

    iget v8, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    if-eqz p3, :cond_d5

    const/4 v10, 0x6

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    goto :goto_d7

    :cond_d5
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    :goto_d7
    move-object v9, p2

    move-object v4, p1

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v10, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget p4, p4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v10, 0x1

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    if-eqz p3, :cond_f4

    const/4 v10, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    const/4 v10, 0x5

    goto :goto_f6

    :cond_f4
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    :goto_f6
    const/4 v10, 0x7

    invoke-virtual {p1, p2, p4, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_141

    :cond_fb
    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz p2, :cond_141

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v5, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v6, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v10, 0x0

    iget v7, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v10, 0x4

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v10, 0x0

    iget v8, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    if-eqz p3, :cond_11b

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    goto :goto_11d

    :cond_11b
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    :goto_11d
    move-object v9, p2

    move-object v9, p2

    move-object v4, p1

    move-object v4, p1

    const/4 v10, 0x3

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v10, 0x1

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget p4, p4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v10, 0x3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    if-eqz p3, :cond_13c

    const/4 v10, 0x7

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    const/4 v10, 0x0

    goto :goto_13e

    :cond_13c
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    :goto_13e
    invoke-virtual {p1, p2, p4, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_141
    :goto_141
    const/4 v10, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v10, 0x4

    new-instance p4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;

    const/4 v10, 0x0

    invoke-direct {p4, p0, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;ZLandroid/graphics/Canvas;)V

    invoke-virtual {p2, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v10, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v10, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    return-void
.end method

.method public getCount()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    const/4 v1, 0x7

    return v0
.end method

.method public getCurrRot()I
    .registers 3

    const/4 v1, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    return v0
.end method

.method public getCurrScale()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    return v0
.end method

.method public getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    return-object v0
.end method

.method public getPath()Landroid/graphics/Path;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    return-object v0
.end method

.method public getSelectedIndex()I
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_5
    const/4 v2, 0x5

    if-eqz v0, :cond_10

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v2, 0x2

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v2, 0x6

    goto :goto_5

    :cond_10
    const/4 v2, 0x5

    const/4 v0, -0x1

    return v0
.end method

.method public isStillDefault(Landroid/graphics/PointF;F)Z
    .registers 6

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getDefaultElements(Landroid/graphics/PointF;F)[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v0, 0x6

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->contains(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Z

    move-result p2

    const/4 v2, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x5

    if-eqz p2, :cond_1f

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    aget-object p1, p1, v1

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->contains(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Z

    move-result p1

    const/4 v2, 0x2

    if-eqz p1, :cond_1f

    const/4 v0, 0x1

    :cond_1f
    return v0
.end method

.method public removeSelected()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->remove(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v0

    const/4 v2, 0x3

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v0, 0x1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x4

    xor-int/2addr v0, v1

    const/4 v2, 0x5

    return v0
.end method

.method public resetDragTarget()V
    .registers 3

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->none:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void
.end method

.method public rotate(I)V
    .registers 5

    const/4 v2, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    sub-int v0, p1, v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    if-nez p1, :cond_13

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getCenteroid()Landroid/graphics/PointF;

    move-result-object p1

    :cond_13
    const/4 v2, 0x7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;I)V

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    const/4 v2, 0x5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePathRecreate()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz p1, :cond_2c

    const/4 v2, 0x5

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_2c
    const/4 v2, 0x2

    return-void
.end method

.method public scale(I)V
    .registers 5

    int-to-float v0, p1

    const/4 v2, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    if-nez p1, :cond_13

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getCenteroid()Landroid/graphics/PointF;

    move-result-object p1

    :cond_13
    const/4 v2, 0x5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;

    const/4 v2, 0x6

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;F)V

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePathRecreate()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    const/4 v2, 0x1

    if-eqz p1, :cond_2c

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_2c
    return-void
.end method

.method public selectMe()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v1, 0x7

    return-void
.end method

.method public selectPoint(FFF)Z
    .registers 9

    const/high16 v0, 0x40400000    # 3.0f

    const/4 v4, 0x7

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v0

    :goto_d
    if-eqz v0, :cond_48

    const/4 v4, 0x5

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v4, 0x6

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/4 v4, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    div-float/2addr v2, p3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v2, v2, v3

    cmpg-float v1, v1, v2

    const/4 v4, 0x6

    if-gtz v1, :cond_45

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    sub-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/4 v4, 0x1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    div-float/2addr v2, p3

    mul-float v2, v2, v3

    const/4 v4, 0x4

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_45

    const/4 v4, 0x4

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    const/4 v4, 0x7

    if-eqz p1, :cond_42

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_42
    const/4 v4, 0x4

    const/4 p1, 0x1

    return p1

    :cond_45
    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_d

    :cond_48
    const/4 p1, 0x0

    return p1
.end method

.method public setDragTarget(FFF)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v1, Landroid/graphics/PointF;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v4, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v1, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v0, 0x40400000    # 3.0f

    const/4 v4, 0x3

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p3

    const/4 v4, 0x5

    iget v0, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, p1

    const/4 v4, 0x7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v4, 0x3

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    const/4 v4, 0x4

    div-float/2addr v2, p3

    const/4 v4, 0x3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v2, v2, v3

    const/4 v4, 0x4

    cmpg-float v0, v0, v2

    if-gez v0, :cond_47

    iget v0, v1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    div-float/2addr v1, p3

    mul-float v1, v1, v3

    cmpg-float p3, v0, v1

    if-gez p3, :cond_47

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v4, 0x2

    goto/16 :goto_da

    :cond_47
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x5

    const/4 v0, 0x0

    const/4 v4, 0x7

    if-nez p3, :cond_58

    iget-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz p3, :cond_55

    goto :goto_58

    :cond_55
    move-object p3, v0

    const/4 v4, 0x1

    goto :goto_68

    :cond_58
    :goto_58
    const/4 v4, 0x1

    new-instance p3, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v4, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v4, 0x7

    invoke-direct {p3, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    :goto_68
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x6

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v1, :cond_88

    const/4 v4, 0x7

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v1, :cond_9b

    const/4 v4, 0x1

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v4, 0x3

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_9b

    :cond_88
    new-instance v0, Landroid/graphics/PointF;

    const/4 v4, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v4, 0x7

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    :cond_9b
    :goto_9b
    const/4 v4, 0x0

    if-nez p3, :cond_a8

    if-nez v0, :cond_a8

    const/4 v4, 0x0

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v4, 0x6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v4, 0x1

    goto :goto_da

    :cond_a8
    const/4 v4, 0x4

    if-nez p3, :cond_b3

    const/4 v4, 0x5

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v4, 0x3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v4, 0x6

    goto :goto_da

    :cond_b3
    if-nez v0, :cond_ba

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    goto :goto_da

    :cond_ba
    const/4 v4, 0x1

    iget v1, p3, Landroid/graphics/PointF;->x:F

    const/4 v4, 0x3

    iget p3, p3, Landroid/graphics/PointF;->y:F

    const/4 v4, 0x5

    invoke-static {v1, p3, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(FFFF)F

    move-result p3

    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-static {v1, v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(FFFF)F

    move-result p1

    const/4 v4, 0x0

    cmpg-float p1, p3, p1

    if-gez p1, :cond_d5

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    goto :goto_d7

    :cond_d5
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    :goto_d7
    const/4 v4, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    :goto_da
    return-void
.end method

.method public setDragTarget(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;)V
    .registers 3

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v0, 0x4

    return-void
.end method

.method public setDragWhole()V
    .registers 3

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->whole:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragTarget(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;)V

    const/4 v1, 0x6

    return-void
.end method

.method setStyleForMask()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v2

    const/4 v4, 0x7

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_width(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const v2, -0xbbbbbc

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_color(I)V

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_color(I)V

    const/4 v0, 0x0

    const/4 v4, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/16 v0, 0xff

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    return-object p0
.end method

.method setStyleFromBundle(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fromBundle(Landroid/os/Bundle;)V

    const-string v0, "2zKd"

    const-string v0, "Kzd2"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const-string v0, "sQ16"

    const-string v0, "Qs16"

    const/4 v1, 0x3

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    const-string v0, "lAc1"

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToBool(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x6

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    return-object p0
.end method

.method styleToBundle()Landroid/os/Bundle;
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v3, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    const/4 v3, 0x7

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->boolToString(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "lAc1"

    const/4 v3, 0x4

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/4 v3, 0x5

    const-string v2, "Kzd2"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v3, 0x7

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    const/4 v3, 0x3

    const-string v2, "Qs16"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public updatePath()V
    .registers 13

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v11, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_d

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    :cond_d
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    const/4 v11, 0x0

    if-eqz v0, :cond_16

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePathRecreate()V

    goto :goto_4e

    :cond_16
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    const/4 v11, 0x2

    if-nez v0, :cond_4e

    const/4 v11, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$900(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v0

    const/4 v11, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3b

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    const/4 v11, 0x2

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v11, 0x3

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual {v2, v3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_4e

    :cond_3b
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    const/4 v11, 0x5

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v11, 0x4

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    :cond_4e
    :goto_4e
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz v0, :cond_5e

    const/4 v11, 0x4

    invoke-interface {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_5e
    const/4 v11, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$1)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->scale(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

.field final synthetic val$factorF:F


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;F)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->val$factorF:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->getControlP1()Landroid/graphics/PointF;

    move-result-object v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->val$factorF:F

    const/4 v3, 0x6

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint1(Landroid/graphics/PointF;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->getControlP2()Landroid/graphics/PointF;

    move-result-object v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->val$factorF:F

    const/4 v3, 0x1

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint2(Landroid/graphics/PointF;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v3, 0x4

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->getPoint()Landroid/graphics/PointF;

    move-result-object v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;->val$factorF:F

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setPoint(Landroid/graphics/PointF;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$2)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->rotate(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

.field final synthetic val$relativeAngle:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->val$relativeAngle:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->getControlP1()Landroid/graphics/PointF;

    move-result-object v0

    const/4 v3, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->val$relativeAngle:I

    const/4 v3, 0x1

    int-to-float v2, v2

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint1(Landroid/graphics/PointF;)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->getControlP2()Landroid/graphics/PointF;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->val$relativeAngle:I

    int-to-float v2, v2

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint2(Landroid/graphics/PointF;)V

    const/4 v3, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->getPoint()Landroid/graphics/PointF;

    move-result-object v0

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v3, 0x3

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;->val$relativeAngle:I

    int-to-float v2, v2

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setPoint(Landroid/graphics/PointF;)V

    const/4 v3, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$3)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addToArrayList(Ljava/util/ArrayList;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

.field final synthetic val$arr:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Ljava/util/ArrayList;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;->val$arr:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 7

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;->val$arr:Ljava/util/ArrayList;

    const/4 v1, 0x7

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v4, 0x6

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    const/4 v3, 0x1

    aput-object v2, v1, v3

    const/4 v4, 0x0

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v4, 0x3

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v1, v3

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v4, 0x6

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x6

    const/4 v3, 0x4

    aput-object v2, v1, v3

    const/4 v4, 0x6

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-static {p1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x4

    const/4 v2, 0x5

    aput-object p1, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v4, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$4)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dragCurrent(FF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

.field final synthetic val$finalDx:F

.field final synthetic val$finalDy:F


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FF)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDx:F

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDy:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDx:F

    add-float/2addr v0, v1

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v2, 0x6

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v2, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDx:F

    add-float/2addr v0, v1

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDx:F

    add-float/2addr v0, v1

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDy:F

    const/4 v2, 0x5

    add-float/2addr v0, v1

    const/4 v2, 0x7

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v2, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDy:F

    add-float/2addr v0, v1

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v2, 0x5

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;->val$finalDy:F

    const/4 v2, 0x1

    add-float/2addr v0, v1

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$5)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->drawPathPoints(Landroid/graphics/Canvas;ZZF)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

.field final synthetic val$canvas:Landroid/graphics/Canvas;

.field final synthetic val$invert:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;ZLandroid/graphics/Canvas;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$invert:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$canvas:Landroid/graphics/Canvas;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 9

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$invert:Z

    const/4 v1, 0x2

    const/4 v1, 0x0

    const/4 v6, 0x0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getCount()I

    move-result v0

    const/4 v2, 0x1

    const/4 v6, 0x7

    if-le v0, v2, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_31

    const/4 v6, 0x3

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_22

    iget-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v6, 0x1

    goto :goto_31

    :cond_22
    const/4 v6, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v6, 0x0

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v6, 0x4

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :cond_31
    :goto_31
    if-eqz v1, :cond_d5

    new-instance v0, Landroid/graphics/PointF;

    const/4 v6, 0x6

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v4, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v6, 0x3

    new-instance v3, Landroid/graphics/PointF;

    iget v4, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v6, 0x6

    iget v5, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v4, Landroid/graphics/PointF;

    iget v5, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v4, v5, v1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v6, 0x2

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {v0, v2, v3, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;

    move-result-object v1

    const/4 v6, 0x7

    const/4 v2, 0x4

    aget-object v1, v1, v2

    const/4 v2, 0x0

    const/4 v6, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v6, 0x4

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$200(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)F

    move-result v3

    const/high16 v4, 0x40200000    # 2.5f

    mul-float v3, v3, v4

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v1

    const/4 v6, 0x7

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-static {v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v2

    const/high16 v3, -0x3d4c0000    # -90.0f

    invoke-static {v1, v0, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v6, 0x0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$300(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v3

    const/4 v6, 0x5

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v3

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isDarkColor(I)Z

    move-result v3

    const/4 v6, 0x6

    if-nez v3, :cond_aa

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v6, 0x6

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$400(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v6, 0x6

    const/16 v4, 0xe6

    const/16 v5, 0xff

    invoke-static {v4, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    :cond_aa
    const/4 v6, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$canvas:Landroid/graphics/Canvas;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v6, 0x7

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$500(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Path;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v4, v2, v1, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$600(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;)Landroid/graphics/Path;

    move-result-object v0

    const/4 v6, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$400(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$400(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;

    move-result-object v0

    const/16 v1, 0x64

    const/4 v2, 0x0

    const/4 v6, 0x2

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    const/4 v6, 0x3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_d5
    const/4 v6, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$canvas:Landroid/graphics/Canvas;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v6, 0x5

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v6, 0x6

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v6, 0x0

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$200(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v4, :cond_ee

    const/high16 v4, 0x3f000000    # 0.5f

    goto :goto_f0

    :cond_ee
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_f0
    mul-float v3, v3, v4

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$invert:Z

    const/4 v6, 0x2

    if-eqz v4, :cond_ff

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$700(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;

    move-result-object v4

    const/4 v6, 0x3

    goto :goto_105

    :cond_ff
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$400(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;

    move-result-object v4

    :goto_105
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$invert:Z

    if-nez v0, :cond_138

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v6, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v6, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v6, 0x2

    if-ne v0, p1, :cond_138

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_138

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->val$canvas:Landroid/graphics/Canvas;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v6, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$200(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)F

    move-result v2

    const/4 v6, 0x5

    const/high16 v3, 0x3fc00000    # 1.5f

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->access$800(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;

    move-result-object v3

    const/4 v6, 0x3

    invoke-virtual {v0, v1, p1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_138
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$6)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePathRecreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 11

    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    const/4 v8, 0x1

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v8, 0x1

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget v4, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v8, 0x7

    iget v5, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v8, 0x0

    iget v6, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v7, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.AnonymousClass7 (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$7)
.class synthetic Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$7;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$customBezier$DragTarget:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$7;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$customBezier$DragTarget:[I

    :try_start_9
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$7;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$customBezier$DragTarget:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_14

    :catch_14
    :try_start_14
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$7;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$customBezier$DragTarget:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$7;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$customBezier$DragTarget:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_2a} :catch_2a

    :catch_2a
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.CubicAction (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$CubicAction)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "CubicAction"
.end annotation


# virtual methods
.method public abstract doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.DragTarget (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$DragTarget)
.class final enum Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "DragTarget"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

.field public static final enum currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

.field public static final enum nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

.field public static final enum none:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

.field public static final enum prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

.field public static final enum whole:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v1, 0x0

    const-string v2, "prevP"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v2, 0x1

    const-string v3, "currP"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v3, 0x2

    const-string v4, "nextP"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v4, 0x3

    const-string v5, "whole"

    invoke-direct {v0, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->whole:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v5, 0x4

    const-string v6, "none"

    invoke-direct {v0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->none:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    aput-object v6, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    aput-object v1, v0, v3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->whole:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    aput-object v1, v0, v4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->none:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    aput-object v1, v0, v5

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.OnBezierListener (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$OnBezierListener)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "OnBezierListener"
.end annotation


# virtual methods
.method public abstract pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.cubicToElement (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$cubicToElement)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "cubicToElement"
.end annotation


# instance fields
.field public next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

.field public prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

.field public x1:F

.field public x2:F

.field public x3:F

.field public y1:F

.field public y2:F

.field public y3:F


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V
    .registers 15

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-object v0, p0

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    move v6, p7

    invoke-virtual/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->set(FFFFFF)V

    return-void
.end method

.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 13

    iget v2, p2, Landroid/graphics/PointF;->x:F

    iget v3, p2, Landroid/graphics/PointF;->y:F

    iget v4, p3, Landroid/graphics/PointF;->x:F

    iget v5, p3, Landroid/graphics/PointF;->y:F

    iget v6, p4, Landroid/graphics/PointF;->x:F

    iget v7, p4, Landroid/graphics/PointF;->y:F

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    return-void
.end method

.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;F)V
    .registers 13

    iget v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    add-float v3, v0, p3

    iget v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float v4, v0, p3

    iget v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    add-float v5, v0, p3

    iget v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    add-float v6, v0, p3

    iget v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    add-float v7, v0, p3

    iget p2, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    add-float v8, p2, p3

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    return-void
.end method


# virtual methods
.method compare(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Z
    .registers 7

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    if-eqz p1, :cond_3c

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v4, 0x7

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v4, 0x7

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3c

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v4, 0x3

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    cmpl-float v0, v0, v1

    const/4 v4, 0x4

    if-nez v0, :cond_3c

    const/4 v4, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    cmpl-float v2, v0, v1

    const/4 v4, 0x5

    if-nez v2, :cond_3c

    const/4 v4, 0x3

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v4, 0x5

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    cmpl-float v2, v2, v3

    if-nez v2, :cond_3c

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v4, 0x6

    cmpl-float p1, v2, p1

    if-nez p1, :cond_3c

    const/4 v4, 0x0

    cmpl-float p1, v0, v1

    if-nez p1, :cond_3c

    const/4 p1, 0x1

    goto :goto_3e

    :cond_3c
    const/4 v4, 0x1

    const/4 p1, 0x0

    :goto_3e
    return p1
.end method

.method getControlP1()Landroid/graphics/PointF;
    .registers 5

    new-instance v0, Landroid/graphics/PointF;

    const/4 v3, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method getControlP2()Landroid/graphics/PointF;
    .registers 5

    new-instance v0, Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method getPoint()Landroid/graphics/PointF;
    .registers 5

    new-instance v0, Landroid/graphics/PointF;

    const/4 v3, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v3, 0x6

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public set(FFFFFF)V
    .registers 8

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    const/4 v0, 0x2

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v0, 0x6

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v0, 0x5

    return-void
.end method

.method public setControlPoint1(FF)V
    .registers 4

    const/4 v0, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v0, 0x0

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    return-void
.end method

.method public setControlPoint1(Landroid/graphics/PointF;)V
    .registers 4

    iget v0, p1, Landroid/graphics/PointF;->x:F

    const/4 v1, 0x3

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint1(FF)V

    return-void
.end method

.method public setControlPoint2(FF)V
    .registers 4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    const/4 v0, 0x0

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    return-void
.end method

.method public setControlPoint2(Landroid/graphics/PointF;)V
    .registers 4

    iget v0, p1, Landroid/graphics/PointF;->x:F

    const/4 v1, 0x0

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint2(FF)V

    return-void
.end method

.method public setPoint(FF)V
    .registers 4

    const/4 v0, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v0, 0x3

    return-void
.end method

.method public setPoint(Landroid/graphics/PointF;)V
    .registers 4

    const/4 v1, 0x4

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setPoint(FF)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier.cubicToList (com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier$cubicToList)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "cubicToList"
.end annotation


# instance fields
.field root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

.field tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getFirst()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object p0

    const/4 v0, 0x7

    return-object p0
.end method

.method static synthetic access$1000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;FF)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(FF)V

    return-void
.end method

.method static synthetic access$900(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getLast()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object p0

    return-object p0
.end method

.method private add(FF)V
    .registers 13

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v9, 0x6

    const/4 v2, 0x0

    const/4 v9, 0x5

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v5, 0x0

    move-object v0, v8

    const/4 v9, 0x4

    move v6, p1

    move v7, p2

    const/4 v9, 0x7

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    const/4 v9, 0x4

    invoke-direct {p0, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    return-void
.end method

.method private add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x2

    if-eqz v0, :cond_e

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_1a

    :cond_e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v1, 0x1

    iput-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_1a
    return-void
.end method

.method private getFirst()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    return-object v0
.end method

.method private getLast()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v1, 0x0

    return-object v0
.end method

.method private recCount(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)I
    .registers 3

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_4
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->recCount(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)I

    move-result p1

    const/4 v0, 0x4

    add-int/lit8 p1, p1, 0x1

    return p1
.end method


# virtual methods
.method clear()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x4

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    return-void
.end method

.method contains(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Z
    .registers 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_3
    if-eqz v0, :cond_13

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->compare(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Z

    move-result v1

    const/4 v2, 0x6

    if-eqz v1, :cond_f

    const/4 v2, 0x0

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 v2, 0x4

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_3

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method copyFrom(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;F)V
    .registers 6

    const/4 v2, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    const/4 v2, 0x4

    if-eqz v0, :cond_9

    return-void

    :cond_9
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_b
    const/4 v2, 0x2

    if-eqz p1, :cond_1d

    const/4 v2, 0x1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-direct {v0, v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;F)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_b

    :cond_1d
    return-void
.end method

.method public count()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->recCount(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)I

    move-result v0

    const/4 v1, 0x3

    return v0
.end method

.method fixLastPoint(Z)V
    .registers 8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_98

    const/4 v5, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eq v0, v1, :cond_98

    if-nez p1, :cond_3b

    const/4 v5, 0x7

    const/4 p1, 0x5

    new-array p1, p1, [F

    const/4 v1, 0x0

    const/4 v5, 0x4

    const/4 v2, 0x0

    aput v2, p1, v1

    const/4 v5, 0x7

    const/4 v1, 0x1

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    aput v0, p1, v1

    const/4 v0, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x1

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    aput v1, p1, v0

    const/4 v0, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    aput v1, p1, v0

    const/4 v0, 0x2

    const/4 v0, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    aput v1, p1, v0

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->checkEquality([F)Z

    move-result p1

    if-eqz p1, :cond_98

    :cond_3b
    new-instance p1, Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x3

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    invoke-direct {p1, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p1

    new-instance v0, Landroid/graphics/PointF;

    const/4 v5, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x0

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x4

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x5

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x6

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v0, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    const/4 v5, 0x7

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint1(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x4

    invoke-virtual {p1, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint2(FF)V

    :cond_98
    const/4 v5, 0x5

    return-void
.end method

.method public getBounds(Landroid/graphics/RectF;F)V
    .registers 11

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_d

    const/4 p2, 0x0

    const/4 v7, 0x3

    invoke-virtual {p1, p2, p2, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    return-void

    :cond_d
    const/4 v7, 0x6

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    sub-float/2addr v0, v1

    const/4 v7, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v7, 0x6

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    sub-float/2addr v2, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    add-float/2addr v3, v1

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v7, 0x3

    add-float/2addr v4, v1

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v7, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_29
    if-eqz v0, :cond_56

    const/4 v7, 0x1

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v2, p1, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x6

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    iget v3, p1, Landroid/graphics/RectF;->top:F

    const/4 v7, 0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v4, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v7, 0x5

    iget v5, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v7, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_29

    :cond_56
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_5a
    const/4 v7, 0x6

    if-eqz v0, :cond_ca

    new-instance v1, Landroid/graphics/PointF;

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v3, Landroid/graphics/PointF;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    const/4 v7, 0x5

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v4, Landroid/graphics/PointF;

    const/4 v7, 0x1

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v7, 0x4

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-static {v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->findExtremaCubicCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_90
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v7, 0x4

    if-eqz v2, :cond_c5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v7, 0x4

    check-cast v2, Landroid/graphics/PointF;

    iget v3, v2, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x5

    iget v4, p1, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget v4, v2, Landroid/graphics/PointF;->y:F

    iget v5, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const/4 v7, 0x2

    iget v5, v2, Landroid/graphics/PointF;->x:F

    iget v6, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v6, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {p1, v3, v4, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_90

    :cond_c5
    const/4 v7, 0x3

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v7, 0x5

    goto :goto_5a

    :cond_ca
    const/4 v7, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v7, 0x3

    if-eqz v0, :cond_14e

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    const/4 v7, 0x5

    const/4 v1, 0x1

    if-le v0, v1, :cond_14e

    new-instance v0, Landroid/graphics/PointF;

    const/4 v7, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    const/4 v7, 0x4

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v7, 0x6

    new-instance v1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v2, Landroid/graphics/PointF;

    const/4 v7, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v3, Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v7, 0x4

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->findExtremaCubicCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v7, 0x5

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14e

    const/4 v7, 0x0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    iget v2, v1, Landroid/graphics/PointF;->x:F

    iget v3, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v7, 0x7

    iget v3, v1, Landroid/graphics/PointF;->y:F

    iget v4, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget v4, v1, Landroid/graphics/PointF;->x:F

    iget v5, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v5, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p1, v2, v3, v4, v1}, Landroid/graphics/RectF;->set(FFFF)V

    goto :goto_11c

    :cond_14e
    neg-float p2, p2

    const/4 v7, 0x5

    invoke-virtual {p1, p2, p2}, Landroid/graphics/RectF;->inset(FF)V

    const/4 v7, 0x5

    return-void
.end method

.method getCenteroid()Landroid/graphics/PointF;
    .registers 8

    const/4 v6, 0x6

    new-instance v0, Landroid/graphics/PointF;

    const/4 v6, 0x4

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v1, :cond_c

    return-object v0

    :cond_c
    const/4 v2, 0x4

    const/4 v2, 0x0

    :goto_e
    if-eqz v1, :cond_25

    const/4 v6, 0x1

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v4, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    add-float/2addr v3, v4

    iget v4, v0, Landroid/graphics/PointF;->y:F

    iget v5, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    add-float/2addr v4, v5

    const/4 v6, 0x3

    invoke-virtual {v0, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v2, v3

    goto :goto_e

    :cond_25
    iget v1, v0, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x4

    div-float/2addr v1, v2

    const/4 v6, 0x2

    iget v3, v0, Landroid/graphics/PointF;->y:F

    div-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    return-object v0
.end method

.method isEmpty()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    const/4 v1, 0x2

    return v0
.end method

.method iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V
    .registers 4

    const/4 v1, 0x0

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    return-void
.end method

.method iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V
    .registers 4

    if-eqz p1, :cond_6

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_8

    :cond_6
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_8
    if-eqz p1, :cond_10

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;->doOn(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_8

    :cond_10
    return-void
.end method

.method public remove(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_4c

    const/4 v5, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_4c

    :cond_b
    const/4 v5, 0x0

    iget-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v1, :cond_13

    iget-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_15

    :cond_13
    iget-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_15
    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x6

    if-eqz v2, :cond_2e

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    const/4 v5, 0x7

    iget v4, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-virtual {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint1(FF)V

    const/4 v5, 0x0

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x0

    iput-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x5

    goto :goto_33

    :cond_2e
    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x5

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_33
    const/4 v5, 0x6

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v2, :cond_3f

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_45

    :cond_3f
    const/4 v5, 0x2

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x5

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_45
    const/4 v5, 0x3

    iput-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x1

    return-object v1

    :cond_4c
    :goto_4c
    return-object v0
.end method
