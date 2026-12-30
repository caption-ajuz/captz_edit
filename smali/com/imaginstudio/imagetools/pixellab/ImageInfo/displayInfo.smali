###### Class com.imaginstudio.imagetools.pixellab.ImageInfo.displayInfo (com.imaginstudio.imagetools.pixellab.ImageInfo.displayInfo)
.class public Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;
.super Ljava/lang/Object;


# instance fields
.field private gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

.field imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

.field private layerHolderScroll:Landroid/widget/ScrollView;

.field previewPanel:Landroid/widget/FrameLayout;

.field private textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

.field zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method public constructor <init>(Landroid/widget/FrameLayout;Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    return-void
.end method


# virtual methods
.method public getContainerHeight()I
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    const/4 v2, 0x2

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public getContainerWidth()I
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public getLayerHolderScroll()Landroid/widget/ScrollView;
    .registers 3

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->layerHolderScroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v1, 0x7

    return-object v0
.end method

.method public getUsedBitmapBg()Landroid/graphics/Bitmap;
    .registers 3

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getCurrentBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v1, 0x6

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    return-object v0
.end method

.method public getUsedImageInfoBg()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getUsedImage()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    move-result-object v0

    const/4 v1, 0x5

    goto :goto_d

    :cond_b
    const/4 v1, 0x5

    const/4 v0, 0x0

    :goto_d
    return-object v0
.end method

.method public getViewOrigin()Landroid/graphics/PointF;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object v0

    goto :goto_f

    :cond_9
    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    :goto_f
    return-object v0
.end method

.method public getZoomFactor()F
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/4 v2, 0x5

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x3

    if-eqz v0, :cond_11

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getZoomFactor()F

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :cond_11
    const/4 v2, 0x6

    return v1
.end method

.method public motionActionUp()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->actionUp()V

    return-void
.end method

.method public safetyCheck()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_7

    const/4 v1, 0x7

    const/4 v0, 0x1

    goto :goto_9

    :cond_7
    const/4 v0, 0x4

    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public setBgLayout(Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    return-void
.end method

.method public setGridPanel(Lcom/imaginstudio/imagetools/pixellab/GridPanel;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    return-void
.end method

.method public setLayerHolderScroll(Landroid/widget/ScrollView;)V
    .registers 3

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->layerHolderScroll:Landroid/widget/ScrollView;

    const/4 v0, 0x6

    return-void
.end method

.method public setTextContain(Lcom/imaginstudio/imagetools/pixellab/textContainer;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    return-void
.end method

.method public snapEnabled()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->isSnapEnabled()Z

    move-result v0

    const/4 v1, 0x5

    return v0
.end method

.method public snapPosX(FFZ)F
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v2, 0x4

    if-eqz v0, :cond_b

    const/4 v2, 0x7

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapPos(FFZZ)F

    move-result p1

    :cond_b
    const/4 v2, 0x7

    return p1
.end method

.method public snapPosX(FZ)F
    .registers 5

    const/4 v1, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x7

    invoke-virtual {p0, p1, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FFZ)F

    move-result p1

    return p1
.end method

.method public snapPosY(FFZ)F
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-eqz v0, :cond_a

    const/4 v2, 0x7

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapPos(FFZZ)F

    move-result p1

    :cond_a
    const/4 v2, 0x4

    return p1
.end method

.method public snapPosY(FZ)F
    .registers 5

    const/4 v0, 0x5

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FFZ)F

    move-result p1

    const/4 v1, 0x5

    return p1
.end method
