###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropPreview (com.imaginstudio.imagetools.pixellab.Image.ImageCropPreview)
.class public Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;,
        Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;
    }
.end annotation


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

.field _lastX:F

.field _lastY:F

.field activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

.field private backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field bottom:F

.field bounds:Landroid/graphics/Rect;

.field public circularCrop:Z

.field cropArea:Landroid/graphics/RectF;

.field currentlyDraggedPoint:Landroid/graphics/PointF;

.field public flipH:Z

.field public flipV:Z

.field private image:Landroid/graphics/Bitmap;

.field imgArea:Landroid/graphics/RectF;

.field imgHeight:I

.field imgWidth:I

.field left:F

.field listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

.field public lockAspect:Z

.field private minDim:F

.field padding:I

.field private pntBorder:Landroid/graphics/Paint;

.field private pntCrop:Landroid/graphics/Paint;

.field private pntCropDark:Landroid/graphics/Paint;

.field private pntDarken:Landroid/graphics/Paint;

.field private pntImage:Landroid/graphics/Paint;

.field private pntOval:Landroid/graphics/Paint;

.field right:F

.field rotation:I

.field shouldUseDarkOnBitmap:Z

.field top:F

.field touchRadius:F

.field zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    const/high16 v0, 0x41a00000    # 20.0f

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    const/high16 v0, 0x42a00000    # 80.0f

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/16 v0, 0x64

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    const/16 v1, 0xe

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->padding:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    const/high16 v2, 0x40200000    # 2.5f

    mul-float v1, v1, v2

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->minDim:F

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->shouldUseDarkOnBitmap:Z

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    new-instance p1, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntImage:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance p1, Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCropDark:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCropDark:Landroid/graphics/Paint;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCropDark:Landroid/graphics/Paint;

    const-string v2, "#2a2a2a"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    const-string v2, "#80ff1744"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntDarken:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntDarken:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    const/16 v0, 0x3c

    invoke-static {v0, p2, p2, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateAvailableHandlesPos()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070090

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private drawCropper(Landroid/graphics/Canvas;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->shouldUseDarkOnBitmap:Z

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCropDark:Landroid/graphics/Paint;

    goto :goto_b

    :cond_9
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    :goto_b
    const/4 v3, 0x4

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    const/4 v3, 0x4

    if-nez v1, :cond_1a

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v3, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x6

    invoke-virtual {p0, p1, v1, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->drawGrid(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    goto :goto_22

    :cond_1a
    const/4 v3, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_22
    const/4 v3, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->drawAvailableHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    return-void
.end method

.method private fixCropArea()V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x5

    const/4 v2, 0x1

    const/4 v3, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_12

    const/4 v0, 0x1

    const/4 v7, 0x0

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v7, 0x1

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/4 v7, 0x4

    cmpg-float v1, v1, v4

    if-gez v1, :cond_24

    const/4 v1, 0x1

    const/4 v1, 0x1

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v7, 0x4

    iget v5, v5, Landroid/graphics/RectF;->right:F

    cmpl-float v4, v4, v5

    if-lez v4, :cond_35

    const/4 v4, 0x1

    const/4 v7, 0x4

    goto :goto_36

    :cond_35
    const/4 v4, 0x0

    :goto_36
    const/4 v7, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    cmpl-float v5, v5, v6

    if-lez v5, :cond_44

    goto :goto_46

    :cond_44
    const/4 v7, 0x2

    const/4 v2, 0x0

    :goto_46
    if-nez v0, :cond_50

    if-nez v1, :cond_50

    if-nez v4, :cond_50

    if-nez v2, :cond_50

    const/4 v7, 0x7

    return-void

    :cond_50
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v7, 0x4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    if-eqz v4, :cond_75

    if-eqz v0, :cond_75

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v7, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iput v3, v0, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v7, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iput v3, v0, Landroid/graphics/RectF;->right:F

    goto :goto_a0

    :cond_75
    if-eqz v4, :cond_8a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x3

    iput v4, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x2

    sub-float/2addr v4, v3

    iput v4, v0, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x3

    goto :goto_a0

    :cond_8a
    const/4 v7, 0x6

    if-eqz v0, :cond_a0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v7, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x7

    iput v4, v0, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v3

    const/4 v7, 0x7

    iput v4, v0, Landroid/graphics/RectF;->right:F

    :cond_a0
    :goto_a0
    if-eqz v2, :cond_b5

    if-eqz v1, :cond_b5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_dd

    :cond_b5
    if-eqz v2, :cond_c9

    const/4 v7, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v7, 0x1

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, v5

    iput v1, v0, Landroid/graphics/RectF;->top:F

    goto :goto_dd

    :cond_c9
    if-eqz v1, :cond_dd

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    const/4 v7, 0x6

    iput v1, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v7, 0x4

    iget v1, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v5

    const/4 v7, 0x3

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    :cond_dd
    :goto_dd
    return-void
.end method

.method private updateAvailableHandlesPos()V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x7

    const/4 v2, 0x0

    const/4 v5, 0x4

    if-eqz v0, :cond_1c

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    const/4 v5, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_30

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v3, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_30
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    const/4 v5, 0x6

    if-eqz v0, :cond_42

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x7

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_42
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 v5, 0x5

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    const/4 v5, 0x7

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    const/4 v5, 0x7

    invoke-direct {v4, v2, v1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x6

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_56
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 v5, 0x6

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    if-eqz v0, :cond_67

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_67
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    if-eqz v0, :cond_77

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v3, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_77
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    if-eqz v0, :cond_87

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_87
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    if-eqz v0, :cond_98

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_98
    return-void
.end method

.method private useDark(Landroid/graphics/Bitmap;)Z
    .registers 8

    const/4 v0, 0x0

    const/4 v5, 0x0

    const/4 v1, 0x1

    const/high16 v2, -0x1000000

    :try_start_5
    invoke-static {p1, v1, v1, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    const/4 v5, 0x2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_11} :catch_13

    const/4 v5, 0x7

    goto :goto_17

    :catch_13
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_17
    const/4 v5, 0x2

    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result p1

    const/4 v5, 0x1

    int-to-float p1, p1

    const v3, 0x3e991687    # 0.299f

    mul-float p1, p1, v3

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v3

    const/4 v5, 0x4

    int-to-float v3, v3

    const v4, 0x3f1645a2    # 0.587f

    const/4 v5, 0x2

    mul-float v3, v3, v4

    add-float/2addr p1, v3

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3de978d5    # 0.114f

    mul-float v2, v2, v3

    const/4 v5, 0x3

    add-float/2addr p1, v2

    const/high16 v2, 0x433a0000    # 186.0f

    cmpl-float p1, p1, v2

    if-lez p1, :cond_44

    const/4 v0, 0x3

    const/4 v0, 0x1

    :cond_44
    return v0
.end method


# virtual methods
.method cyclicRotate(Z)V
    .registers 5

    const/high16 v0, 0x42c80000    # 100.0f

    if-eqz p1, :cond_1c

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    const/4 v2, 0x6

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    const/4 v2, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float v1, v0, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    const/4 v2, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v0, p1

    const/4 v2, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    goto :goto_32

    :cond_1c
    const/4 v2, 0x2

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    const/4 v2, 0x7

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    sub-float v1, v0, v1

    const/4 v2, 0x5

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    :goto_32
    return-void
.end method

.method cyclicRotateRect(Landroid/graphics/RectF;I)V
    .registers 5

    if-nez p2, :cond_3

    return-void

    :cond_3
    if-lez p2, :cond_7

    const/4 v0, 0x1

    goto :goto_9

    :cond_7
    const/4 v0, 0x4

    const/4 v0, 0x0

    :goto_9
    const/4 v1, 0x0

    rem-int/lit16 p2, p2, 0x168

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    :goto_10
    const/4 v1, 0x0

    if-lez p2, :cond_1b

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotateRect(Landroid/graphics/RectF;Z)V

    const/4 v1, 0x5

    add-int/lit8 p2, p2, -0x5a

    const/4 v1, 0x5

    goto :goto_10

    :cond_1b
    return-void
.end method

.method cyclicRotateRect(Landroid/graphics/RectF;Z)V
    .registers 6

    const/high16 v0, 0x42c80000    # 100.0f

    if-eqz p2, :cond_1c

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    iget v1, p1, Landroid/graphics/RectF;->right:F

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    const/4 v2, 0x0

    iget v1, p1, Landroid/graphics/RectF;->top:F

    const/4 v2, 0x4

    sub-float v1, v0, v1

    iput v1, p1, Landroid/graphics/RectF;->right:F

    iget v1, p1, Landroid/graphics/RectF;->left:F

    iput v1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p2

    const/4 v2, 0x6

    iput v0, p1, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x5

    goto :goto_30

    :cond_1c
    iget p2, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    iput v1, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->right:F

    sub-float v1, v0, v1

    iput v1, p1, Landroid/graphics/RectF;->top:F

    iget v1, p1, Landroid/graphics/RectF;->bottom:F

    const/4 v2, 0x5

    iput v1, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, p2

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    :goto_30
    return-void
.end method

.method dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 7

    const/4 v3, 0x0

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    const/4 v3, 0x1

    iget v1, p1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x0

    iget v2, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    const/4 v3, 0x4

    mul-float v0, v0, v1

    iget v1, p1, Landroid/graphics/PointF;->y:F

    iget v2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x1

    sub-float/2addr p1, p2

    const/4 v3, 0x5

    mul-float v1, v1, p1

    add-float/2addr v0, v1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    const/4 v3, 0x3

    double-to-float p1, p1

    return p1
.end method

.method dpToPixels(I)F
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x5

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method dpToPixelsInt(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    const/4 v2, 0x3

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x5

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x6

    float-to-int p1, p1

    const/4 v2, 0x6

    return p1
.end method

.method drawAvailableHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 14

    invoke-virtual {p2}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    const/4 v10, 0x1

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v10, 0x6

    if-eqz v2, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/PointF;

    const/4 v10, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v3

    iget v4, v2, Landroid/graphics/PointF;->x:F

    const/4 v10, 0x4

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v10, 0x1

    cmpl-float v4, v4, v5

    const/4 v10, 0x3

    if-eqz v4, :cond_38

    iget v2, v2, Landroid/graphics/PointF;->y:F

    cmpl-float v2, v2, v5

    if-eqz v2, :cond_38

    const/4 v10, 0x2

    const/4 v2, 0x1

    goto :goto_39

    :cond_38
    const/4 v2, 0x0

    :goto_39
    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v5, v3, Landroid/graphics/PointF;->y:F

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v8, 0x3

    if-eqz v2, :cond_47

    const/4 v10, 0x4

    const/4 v9, 0x2

    goto :goto_48

    :cond_47
    const/4 v9, 0x3

    :goto_48
    const/4 v10, 0x5

    int-to-float v9, v9

    div-float/2addr v6, v9

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v10, 0x1

    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    const/4 v10, 0x6

    if-eqz v2, :cond_5b

    goto :goto_5d

    :cond_5b
    const/4 v10, 0x4

    const/4 v7, 0x3

    :goto_5d
    int-to-float v2, v7

    div-float/2addr v5, v2

    const/4 v10, 0x3

    invoke-virtual {p1, v4, v3, v5, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_10

    :cond_64
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method drawGrid(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V
    .registers 20

    move-object v0, p0

    move-object v0, p0

    move-object/from16 v1, p2

    move-object/from16 v8, p4

    invoke-virtual/range {p4 .. p4}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v9

    const/4 v2, 0x1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v2

    invoke-virtual {v8, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    move/from16 v3, p3

    move/from16 v3, p3

    int-to-float v3, v3

    div-float v10, v2, v3

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float v11, v2, v3

    const/4 v12, 0x3

    const/4 v12, 0x0

    const/high16 v13, 0x41200000    # 10.0f

    cmpl-float v2, v10, v13

    if-lez v2, :cond_4d

    const/4 v2, 0x7

    const/4 v2, 0x0

    :goto_2e
    int-to-float v2, v2

    add-float v14, v2, v10

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    cmpg-float v2, v14, v2

    if-gez v2, :cond_4d

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    add-float v5, v14, v2

    iget v4, v1, Landroid/graphics/RectF;->top:F

    iget v6, v1, Landroid/graphics/RectF;->bottom:F

    move-object/from16 v2, p1

    move v3, v5

    move-object/from16 v7, p4

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    float-to-int v2, v14

    goto :goto_2e

    :cond_4d
    cmpl-float v2, v11, v13

    if-lez v2, :cond_70

    :goto_51
    int-to-float v2, v12

    add-float v10, v2, v11

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    cmpg-float v2, v10, v2

    if-gez v2, :cond_70

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float v6, v10, v2

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget v5, v1, Landroid/graphics/RectF;->right:F

    move-object/from16 v2, p1

    move v4, v6

    move-object/from16 v7, p4

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    float-to-int v12, v10

    goto :goto_51

    :cond_70
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;
    .registers 7

    const/4 v3, 0x7

    new-instance v0, Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v3, 0x7

    mul-float v1, v1, v2

    iget v2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float p1, p1, v2

    const/4 v3, 0x3

    iget p2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr p1, p2

    const/4 v3, 0x4

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public getCropBounds()Landroid/graphics/RectF;
    .registers 7

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x2

    if-eqz v0, :cond_29

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    new-instance v0, Landroid/graphics/RectF;

    const/4 v5, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    const/4 v5, 0x6

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->flipPortion(Landroid/graphics/RectF;ZZ)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    mul-int/lit8 v1, v1, -0x1

    const/4 v5, 0x4

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotateRect(Landroid/graphics/RectF;I)V

    const/4 v5, 0x5

    return-object v0

    :cond_29
    const/4 v0, 0x2

    const/4 v0, 0x0

    const/4 v5, 0x2

    return-object v0
.end method

.method public getImageRotation()I
    .registers 3

    const/4 v1, 0x1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    return v0
.end method

.method public getZoomFactor()F
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getZoomFactor()F

    move-result v0

    goto :goto_b

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_b
    return v0
.end method

.method imageUpdated()V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    const/4 v7, 0x7

    if-eqz v0, :cond_d7

    const/4 v7, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    const/4 v7, 0x5

    if-eqz v0, :cond_27

    const/4 v7, 0x6

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v2, v3

    const/4 v7, 0x1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v3, v3, 0x5a

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_23

    const/4 v3, 0x2

    const/4 v3, 0x1

    const/4 v7, 0x1

    goto :goto_24

    :cond_23
    const/4 v3, 0x0

    :goto_24
    invoke-interface {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    :cond_27
    const/4 v7, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    const/4 v7, 0x0

    int-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    const/4 v7, 0x3

    int-to-float v1, v1

    const/4 v7, 0x3

    div-float/2addr v0, v1

    const/4 v7, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    const/4 v7, 0x2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v7, 0x2

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    const/4 v7, 0x3

    int-to-float v2, v2

    const/4 v7, 0x4

    mul-float v2, v2, v0

    const/4 v7, 0x3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    int-to-float v3, v3

    mul-float v0, v0, v3

    const/4 v3, 0x0

    const/4 v7, 0x4

    invoke-direct {v1, v3, v3, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v7, 0x2

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    const/4 v7, 0x0

    int-to-float v1, v1

    const/4 v7, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/4 v7, 0x0

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    const/4 v7, 0x1

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v7, 0x7

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v7, 0x7

    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float v1, v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float v3, v3, v4

    div-float/2addr v3, v2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    const/4 v7, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/4 v7, 0x2

    mul-float v4, v4, v5

    const/4 v7, 0x7

    div-float/2addr v4, v2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v7, 0x0

    iget v5, v5, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v7, 0x5

    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float v5, v5, v6

    const/4 v7, 0x6

    div-float/2addr v5, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v7, 0x2

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v2

    const/4 v7, 0x3

    invoke-direct {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    :cond_d7
    const/4 v7, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    return-void
.end method

.method public maximize()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    if-eqz v0, :cond_2b

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    const/4 v4, 0x5

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    const/4 v4, 0x3

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    const/4 v4, 0x7

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v3, v3, 0x5a

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_26

    const/4 v3, 0x1

    goto :goto_27

    :cond_26
    const/4 v3, 0x0

    :goto_27
    const/4 v4, 0x0

    invoke-interface {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    :cond_2b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_ba

    const/4 v5, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_ba

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_ba

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_ba

    const/4 v5, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2d

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rectFToRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;

    move-result-object v1

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_2d
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v5, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    const/4 v5, 0x5

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotateRect(Landroid/graphics/RectF;I)V

    const/4 v5, 0x1

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    if-eqz v1, :cond_4d

    const/4 v5, 0x0

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v5, 0x0

    goto :goto_4f

    :cond_4d
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_4f
    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    const/4 v5, 0x1

    if-eqz v4, :cond_55

    goto :goto_58

    :cond_55
    const/4 v5, 0x3

    const/high16 v2, 0x3f800000    # 1.0f

    :goto_58
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v5, 0x5

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/4 v5, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/4 v5, 0x4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/4 v5, 0x6

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v5, 0x1

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/4 v5, 0x5

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    const/4 v5, 0x1

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_ba

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    if-nez v1, :cond_a9

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x4

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    const/4 v5, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto :goto_b1

    :cond_a9
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v5, 0x7

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    :goto_b1
    const/4 v5, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntDarken:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->drawCropper(Landroid/graphics/Canvas;)V

    :cond_ba
    const/4 v5, 0x4

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 v0, 0x3

    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    const/4 v0, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->padding:I

    invoke-virtual {p1, p2, p2}, Landroid/graphics/Rect;->inset(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    const/4 v9, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastY:F

    const/4 v9, 0x6

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastX:F

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    const/4 v9, 0x7

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastX:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v3, 0x4

    const/4 v3, 0x0

    if-eqz v2, :cond_19e

    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v5, 0x7

    const/4 v5, 0x1

    if-eqz v4, :cond_199

    if-eq v4, v5, :cond_195

    const/4 v2, 0x2

    if-eq v4, v2, :cond_3f

    goto/16 :goto_19c

    :cond_3f
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    const/4 v9, 0x5

    if-eqz v4, :cond_17c

    iget v0, v4, Landroid/graphics/PointF;->x:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    const/4 v9, 0x2

    if-nez v0, :cond_4e

    const/4 v0, 0x1

    goto :goto_50

    :cond_4e
    const/4 v0, 0x5

    const/4 v0, 0x0

    :goto_50
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    const/4 v9, 0x6

    cmpl-float v1, v4, v1

    if-nez v1, :cond_5d

    const/4 v1, 0x2

    const/4 v1, 0x1

    const/4 v9, 0x7

    goto :goto_5e

    :cond_5d
    const/4 v1, 0x0

    :goto_5e
    new-instance v4, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0, v6, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v9, 0x0

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v9, 0x0

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, p1, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result p1

    invoke-direct {v4, v6, p1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v9, 0x4

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->minDim:F

    if-eqz v0, :cond_94

    const/4 v9, 0x0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    const/4 v9, 0x0

    iget v7, v4, Landroid/graphics/PointF;->x:F

    const/4 v9, 0x7

    goto :goto_9b

    :cond_94
    const/4 v9, 0x7

    iget v6, v4, Landroid/graphics/PointF;->x:F

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    :goto_9b
    sub-float/2addr v6, v7

    invoke-static {p1, v6}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->minDim:F

    const/4 v9, 0x7

    if-eqz v1, :cond_ae

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    iget v4, v4, Landroid/graphics/PointF;->y:F

    sub-float/2addr v7, v4

    const/4 v9, 0x3

    goto :goto_b8

    :cond_ae
    const/4 v9, 0x0

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v9, 0x2

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float v7, v4, v7

    :goto_b8
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/4 v9, 0x0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    const/4 v9, 0x3

    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v6, v6, v7

    if-nez v6, :cond_e1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_d0

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v4

    goto :goto_d2

    :cond_d0
    iget v0, p1, Landroid/graphics/RectF;->top:F

    :goto_d2
    iput v0, p1, Landroid/graphics/RectF;->top:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_db

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    goto :goto_de

    :cond_db
    iget v0, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v4

    :goto_de
    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    goto :goto_15a

    :cond_e1
    const/4 v9, 0x3

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    cmpl-float v6, v6, v7

    const/4 v9, 0x7

    if-nez v6, :cond_109

    const/4 v9, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_f4

    const/4 v9, 0x3

    iget v4, v1, Landroid/graphics/RectF;->right:F

    goto :goto_f8

    :cond_f4
    const/4 v9, 0x2

    iget v4, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, p1

    :goto_f8
    iput v4, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_103

    const/4 v9, 0x2

    iget v0, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, p1

    goto :goto_105

    :cond_103
    iget v0, v1, Landroid/graphics/RectF;->left:F

    :goto_105
    const/4 v9, 0x4

    iput v0, v1, Landroid/graphics/RectF;->left:F

    goto :goto_15a

    :cond_109
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v9, 0x5

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    const/4 v9, 0x1

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr p1, v6

    const/4 v9, 0x6

    div-float/2addr v4, v7

    invoke-static {p1, v4}, Ljava/lang/Math;->min(FF)F

    move-result p1

    mul-float v6, v6, p1

    const/4 v9, 0x7

    mul-float p1, p1, v7

    const/4 v9, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_12c

    const/4 v9, 0x0

    iget v7, v4, Landroid/graphics/RectF;->right:F

    goto :goto_12f

    :cond_12c
    iget v7, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v7, v6

    :goto_12f
    iput v7, v4, Landroid/graphics/RectF;->right:F

    const/4 v9, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v9, 0x0

    if-eqz v1, :cond_13a

    iget v7, v4, Landroid/graphics/RectF;->bottom:F

    goto :goto_13d

    :cond_13a
    iget v7, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v7, p1

    :goto_13d
    iput v7, v4, Landroid/graphics/RectF;->bottom:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_147

    iget v0, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v6

    goto :goto_149

    :cond_147
    iget v0, v4, Landroid/graphics/RectF;->left:F

    :goto_149
    iput v0, v4, Landroid/graphics/RectF;->left:F

    const/4 v9, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_155

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    const/4 v9, 0x0

    sub-float/2addr v1, p1

    goto :goto_157

    :cond_155
    iget v1, v0, Landroid/graphics/RectF;->top:F

    :goto_157
    const/4 v9, 0x1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    :goto_15a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    if-eqz p1, :cond_191

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    const/4 v9, 0x2

    sub-float/2addr v0, v1

    const/4 v9, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v1, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v4, v4, 0x5a

    rem-int/2addr v4, v2

    if-eqz v4, :cond_177

    const/4 v3, 0x1

    :cond_177
    invoke-interface {p1, v0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    const/4 v9, 0x5

    goto :goto_191

    :cond_17c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getZoomFactor()F

    move-result v2

    const/4 v9, 0x5

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getZoomFactor()F

    move-result v2

    const/4 v9, 0x4

    div-float/2addr v0, v2

    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v9, 0x4

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->fixCropArea()V

    :cond_191
    :goto_191
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    goto :goto_19c

    :cond_195
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    goto :goto_19c

    :cond_199
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCurrentlyDraggedPoint(Landroid/graphics/PointF;)V

    :goto_19c
    const/4 v9, 0x5

    return v5

    :cond_19e
    return v3
.end method

.method putInBounds(FFF)F
    .registers 6

    cmpl-float v0, p1, p3

    if-lez v0, :cond_6

    move p1, p3

    goto :goto_b

    :cond_6
    cmpg-float p3, p1, p2

    if-gez p3, :cond_b

    move p1, p2

    :cond_b
    :goto_b
    return p1
.end method

.method rectFToRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;
    .registers 9

    const/4 v6, 0x1

    new-instance v0, Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    const/4 v6, 0x0

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    const/4 v6, 0x0

    double-to-int v1, v1

    const/4 v6, 0x0

    iget v2, p1, Landroid/graphics/RectF;->top:F

    float-to-double v2, v2

    const/4 v6, 0x3

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    const/4 v6, 0x4

    iget v3, p1, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    const/4 v6, 0x4

    double-to-int v3, v3

    const/4 v6, 0x6

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    const/4 v6, 0x3

    double-to-int p1, v4

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v6, 0x4

    return-object v0
.end method

.method public rotateImg(Z)V
    .registers 7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    const/4 v2, 0x1

    const/4 v3, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    goto :goto_d

    :cond_b
    const/4 v4, 0x7

    const/4 v0, 0x0

    :goto_d
    if-ne v0, p1, :cond_10

    goto :goto_12

    :cond_10
    const/4 v4, 0x1

    const/4 v2, 0x0

    :goto_12
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    if-eqz v2, :cond_19

    const/16 v0, 0x5a

    goto :goto_1b

    :cond_19
    const/16 v0, -0x5a

    :goto_1b
    const/4 v4, 0x6

    add-int/2addr p1, v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    rem-int/lit16 p1, p1, 0x168

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    int-to-float p1, p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    float-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    const/4 v4, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotate(Z)V

    const/4 v4, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imageUpdated()V

    return-void
.end method

.method rotateRect(Landroid/graphics/RectF;I)V
    .registers 7

    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p2, p2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v3, 0x6

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v3, 0x4

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v3, 0x4

    invoke-virtual {v0, p2, v1, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-void
.end method

.method public setAspectAndLock(II)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_79

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v3, 0x7

    if-eqz v0, :cond_79

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/4 v3, 0x7

    int-to-float p2, p2

    div-float/2addr v1, p2

    const/4 v3, 0x5

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v3, 0x7

    mul-float p1, p1, v0

    mul-float v0, v0, p2

    const/4 p2, 0x0

    invoke-virtual {v1, p2, p2, p1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v3, 0x5

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v3, 0x2

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    const/4 v3, 0x7

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, p2, v0}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    const/4 p2, 0x6

    const/4 p2, 0x1

    if-eqz p1, :cond_76

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    const/4 v3, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v1, v2

    const/4 v3, 0x0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v2, v2, 0x5a

    rem-int/lit8 v2, v2, 0x2

    const/4 v3, 0x1

    if-eqz v2, :cond_70

    const/4 v2, 0x1

    goto :goto_72

    :cond_70
    const/4 v2, 0x1

    const/4 v2, 0x0

    :goto_72
    const/4 v3, 0x4

    invoke-interface {p1, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    :cond_76
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->toggleLockAspect(Z)V

    :cond_79
    return-void
.end method

.method public setImage(Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZZZ)V
    .registers 9

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/4 v1, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->useDark(Landroid/graphics/Bitmap;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->shouldUseDarkOnBitmap:Z

    const/4 v1, 0x1

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    rem-int/lit16 p1, p1, 0x168

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 p1, p1, 0x5a

    rem-int/lit8 p1, p1, 0x2

    const/4 v1, 0x3

    if-eqz p1, :cond_2b

    const/4 v1, 0x5

    const/4 p1, 0x1

    const/4 v1, 0x1

    goto :goto_2c

    :cond_2b
    const/4 p1, 0x0

    :goto_2c
    if-eqz p1, :cond_37

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    const/4 v1, 0x4

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    :cond_37
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    invoke-virtual {p0, p2, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotateRect(Landroid/graphics/RectF;I)V

    const/4 v1, 0x2

    invoke-static {p2, p5, p6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->flipPortion(Landroid/graphics/RectF;ZZ)V

    iget p1, p2, Landroid/graphics/RectF;->left:F

    const/4 v1, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iget p1, p2, Landroid/graphics/RectF;->top:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iget p1, p2, Landroid/graphics/RectF;->bottom:F

    const/4 v1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget p1, p2, Landroid/graphics/RectF;->right:F

    const/4 v1, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    iput-boolean p5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iput-boolean p6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imageUpdated()V

    const/4 v1, 0x0

    return-void
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    return-void
.end method

.method public setZoomWidget(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V
    .registers 3

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    return-void
.end method

.method public toggleLockAspect(Z)V
    .registers 4

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    const/4 v1, 0x0

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 v0, 0x2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->toggleFree(Z)V

    goto :goto_17

    :cond_f
    const/4 v1, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->toggleAll(Z)V

    :goto_17
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateAvailableHandlesPos()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    const/4 v1, 0x4

    return-void
.end method

.method updateCropAreaPercentage()V
    .registers 6

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/4 v4, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v4, 0x5

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    const/4 v4, 0x6

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v4, 0x7

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/4 v4, 0x0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v3

    mul-float v0, v0, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v0, v3

    const/4 v4, 0x5

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v3

    const/4 v4, 0x0

    mul-float v0, v0, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/4 v4, 0x7

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v4, 0x3

    div-float/2addr v0, v3

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    const/4 v4, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v4, 0x2

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    const/4 v4, 0x1

    sub-float/2addr v0, v3

    const/4 v4, 0x3

    mul-float v0, v0, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/4 v4, 0x3

    div-float/2addr v0, v3

    const/4 v4, 0x6

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    return-void
.end method

.method updateCurrentlyDraggedPoint(Landroid/graphics/PointF;)V
    .registers 9

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v6, 0x5

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x3f000000    # 0.5f

    if-eqz v1, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v6, 0x1

    check-cast v1, Landroid/graphics/PointF;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    cmpl-float v4, v4, v3

    const/4 v6, 0x4

    if-eqz v4, :cond_9

    iget v4, v1, Landroid/graphics/PointF;->y:F

    cmpl-float v3, v4, v3

    const/4 v6, 0x2

    if-nez v3, :cond_2a

    goto :goto_9

    :cond_2a
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v3

    invoke-virtual {p0, v3, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v3

    const/4 v6, 0x6

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    mul-float v4, v4, v2

    const/4 v6, 0x3

    cmpg-float v2, v3, v4

    if-gtz v2, :cond_9

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    return-void

    :cond_41
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_47
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    cmpl-float v4, v4, v3

    if-nez v4, :cond_78

    const/4 v6, 0x6

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v6, 0x3

    invoke-virtual {p0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget v5, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    const/4 v6, 0x2

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/4 v6, 0x5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    mul-float v5, v5, v2

    const/4 v6, 0x0

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_47

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    return-void

    :cond_78
    const/4 v6, 0x7

    iget v4, v1, Landroid/graphics/PointF;->y:F

    const/4 v6, 0x2

    cmpl-float v4, v4, v3

    const/4 v6, 0x2

    if-nez v4, :cond_47

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v4

    const/4 v6, 0x4

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iget v5, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    mul-float v5, v5, v2

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_47

    const/4 v6, 0x4

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    :cond_9c
    const/4 v6, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropPreview.OnCropPreviewAction (com.imaginstudio.imagetools.pixellab.Image.ImageCropPreview$OnCropPreviewAction)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCropPreviewAction"
.end annotation


# virtual methods
.method public abstract cropSizeChanged(FFZ)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropPreview.handlesToggle (com.imaginstudio.imagetools.pixellab.Image.ImageCropPreview$handlesToggle)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "handlesToggle"
.end annotation


# instance fields
.field active_00:Z

.field active_01:Z

.field active_0H:Z

.field active_10:Z

.field active_11:Z

.field active_1H:Z

.field active_H0:Z

.field active_H1:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    return-void
.end method


# virtual methods
.method toggleAll(Z)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    const/4 v0, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    return-void
.end method

.method toggleFree(Z)V
    .registers 3

    const/4 v0, 0x7

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    const/4 v0, 0x2

    return-void
.end method

.method toggleMaintain(Z)V
    .registers 3

    const/4 v0, 0x3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    const/4 v0, 0x5

    return-void
.end method
