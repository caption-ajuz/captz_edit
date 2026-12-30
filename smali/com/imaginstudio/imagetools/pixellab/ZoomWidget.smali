###### Class com.imaginstudio.imagetools.pixellab.ZoomWidget (com.imaginstudio.imagetools.pixellab.ZoomWidget)
.class public Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;
.super Landroid/view/View;

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;,
        Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;
    }
.end annotation


# static fields
.field private static final MAX_ZOOM:F = 5.0f

.field private static final MIN_ZOOM:F = 1.0f

.field private static final TAG:Ljava/lang/String; = "ZoomLayout"


# instance fields
.field private bounds:Landroid/graphics/RectF;

.field private child:Landroid/view/View;

.field private dx:F

.field private dy:F

.field horScroll:Landroid/graphics/RectF;

.field horScrollArea:Landroid/graphics/RectF;

.field private lastScaleFactor:F

.field listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;",
            ">;"
        }
    .end annotation
.end field

.field private mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

.field pntBg:Landroid/graphics/Paint;

.field private prevDx:F

.field private prevDy:F

.field previewQuadrant:I

.field private scale:F

.field scaleDetector:Landroid/view/ScaleGestureDetector;

.field final scrollBarPadding:F

.field final scrollBarWidth:F

.field scrollPaint:Landroid/graphics/Paint;

.field scrollPaintBorder:Landroid/graphics/Paint;

.field private startX:F

.field private startY:F

.field private toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field verScroll:Landroid/graphics/RectF;

.field verScrollArea:Landroid/graphics/RectF;

.field zoomEnabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    const/16 v0, 0xa

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 v1, 0x3

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    const/16 p2, 0xa

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    const/4 p2, 0x4

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 p2, 0x0

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 v0, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    const/16 p2, 0xa

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    const/4 p2, 0x4

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 p2, 0x0

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 p3, 0x3

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->init(Landroid/content/Context;)V

    return-void
.end method

.method private applyScaleAndTranslation()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    return-void
.end method

.method private child()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    return-object v0
.end method

.method private init(Landroid/content/Context;)V
    .registers 6

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    const/4 v3, 0x2

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->pntBg:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->pntBg:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->pntBg:Landroid/graphics/Paint;

    const/16 v2, 0x64

    const/4 v3, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance v0, Landroid/view/ScaleGestureDetector;

    invoke-direct {v0, p1, p0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scaleDetector:Landroid/view/ScaleGestureDetector;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    const/4 v3, 0x7

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    const/4 v3, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    const/4 v3, 0x2

    const-string v0, "#a6a6a6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    const-string v0, "#69222222"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    const/4 v3, 0x0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    const/4 v3, 0x5

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    const/4 v3, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    const/4 v3, 0x1

    invoke-virtual {p0, p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private notifyScaleChanged()V
    .registers 5

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    const/4 v3, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x3

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 v3, 0x1

    invoke-interface {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;->zoomChanged(F)V

    goto :goto_8

    :cond_1d
    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    const/4 v3, 0x2

    if-eqz v0, :cond_29

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 v3, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->updateZoom(F)V

    :cond_29
    const/4 v3, 0x7

    return-void
.end method

.method private setPreviewQuadrant(FF)Z
    .registers 8

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result v1

    const/4 v4, 0x5

    int-to-float v1, v1

    const/4 v4, 0x6

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    const/4 v3, 0x1

    const/4 v4, 0x6

    cmpl-float p1, p1, v1

    if-lez p1, :cond_24

    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    const/4 v4, 0x1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_21

    const/4 p1, 0x2

    const/4 p1, 0x1

    goto :goto_33

    :cond_21
    const/4 p1, 0x4

    const/4 v4, 0x4

    goto :goto_33

    :cond_24
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    const/4 v4, 0x7

    cmpl-float p1, p2, p1

    if-lez p1, :cond_32

    const/4 p1, 0x2

    const/4 v4, 0x5

    goto :goto_33

    :cond_32
    const/4 p1, 0x3

    :goto_33
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    const/4 v4, 0x1

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    if-eq v0, p1, :cond_3b

    goto :goto_3c

    :cond_3b
    const/4 v3, 0x0

    :goto_3c
    return v3
.end method


# virtual methods
.method public addListener(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;)V
    .registers 4

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x2

    return-void
.end method

.method dpToPixels(I)F
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x6

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x2

    return p1
.end method

.method drawScrollBars(Landroid/graphics/Canvas;)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    const/4 v6, 0x6

    if-eqz v0, :cond_fd

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    const/4 v6, 0x0

    if-nez v0, :cond_d

    const/4 v6, 0x0

    goto/16 :goto_fd

    :cond_d
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v1, v2

    const/4 v6, 0x2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v6, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v6, 0x7

    cmpl-float v0, v2, v0

    const/4 v6, 0x4

    if-lez v0, :cond_dd

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/4 v6, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v6, 0x0

    sub-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v6, 0x5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    const/4 v6, 0x4

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    const/4 v6, 0x0

    int-to-float v1, v1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v6, 0x6

    div-float/2addr v0, v1

    mul-float v0, v0, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/4 v6, 0x7

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float/2addr v3, v4

    const/4 v6, 0x5

    div-float/2addr v3, v1

    div-float/2addr v3, v0

    const/high16 v0, -0x40800000    # -1.0f

    mul-float v3, v3, v0

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    const/4 v6, 0x5

    mul-float v3, v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v4, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v6, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    const/4 v6, 0x4

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    const/4 v6, 0x3

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-virtual {v3, v4, v2}, Landroid/graphics/RectF;->offset(FF)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v3

    const/4 v6, 0x0

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v4

    const/4 v6, 0x5

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    const/4 v6, 0x4

    int-to-float v4, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v4, v5

    const/4 v6, 0x1

    sub-float/2addr v3, v4

    div-float/2addr v3, v1

    mul-float v3, v3, v5

    const/4 v6, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    const/4 v6, 0x6

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/4 v6, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/4 v6, 0x3

    sub-float/2addr v4, v5

    const/4 v6, 0x3

    div-float/2addr v4, v1

    div-float/2addr v4, v3

    mul-float v4, v4, v0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    const/4 v6, 0x4

    mul-float v4, v4, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    const/4 v6, 0x2

    invoke-virtual {v0, v4, v2}, Landroid/graphics/RectF;->offset(FF)V

    :cond_dd
    const/4 v6, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    const/4 v6, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v6, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v6, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_fd
    :goto_fd
    return-void
.end method

.method public getViewOrigin()Landroid/graphics/PointF;
    .registers 8

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    add-float/2addr v2, v3

    const/4 v6, 0x1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v2, v3

    const/4 v6, 0x6

    sub-float/2addr v0, v2

    const/4 v6, 0x5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    const/4 v6, 0x4

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->inRange(FFF)F

    move-result v0

    const/4 v6, 0x5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v6, 0x0

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v1

    add-float/2addr v4, v5

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v4, v1

    sub-float/2addr v2, v4

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v1

    const/4 v6, 0x5

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v2, v3, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->inRange(FFF)F

    move-result v1

    const/4 v6, 0x2

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v2
.end method

.method public getZoomFactor()F
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    return v0
.end method

.method inRange(FFF)F
    .registers 5

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4

    const/4 v1, 0x6

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    if-eqz v0, :cond_10

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_10

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->drawScrollBars(Landroid/graphics/Canvas;)V

    :cond_10
    return-void
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .registers 6

    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    const/4 v3, 0x2

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    const-string v1, "onScale"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ZoomLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 v3, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x5

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_3a

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 v3, 0x2

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    cmpl-float v0, v0, v2

    if-nez v0, :cond_36

    goto :goto_3a

    :cond_36
    const/4 v3, 0x7

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    goto :goto_57

    :cond_3a
    :goto_3a
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    mul-float v0, v0, p1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/high16 v0, 0x3f800000    # 1.0f

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v3, 0x3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->notifyScaleChanged()V

    const/4 v3, 0x6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    :goto_57
    const/4 v3, 0x2

    const/4 p1, 0x1

    const/4 v3, 0x4

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .registers 4

    const-string p1, "ZoomLayout"

    const-string v0, "onScaleBegin"

    const/4 v1, 0x7

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    const/4 p1, 0x1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .registers 4

    const-string p1, "ZoomLayout"

    const-string v0, "neslnocSad"

    const-string v0, "onScaleEnd"

    const/4 v1, 0x7

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 8

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 v2, 0x6

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    if-nez p3, :cond_10

    new-instance p3, Landroid/graphics/RectF;

    const/4 v2, 0x5

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    :cond_10
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    if-nez p3, :cond_1b

    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    :cond_1b
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    if-nez p3, :cond_28

    const/4 v2, 0x1

    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    const/4 v2, 0x4

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    :cond_28
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 p4, 0x0

    const/4 p4, 0x0

    const/4 v2, 0x1

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result p2

    const/4 v2, 0x3

    int-to-float p2, p2

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    const/4 v2, 0x1

    sub-float/2addr p2, p3

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result p3

    const/4 v2, 0x5

    int-to-float p3, p3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p4, p2, p3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    const/high16 v0, 0x40000000    # 2.0f

    mul-float p3, p3, v0

    add-float/2addr p2, p3

    invoke-virtual {p1, p2, p4}, Landroid/graphics/RectF;->inset(FF)V

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    const/4 v2, 0x3

    neg-float p2, p2

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    sub-float/2addr p2, p3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result p3

    const/4 v2, 0x6

    int-to-float p3, p3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result v1

    const/4 v2, 0x7

    int-to-float v1, v1

    invoke-virtual {p1, p2, p4, p3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    const/4 v2, 0x5

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    const/4 v2, 0x3

    mul-float p3, p3, v0

    add-float/2addr p2, p3

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RectF;->inset(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    neg-float p2, p2

    invoke-virtual {p1, p2, p4}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 8

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    if-eqz p1, :cond_10d

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/4 v4, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-eqz p1, :cond_61

    if-eq p1, v1, :cond_52

    const/4 v2, 0x2

    if-eq p1, v2, :cond_35

    const/4 v2, 0x1

    const/4 v2, 0x5

    if-eq p1, v2, :cond_1c

    const/4 v4, 0x4

    const/4 v2, 0x6

    goto :goto_93

    :cond_1c
    const/4 v4, 0x7

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->ZOOM:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    const/4 v4, 0x4

    invoke-direct {p0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setPreviewQuadrant(FF)Z

    move-result p1

    const/4 v4, 0x7

    if-eqz p1, :cond_93

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    goto :goto_93

    :cond_35
    const/4 v4, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    if-ne p1, v2, :cond_93

    const/4 v4, 0x4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    const/4 v4, 0x4

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    const/4 v4, 0x3

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    goto :goto_93

    :cond_52
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    const/4 v4, 0x4

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    const/4 v4, 0x4

    goto :goto_93

    :cond_61
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_7e

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    const/4 v4, 0x0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    :cond_7e
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    const/4 v4, 0x4

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    const/4 v4, 0x5

    invoke-direct {p0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setPreviewQuadrant(FF)Z

    move-result p1

    const/4 v4, 0x0

    if-eqz p1, :cond_93

    const/4 v4, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    :cond_93
    :goto_93
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/4 v4, 0x2

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    if-ne p1, p2, :cond_a6

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    cmpl-float p1, p1, v0

    const/4 v4, 0x3

    if-gez p1, :cond_ad

    :cond_a6
    const/4 v4, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->ZOOM:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    if-ne p1, p2, :cond_10c

    :cond_ad
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object p1

    const/4 v4, 0x6

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    int-to-float p2, p2

    const/4 v4, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr p2, v0

    sub-float/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    const/4 v4, 0x7

    mul-float p1, p1, v0

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v4, 0x6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, p2

    mul-float v0, v0, v3

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    const/4 v4, 0x1

    neg-float v2, p1

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    neg-float p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v4, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v4, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->applyScaleAndTranslation()V

    :cond_10c
    return v1

    :cond_10d
    const/4 v4, 0x2

    const/4 p1, 0x0

    return p1
.end method

.method public resetZoom(Z)V
    .registers 6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 v3, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_17

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    cmpl-float v0, v0, v2

    const/4 v3, 0x1

    if-nez v0, :cond_17

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_69

    :cond_17
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->notifyScaleChanged()V

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x0

    const-wide/16 v1, 0xc8

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x3

    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    const/4 v3, 0x6

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_69
    const/4 v3, 0x1

    if-eqz p1, :cond_71

    const/4 p1, 0x5

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toggleZoom(Z)V

    :cond_71
    const/4 v3, 0x7

    return-void
.end method

.method public setChild(Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    return-void
.end method

.method public setNotifyOnChange(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    return-void
.end method

.method public setZoomLevel(F)V
    .registers 5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->notifyScaleChanged()V

    const/4 v2, 0x0

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    const/4 v2, 0x5

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    const-wide/16 v0, 0xc8

    const/4 v2, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public toggleZoom(Z)V
    .registers 4

    const/4 v1, 0x2

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    if-eq p1, v0, :cond_14

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    if-eqz v0, :cond_11

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->setZoomOn(Z)V

    :cond_11
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    :cond_14
    return-void
.end method

.method public toggleZoom()Z
    .registers 3

    const/4 v1, 0x2

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toggleZoom(Z)V

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    return v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ZoomWidget.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.ZoomWidget$1)
.class Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setZoomLevel(F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    const/4 v0, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    const/4 v0, 0x0

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 3

    const/4 v0, 0x3

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ZoomWidget.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.ZoomWidget$2)
.class Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 3

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ZoomWidget.Mode (com.imaginstudio.imagetools.pixellab.ZoomWidget$Mode)
.class final enum Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "Mode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

.field public static final enum DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

.field public static final enum NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

.field public static final enum ZOOM:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/4 v1, 0x0

    const-string v2, "NONE"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/4 v2, 0x1

    const-string v3, "DRAG"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/4 v3, 0x2

    const-string v4, "ZOOM"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->ZOOM:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    aput-object v4, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->ZOOM:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    aput-object v1, v0, v3

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x3

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/4 v1, 0x6

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ZoomWidget.OnZoomListener (com.imaginstudio.imagetools.pixellab.ZoomWidget$OnZoomListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnZoomListener"
.end annotation


# virtual methods
.method public abstract zoomChanged(F)V
.end method
