###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;
    }
.end annotation


# static fields
.field static final handleHDp:I = 0xf

.field static final handleWDp:I = 0x1a


# instance fields
.field backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

.field private colorHandles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;",
            ">;"
        }
    .end annotation
.end field

.field colors:[I

.field private gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

.field final gridSquare:I

.field final handleH:I

.field final handleW:I

.field lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

.field pnGridBlack:Landroid/graphics/Paint;

.field pnGridWhite:Landroid/graphics/Paint;

.field positions:[F

.field private sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x1a

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    const/16 p1, 0xf

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleH:I

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridBlack:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridBlack:Landroid/graphics/Paint;

    const-string v0, "#bdbdbd"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridWhite:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridWhite:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070090

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    return-object p0
.end method


# virtual methods
.method public addNewColor()V
    .registers 13

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_b7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v1

    const/16 v2, 0x1f4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gt v0, v2, :cond_16

    const/4 v2, 0x1

    goto :goto_18

    :cond_16
    const/4 v11, 0x0

    const/4 v2, 0x0

    :goto_18
    if-eqz v2, :cond_1d

    const/16 v5, 0x3e8

    goto :goto_1e

    :cond_1d
    const/4 v5, 0x0

    :goto_1e
    sub-int v6, v5, v0

    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v11, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildCount()I

    move-result v7

    if-eqz v2, :cond_68

    const/4 v11, 0x1

    move v8, v6

    const/4 v2, 0x0

    const/4 v11, 0x7

    const/4 v6, 0x0

    :goto_30
    if-ge v4, v7, :cond_a8

    const/4 v11, 0x0

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    if-le v10, v0, :cond_64

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    sub-int/2addr v10, v0

    const/4 v11, 0x1

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-gt v10, v8, :cond_64

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    const/4 v11, 0x5

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    const/4 v11, 0x3

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/4 v11, 0x5

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v6

    move v8, v5

    const/4 v11, 0x4

    move v5, v2

    const/4 v2, 0x0

    const/4 v2, 0x1

    :cond_64
    const/4 v11, 0x6

    add-int/lit8 v4, v4, 0x1

    goto :goto_30

    :cond_68
    const/4 v11, 0x7

    move v8, v6

    const/4 v2, 0x0

    const/4 v6, 0x0

    :goto_6c
    if-ge v4, v7, :cond_a8

    const/4 v11, 0x1

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v11, 0x7

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    if-ge v10, v0, :cond_a5

    const/4 v11, 0x0

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    const/4 v11, 0x5

    sub-int/2addr v10, v0

    const/4 v11, 0x3

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    const/4 v11, 0x3

    if-gt v10, v8, :cond_a5

    const/4 v11, 0x2

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    const/4 v11, 0x2

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    const/4 v11, 0x5

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    const/4 v11, 0x1

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v6

    move v8, v5

    move v5, v2

    move v5, v2

    const/4 v2, 0x0

    const/4 v2, 0x1

    :cond_a5
    add-int/lit8 v4, v4, 0x1

    goto :goto_6c

    :cond_a8
    const/4 v11, 0x0

    add-int/2addr v5, v0

    const/4 v11, 0x6

    div-int/lit8 v5, v5, 0x2

    if-eqz v2, :cond_b4

    const/4 v11, 0x1

    invoke-virtual {p0, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->averageTwoColors(II)I

    move-result v1

    :cond_b4
    invoke-virtual {p0, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->addNewColor(II)V

    :cond_b7
    const/4 v11, 0x6

    return-void
.end method

.method addNewColor(II)V
    .registers 12

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v4

    const/4 v8, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getHeight()I

    move-result v5

    const/4 v8, 0x6

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    move-object v0, v7

    move v2, p1

    move v2, p1

    move v3, p2

    move v3, p2

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;-><init>(Landroid/content/Context;IIIILandroid/graphics/drawable/Drawable;)V

    const/4 v8, 0x4

    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x0

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    const/4 v8, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    sub-int/2addr v1, v2

    mul-int v1, v1, p2

    int-to-float p2, v1

    const/4 v8, 0x3

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr p2, v1

    float-to-int p2, p2

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const/16 p2, -0xfa

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz p2, :cond_43

    invoke-virtual {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    :cond_43
    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v7, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setTouchListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    const/4 v8, 0x7

    invoke-virtual {p2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v8, 0x3

    invoke-virtual {p0, v7, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v8, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    return-void
.end method

.method averageTwoColors(II)I
    .registers 8

    const/4 v4, 0x3

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    const/4 v4, 0x6

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    const/4 v4, 0x7

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v3

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    const/4 v4, 0x5

    add-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    invoke-static {v0, v1, v2, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method

.method public connectControls(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    return-void
.end method

.method public connectPreview(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;)V
    .registers 3

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    return-void
.end method

.method dpToPixels(I)I
    .registers 5

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x2

    int-to-float p1, p1

    const/4 v2, 0x1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x6

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    const/4 v2, 0x5

    return p1
.end method

.method drawGrid(Landroid/graphics/Rect;Landroid/graphics/Canvas;)V
    .registers 14

    const/4 v10, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x3

    const/4 v1, 0x0

    :goto_4
    const/4 v10, 0x1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    const/4 v10, 0x5

    mul-int v2, v2, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-ge v2, v3, :cond_5c

    const/4 v2, 0x0

    :goto_11
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    mul-int v3, v3, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    const/4 v10, 0x1

    if-ge v3, v4, :cond_58

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    mul-int v4, v2, v3

    mul-int v5, v1, v3

    add-int/2addr v3, v4

    iget v6, p1, Landroid/graphics/Rect;->right:I

    const/4 v10, 0x5

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    const/4 v10, 0x4

    add-int/2addr v6, v5

    iget v7, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    rem-int/lit8 v7, v2, 0x2

    const/4 v8, 0x1

    if-nez v7, :cond_3b

    const/4 v7, 0x1

    goto :goto_3d

    :cond_3b
    const/4 v7, 0x5

    const/4 v7, 0x0

    :goto_3d
    const/4 v10, 0x1

    rem-int/lit8 v9, v1, 0x2

    if-nez v9, :cond_43

    goto :goto_45

    :cond_43
    const/4 v8, 0x5

    const/4 v8, 0x0

    :goto_45
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9, v4, v5, v3, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    if-ne v7, v8, :cond_4f

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridBlack:Landroid/graphics/Paint;

    goto :goto_51

    :cond_4f
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridWhite:Landroid/graphics/Paint;

    :goto_51
    invoke-virtual {p2, v9, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 v10, 0x2

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :cond_58
    const/4 v10, 0x7

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_5c
    return-void
.end method

.method public flipPositions()V
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_4b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    const/4 v6, 0x5

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v6, 0x3

    if-eqz v1, :cond_44

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v3

    rsub-int v3, v3, 0x3e8

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setPosition(I)V

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v4

    const/4 v6, 0x3

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    sub-int/2addr v4, v5

    mul-int v4, v4, v3

    const/4 v6, 0x5

    int-to-float v3, v4

    const/4 v6, 0x3

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const/16 v3, -0xfa

    const/4 v6, 0x1

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_b

    :cond_44
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    const/4 v6, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    :cond_4b
    return-void
.end method

.method gradientChanged()V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    const/4 v5, 0x2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v5, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    const/4 v5, 0x6

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v5, 0x3

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v5, 0x2

    const/4 v1, 0x0

    :goto_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v4

    aput v4, v3, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v2, v4

    aput v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_26

    :cond_49
    const/4 v5, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    const/4 v5, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->updateGradient([I[F)V

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    if-eqz v0, :cond_5c

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    :cond_5c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientDoneEditing()V

    return-void
.end method

.method gradientColorsChanged()V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    const/4 v5, 0x7

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v5, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    const/4 v5, 0x6

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [F

    const/4 v5, 0x7

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v5, 0x7

    const/4 v1, 0x0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v5, 0x3

    if-eqz v2, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x4

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    const/4 v5, 0x0

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v4

    aput v4, v3, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    const/4 v5, 0x1

    int-to-float v2, v2

    const/high16 v4, 0x447a0000    # 1000.0f

    const/4 v5, 0x3

    div-float/2addr v2, v4

    const/4 v5, 0x7

    aput v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    const/4 v5, 0x5

    goto :goto_20

    :cond_4a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->updateGradient([I[F)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientDoneEditing()V

    return-void
.end method

.method public gradientDoneEditing()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    if-eqz v0, :cond_17

    const/4 v3, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->setColors([I[F)V

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->post(Ljava/lang/Runnable;)Z

    :cond_17
    return-void
.end method

.method public initializeColors([I[F)V
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;[I[F)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->post(Ljava/lang/Runnable;)Z

    const/4 v1, 0x7

    return-void
.end method

.method public onHandleDoneEvent()V
    .registers 2

    return-void
.end method

.method public onHandleMoveEvent()V
    .registers 2

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    return-void
.end method

.method public onHandleTouchEvent(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)V
    .registers 5

    if-eqz p1, :cond_21

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_c

    const/4 v1, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    :cond_c
    const/4 v2, 0x7

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    :cond_21
    return-void
.end method

.method public removeCurrentColor()V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_36

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v2, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->removeView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildCount()I

    move-result v0

    const/4 v2, 0x5

    const/4 v1, 0x1

    const/4 v2, 0x0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x4

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    :cond_36
    const/4 v2, 0x5

    return-void
.end method

.method selectLeft()V
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_64

    const/4 v6, 0x1

    const/16 v1, 0x3e9

    const/4 v6, 0x4

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v0

    const/4 v6, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_14
    :goto_14
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_43

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    if-ge v5, v0, :cond_14

    const/4 v6, 0x5

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v1, :cond_14

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eq v4, v5, :cond_14

    const/4 v6, 0x5

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    move-object v2, v4

    move-object v2, v4

    goto :goto_14

    :cond_43
    if-eqz v2, :cond_64

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v1, 0x2

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    const/4 v0, 0x0

    const/4 v0, 0x1

    const/4 v6, 0x2

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v6, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    if-eqz v0, :cond_64

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    :cond_64
    return-void
.end method

.method selectRight()V
    .registers 8

    const/4 v6, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_69

    const/4 v6, 0x5

    const/16 v1, 0x3e9

    const/4 v6, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_14
    :goto_14
    const/4 v6, 0x5

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v6, 0x4

    if-eqz v4, :cond_49

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x0

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    if-le v5, v0, :cond_14

    const/4 v6, 0x6

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    const/4 v6, 0x0

    sub-int/2addr v5, v0

    const/4 v6, 0x4

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v1, :cond_14

    const/4 v6, 0x4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v6, 0x7

    if-eq v4, v5, :cond_14

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    move-object v2, v4

    const/4 v6, 0x1

    goto :goto_14

    :cond_49
    if-eqz v2, :cond_69

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    const/4 v6, 0x6

    const/4 v0, 0x1

    const/4 v6, 0x1

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    const/4 v6, 0x3

    if-eqz v0, :cond_69

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    :cond_69
    return-void
.end method

.method setCurrentColorPosition(I)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v3, 0x5

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setPosition(I)V

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    sub-int/2addr v1, v2

    mul-int v1, v1, p1

    int-to-float p1, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const/16 p1, -0xfa

    const/4 v3, 0x3

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v3, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    :cond_31
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientDoneEditing()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->invalidate()V

    const/4 v1, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->initializeColors([I[F)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

.field final synthetic val$colors:[I

.field final synthetic val$positions:[F


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;[I[F)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->val$colors:[I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->val$positions:[F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->val$colors:[I

    array-length v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->val$positions:[F

    array-length v1, v1

    if-ne v0, v1, :cond_26

    const/4 v0, 0x0

    :goto_b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->val$colors:[I

    const/4 v5, 0x0

    array-length v2, v1

    if-ge v0, v2, :cond_26

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    aget v1, v1, v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;->val$positions:[F

    aget v3, v3, v0

    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float v3, v3, v4

    const/4 v5, 0x7

    float-to-int v3, v3

    invoke-virtual {v2, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->addNewColor(II)V

    const/4 v5, 0x0

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_26
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider.backgroundDrawableHolder (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_slider$backgroundDrawableHolder)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;
.super Landroid/graphics/drawable/Drawable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "backgroundDrawableHolder"
.end annotation


# instance fields
.field colors:[I

.field linGrad:Landroid/graphics/LinearGradient;

.field pnGradient:Landroid/graphics/Paint;

.field positions:[F

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->positions:[F

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->colors:[I

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->linGrad:Landroid/graphics/LinearGradient;

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->pnGradient:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 14

    const-string v11, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v11, 0x3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v11, 0x7

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    sub-int/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v11, 0x7

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleH:I

    const/4 v11, 0x7

    sub-int/2addr v4, v5

    const/4 v11, 0x2

    const/4 v5, 0x0

    invoke-direct {v0, v5, v1, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v0}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    div-int/2addr v3, v2

    int-to-float v2, v3

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    const/4 v11, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v4, -0xbbbbbc

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {v5, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result v5

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Rect;->inset(II)V

    const v4, -0x333334

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 v11, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result v2

    const/4 v11, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result v3

    const/4 v11, 0x6

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Rect;->inset(II)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    const/4 v11, 0x4

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    const/4 v11, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->positions:[F

    if-eqz v2, :cond_ba

    const/4 v11, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->colors:[I

    if-eqz v2, :cond_ba

    new-instance v2, Landroid/graphics/LinearGradient;

    iget v3, v0, Landroid/graphics/Rect;->left:I

    int-to-float v4, v3

    iget v3, v0, Landroid/graphics/Rect;->top:I

    int-to-float v5, v3

    iget v0, v0, Landroid/graphics/Rect;->right:I

    const/4 v11, 0x0

    int-to-float v6, v0

    const/4 v7, 0x0

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->colors:[I

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->positions:[F

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v3, v2

    const/4 v11, 0x5

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->linGrad:Landroid/graphics/LinearGradient;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->pnGradient:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->linGrad:Landroid/graphics/LinearGradient;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->pnGradient:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_ba
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getOpacity()I
    .registers 3

    const/4 v1, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x5

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    return-void
.end method

.method public updateGradient([I[F)V
    .registers 4

    const/4 v0, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->colors:[I

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->positions:[F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->invalidate()V

    return-void
.end method
