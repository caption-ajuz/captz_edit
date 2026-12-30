###### Class com.imaginstudio.imagetools.pixellab.layers.LayersHolder (com.imaginstudio.imagetools.pixellab.layers.LayersHolder)
.class public Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;
.implements Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;
    }
.end annotation


# static fields
.field public static final height:I

.field public static final horizontalMargin:I

.field public static final verticalMargin:I


# instance fields
.field private Enabled:Z

.field buttonsListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;

.field private selectionMode:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x4a

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->horizontalMargin:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method addLayerObject(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 8

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    const/4 v4, 0x4

    const/4 v2, -0x1

    const/4 v4, 0x4

    invoke-direct {v0, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v4, 0x6

    const/4 v1, 0x1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    sget v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->horizontalMargin:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x0

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    invoke-direct {v1, v2, p1, p2, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Z)V

    invoke-virtual {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setLayerActionListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;)V

    invoke-virtual {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x6

    return-void
.end method

.method public clickedEditButton(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->buttonsListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    invoke-interface {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;->clickedQuickEditLayers(Landroid/view/View;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V

    :cond_8
    const/4 v1, 0x4

    return-void
.end method

.method public deleteMyView(Landroid/view/View;)V
    .registers 3

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->removeView(Landroid/view/View;)V

    const/4 p1, 0x4

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->reArrangeLayers(Z)V

    return-void
.end method

.method public disable()V
    .registers 3

    const/4 v0, 0x7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->removeAllViews()V

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->Enabled:Z

    return-void
.end method

.method public dragLayerFinish(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;)V
    .registers 9

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result v3

    sget v4, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    int-to-float v5, v4

    sub-float/2addr v3, v5

    const/4 v6, 0x4

    sget v5, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    const/4 v6, 0x5

    add-int/2addr v5, v4

    int-to-float v4, v5

    div-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v6, 0x1

    add-float/2addr v3, v4

    float-to-double v3, v3

    const/4 v6, 0x3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    const/4 v6, 0x3

    double-to-int v3, v3

    sub-int/2addr v1, v3

    const/4 v3, 0x0

    const/4 v6, 0x5

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v6, 0x4

    iget-object v3, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    iget-object v4, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v4, :cond_38

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    goto :goto_3a

    :cond_38
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    :goto_3a
    invoke-virtual {v0, v3, p1, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setObjectIdInLayout(Ljava/lang/String;Landroid/view/View;IZ)V

    return-void
.end method

.method public enable()V
    .registers 3

    const/4 v1, 0x6

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->Enabled:Z

    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->populateLayers()V

    return-void
.end method

.method public getSelectedReferences()Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    const/4 v4, 0x0

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_7
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v2

    const/4 v4, 0x1

    if-ge v1, v2, :cond_2f

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    if-eqz v2, :cond_2c

    const/4 v4, 0x6

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v4, 0x6

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    const/4 v4, 0x0

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isChecked()Z

    move-result v3

    const/4 v4, 0x7

    if-eqz v3, :cond_2c

    const/4 v4, 0x6

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2c
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_2f
    return-object v0
.end method

.method public isSelectionMode()Z
    .registers 3

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    return v0
.end method

.method public objectCountChanged()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->Enabled:Z

    if-eqz v0, :cond_8

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->populateLayers()V

    :cond_8
    const/4 v1, 0x2

    return-void
.end method

.method public objectZChange()V
    .registers 3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->reArrangeLayers(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 8

    :try_start_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    const/4 v4, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setMeasuredDimension(II)V

    const/4 v4, 0x5

    goto :goto_3a

    :cond_f
    const/4 v4, 0x6

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v4, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v1

    const/4 v4, 0x1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v2, v3

    mul-int v1, v1, v2

    sget v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v1, v2

    if-eqz v0, :cond_2d

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    goto :goto_2f

    :cond_2d
    const/4 v0, 0x7

    const/4 v0, 0x0

    :goto_2f
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setMeasuredDimension(II)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_36} :catch_37

    goto :goto_3a

    :catch_37
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    :goto_3a
    return-void
.end method

.method populateLayers()V
    .registers 7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->removeAllViews()V

    const/4 v5, 0x1

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v5, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    if-nez v0, :cond_e

    return-void

    :cond_e
    const/4 v1, 0x6

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v2, 0x0

    :goto_12
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    const/4 v5, 0x7

    if-ge v2, v3, :cond_4f

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v5, 0x1

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x0

    const/4 v5, 0x5

    if-eqz v3, :cond_31

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v5, 0x5

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v5, 0x7

    iget-object v4, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    goto :goto_46

    :cond_31
    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v3, :cond_45

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v5, 0x0

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v4, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    goto :goto_46

    :cond_45
    move-object v3, v4

    :goto_46
    if-eqz v4, :cond_4b

    invoke-virtual {p0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->addLayerObject(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    :cond_4b
    const/4 v5, 0x0

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :cond_4f
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->reArrangeLayers(Z)V

    return-void
.end method

.method reArrangeLayers(Z)V
    .registers 11

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    if-eqz v0, :cond_b3

    const/4 v8, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v1

    if-nez v1, :cond_11

    goto/16 :goto_b3

    :cond_11
    const/4 v1, 0x3

    const/4 v1, 0x0

    :goto_13
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v2

    const/4 v8, 0x5

    if-ge v1, v2, :cond_b3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    const/4 v8, 0x2

    if-eqz v2, :cond_af

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    const/4 v8, 0x7

    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const-wide/16 v4, 0xc8

    const-wide/16 v4, 0xc8

    if-eqz v3, :cond_71

    const/4 v8, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    const/4 v8, 0x5

    add-int/lit8 v3, v3, -0x1

    const/4 v8, 0x2

    iget-object v6, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v6

    const/4 v8, 0x6

    sub-int/2addr v3, v6

    if-ltz v3, :cond_af

    const/4 v8, 0x7

    sget v6, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    const/4 v8, 0x0

    sget v7, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v6, v7

    mul-int v3, v3, v6

    add-int/2addr v3, v7

    int-to-float v3, v3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result v6

    const/4 v8, 0x7

    cmpl-float v6, v6, v3

    if-eqz v6, :cond_af

    if-eqz p1, :cond_6d

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/4 v8, 0x5

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v8, 0x0

    goto :goto_af

    :cond_6d
    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    goto :goto_af

    :cond_71
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v3, :cond_af

    const/4 v8, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    const/4 v8, 0x4

    add-int/lit8 v3, v3, -0x1

    iget-object v6, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v6

    const/4 v8, 0x1

    sub-int/2addr v3, v6

    if-ltz v3, :cond_af

    sget v6, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sget v7, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v6, v7

    const/4 v8, 0x0

    mul-int v3, v3, v6

    add-int/2addr v3, v7

    int-to-float v3, v3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result v6

    cmpl-float v6, v6, v3

    if-eqz v6, :cond_af

    if-eqz p1, :cond_ac

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/4 v8, 0x7

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_af

    :cond_ac
    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    :cond_af
    :goto_af
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_13

    :cond_b3
    :goto_b3
    return-void
.end method

.method public setButtonsListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->buttonsListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;

    const/4 v0, 0x7

    return-void
.end method

.method public toggleSelectionMode()V
    .registers 5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    const/4 v3, 0x6

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    const/4 v3, 0x3

    const/4 v0, 0x0

    :goto_9
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v1

    const/4 v3, 0x2

    if-ge v0, v1, :cond_29

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x7

    instance-of v1, v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    const/4 v3, 0x0

    if-eqz v1, :cond_26

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x0

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setSelectionMode(Z)V

    :cond_26
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_29
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.layers.LayersHolder.OnButtonsListener (com.imaginstudio.imagetools.pixellab.layers.LayersHolder$OnButtonsListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnButtonsListener"
.end annotation


# virtual methods
.method public abstract clickedQuickEditLayers(Landroid/view/View;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V
.end method
