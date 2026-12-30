###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.cropView (com.imaginstudio.imagetools.pixellab.controls.widgets.cropView)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
    }
.end annotation


# instance fields
.field private _lastX:F

.field private _lastY:F

.field private bmpArea:Landroid/graphics/RectF;

.field cropArea:Landroid/graphics/RectF;

.field cropOverlayPath:Landroid/graphics/Path;

.field currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field draggingDist:F

.field handleRad:F

.field lowResBMP:Landroid/graphics/Bitmap;

.field path:Ljava/lang/String;

.field pntBG:Landroid/graphics/Paint;

.field private final pntBMP:Landroid/graphics/Paint;

.field private final pntBounds:Landroid/graphics/Paint;

.field pntCropOverLay:Landroid/graphics/Paint;

.field stroke:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->dpToPixels(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->dpToPixels(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->dpToPixels(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->stroke:F

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->path:Ljava/lang/String;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBG:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBG:Landroid/graphics/Paint;

    const p2, -0x777778

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBMP:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBMP:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBMP:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setDither(Z)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->stroke:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    const/high16 v0, -0x10000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntCropOverLay:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntCropOverLay:Landroid/graphics/Paint;

    const/16 p2, 0xaa

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public dpToPixels(I)F
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x5

    int-to-float p1, p1

    const/4 v2, 0x5

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x7

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x4

    return p1
.end method

.method public getAspectX()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getAspectY()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v1, 0x5

    float-to-int v0, v0

    return v0
.end method

.method public getCropBoundsBottom()F
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v2, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    return v0
.end method

.method public getCropBoundsLeft()F
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v2, 0x0

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    const/4 v1, 0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x2

    div-float/2addr v0, v1

    return v0
.end method

.method public getCropBoundsRight()F
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    const/4 v2, 0x4

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v2, 0x2

    div-float/2addr v0, v1

    return v0
.end method

.method public getCropBoundsTop()F
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    const/4 v1, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    const/4 v2, 0x6

    return v0
.end method

.method initOrFixCropArea()V
    .registers 7

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x2

    if-eqz v0, :cond_51

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v5, 0x6

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/4 v5, 0x2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v5, 0x5

    iput v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/4 v5, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v5, 0x4

    iput v1, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v5, 0x2

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/4 v5, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x3

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v5, 0x3

    iput v1, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v5, 0x3

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_82

    :cond_51
    const/4 v5, 0x4

    new-instance v0, Landroid/graphics/RectF;

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v5, 0x7

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v5, 0x4

    iget v3, v3, Landroid/graphics/RectF;->right:F

    const/4 v5, 0x2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v5, 0x2

    const/high16 v2, 0x40c00000    # 6.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x6

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->inset(FF)V

    :goto_82
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBG:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    const/4 v7, 0x1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_af

    const/4 v7, 0x0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v7, 0x1

    if-eqz v0, :cond_af

    const/4 v7, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/4 v7, 0x2

    if-eqz v0, :cond_af

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    const/4 v7, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBMP:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntCropOverLay:Landroid/graphics/Paint;

    const/4 v7, 0x6

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v7, 0x6

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v7, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v7, 0x2

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    const/4 v7, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    const/4 v7, 0x2

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    const/4 v7, 0x6

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    const/4 v7, 0x6

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_af
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 8

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 p3, 0x6

    const/4 p3, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_b1

    const/4 v2, 0x2

    if-eqz p2, :cond_b1

    :try_start_b
    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->path:Ljava/lang/String;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->path:Ljava/lang/String;

    invoke-static {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleFromFile(Ljava/lang/String;II)I

    move-result v0

    invoke-static {p4, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->loadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p4

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    const/4 v2, 0x7

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_1f} :catch_20

    goto :goto_23

    :catch_20
    const/4 v2, 0x2

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    :goto_23
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_b3

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    const/4 v2, 0x6

    if-eqz p3, :cond_b3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    const/4 v2, 0x3

    if-eqz p3, :cond_b3

    const/4 v2, 0x5

    int-to-float p3, p1

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    int-to-float p4, p4

    const/4 v2, 0x5

    div-float/2addr p3, p4

    int-to-float p4, p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    const/4 v2, 0x2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p4, v0

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/4 v2, 0x2

    mul-float v0, v0, p3

    const/4 v2, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    const/4 v2, 0x1

    int-to-float v1, v1

    const/4 v2, 0x6

    mul-float p3, p3, v1

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-virtual {p4, v1, v1, v0, p3}, Landroid/graphics/RectF;->set(FFFF)V

    new-instance p3, Landroid/graphics/Rect;

    const/4 v2, 0x4

    const/4 p4, 0x0

    invoke-direct {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    int-to-float p2, p2

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    const/4 v2, 0x0

    sub-float/2addr p2, p4

    const/4 v2, 0x2

    invoke-virtual {p3}, Landroid/graphics/Rect;->centerY()I

    move-result p3

    const/4 v2, 0x4

    int-to-float p3, p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v2, 0x0

    invoke-virtual {p4}, Landroid/graphics/RectF;->centerY()F

    move-result p4

    sub-float/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/RectF;->offset(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->initOrFixCropArea()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    const/4 v2, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    sget-object p3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    sget-object p3, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto :goto_b3

    :cond_b1
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    :cond_b3
    :goto_b3
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastY:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    const/4 v6, 0x1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastX:F

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    const/4 v6, 0x2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastY:F

    const/4 v6, 0x7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    const/4 v6, 0x7

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/4 v6, 0x2

    const/4 v3, 0x1

    if-eqz v2, :cond_107

    if-eq v2, v3, :cond_100

    const/4 v4, 0x2

    if-eq v2, v4, :cond_2f

    goto/16 :goto_175

    :cond_2f
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->ordinal()I

    move-result v5

    aget v2, v2, v5

    if-eq v2, v3, :cond_c2

    if-eq v2, v4, :cond_a1

    const/4 v4, 0x3

    if-eq v2, v4, :cond_83

    const/4 v6, 0x0

    const/4 v4, 0x4

    if-eq v2, v4, :cond_64

    const/4 v6, 0x4

    const/4 p1, 0x5

    if-eq v2, p1, :cond_4a

    goto/16 :goto_e2

    :cond_4a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v6, 0x5

    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p1, v2}, Landroid/graphics/RectF;->contains(Landroid/graphics/RectF;)Z

    move-result p1

    if-nez p1, :cond_e2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v6, 0x3

    neg-float v1, v1

    neg-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v6, 0x5

    goto :goto_e2

    :cond_64
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v6, 0x3

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v6, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    add-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v6, 0x2

    iput p1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_e2

    :cond_83
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/4 v6, 0x5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    add-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v6, 0x5

    iput p1, v0, Landroid/graphics/RectF;->right:F

    goto :goto_e2

    :cond_a1
    const/4 v6, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v6, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    const/4 v6, 0x0

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v6, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    sub-float/2addr v1, v2

    const/4 v6, 0x3

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/RectF;->top:F

    goto :goto_e2

    :cond_c2
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v6, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/4 v6, 0x6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    const/4 v6, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    const/4 v6, 0x3

    sub-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v6, 0x2

    iput p1, v0, Landroid/graphics/RectF;->left:F

    :cond_e2
    :goto_e2
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    const/4 v6, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    const/4 v6, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 v6, 0x1

    sget-object v1, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->invalidate()V

    goto :goto_175

    :cond_100
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v6, 0x6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v6, 0x1

    goto :goto_175

    :cond_107
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_120

    const/4 v6, 0x5

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_175

    :cond_120
    const/4 v6, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    const/4 v6, 0x3

    cmpg-float v0, v0, v1

    if-gez v0, :cond_13a

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_175

    :cond_13a
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    const/4 v6, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    const/4 v6, 0x6

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v6, 0x5

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_156

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v6, 0x1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_175

    :cond_156
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/4 v6, 0x3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_171

    const/4 v6, 0x0

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v6, 0x1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_175

    :cond_171
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    :goto_175
    return v3
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.cropView.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.cropView$1)
.class synthetic Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    :try_start_9
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_14

    :catch_14
    :try_start_14
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2a
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_35
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_35} :catch_35

    :catch_35
    :try_start_35
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_40
    .catch Ljava/lang/NoSuchFieldError; {:try_start_35 .. :try_end_40} :catch_40

    :catch_40
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.cropView.draggingSides (com.imaginstudio.imagetools.pixellab.controls.widgets.cropView$draggingSides)
.class final enum Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "draggingSides"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v1, 0x0

    const-string v2, "none"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v2, 0x1

    const-string v3, "top"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v3, 0x2

    const-string v4, "bottom"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v4, 0x3

    const-string v5, "left"

    invoke-direct {v0, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v5, 0x4

    const-string v6, "right"

    invoke-direct {v0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    aput-object v6, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    aput-object v1, v0, v3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    aput-object v1, v0, v4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    aput-object v1, v0, v5

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x5

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
    .registers 2

    const/4 v1, 0x2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x7

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    return-object v0
.end method
