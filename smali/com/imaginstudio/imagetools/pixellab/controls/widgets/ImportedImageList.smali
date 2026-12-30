###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ImportedImageList (com.imaginstudio.imagetools.pixellab.controls.widgets.ImportedImageList)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;
    }
.end annotation


# static fields
.field private static final margin:F


# instance fields
.field backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

.field listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;

.field private orientHorizontal:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->margin:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/R$styleable;->ImportedImageList:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f070090

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImportedImageList$-D6J2-TGSRnUmtMlLfYBiKB_PEQ;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImportedImageList$-D6J2-TGSRnUmtMlLfYBiKB_PEQ;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private clickedAt(FF)V
    .registers 9

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v5, 0x1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_22

    aget-object v3, v0, v2

    const/4 v5, 0x7

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)Landroid/graphics/RectF;

    move-result-object v4

    const/4 v5, 0x7

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    const/4 v5, 0x4

    if-eqz v4, :cond_1d

    invoke-direct {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->select(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    const/4 v5, 0x0

    return-void

    :cond_1d
    const/4 v5, 0x1

    add-int/lit8 v2, v2, 0x1

    const/4 v5, 0x1

    goto :goto_7

    :cond_22
    return-void
.end method

.method public static synthetic lambda$-D6J2-TGSRnUmtMlLfYBiKB_PEQ(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;)V
    .registers 2

    const/4 v0, 0x2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->updateImageList()V

    return-void
.end method

.method private select(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v5, 0x4

    array-length v1, v0

    const/4 v5, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_7
    const/4 v5, 0x3

    if-ge v3, v1, :cond_15

    const/4 v5, 0x1

    aget-object v4, v0, v3

    invoke-virtual {v4, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->setSelected(Z)V

    const/4 v5, 0x5

    add-int/lit8 v3, v3, 0x1

    const/4 v5, 0x0

    goto :goto_7

    :cond_15
    const/4 v0, 0x1

    const/4 v5, 0x3

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->setSelected(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;

    const/4 v5, 0x1

    if-eqz v0, :cond_23

    const/4 v5, 0x0

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;->selected(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    :cond_23
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->invalidate()V

    return-void
.end method

.method private updateImageList()V
    .registers 11

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    if-eqz v0, :cond_a

    const/4 v9, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getHeight()I

    move-result v0

    goto :goto_e

    :cond_a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getWidth()I

    move-result v0

    :goto_e
    const/4 v9, 0x7

    int-to-float v0, v0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v1

    const/4 v9, 0x1

    if-nez v1, :cond_1b

    const/4 v9, 0x6

    return-void

    :cond_1b
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v3, 0x2

    const/4 v3, 0x1

    const/4 v9, 0x5

    add-int/2addr v2, v3

    new-array v2, v2, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getUsedImageInfoBg()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v9, 0x7

    if-eqz v2, :cond_7f

    const/4 v9, 0x6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v5

    if-eq v5, v3, :cond_6d

    const/4 v6, 0x2

    if-eq v5, v6, :cond_59

    const/4 v2, 0x4

    if-eq v5, v2, :cond_42

    const/4 v9, 0x5

    goto :goto_7f

    :cond_42
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v9, 0x0

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getUsedBitmapBg()Landroid/graphics/Bitmap;

    move-result-object v6

    const/4 v9, 0x7

    invoke-virtual {p0, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v7

    invoke-direct {v5, p0, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    aput-object v5, v2, v4

    const/4 v9, 0x4

    goto :goto_7f

    :cond_59
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v9, 0x0

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v2

    const/4 v9, 0x0

    invoke-virtual {p0, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v7

    invoke-direct {v6, p0, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Landroid/graphics/RectF;)V

    aput-object v6, v5, v4

    goto :goto_7f

    :cond_6d
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v2

    const/4 v9, 0x2

    invoke-virtual {p0, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v7

    invoke-direct {v6, p0, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;ILandroid/graphics/RectF;)V

    aput-object v6, v5, v4

    :cond_7f
    :goto_7f
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    const/4 v9, 0x1

    aget-object v2, v2, v4

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->setSelected(Z)V

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    const/4 v9, 0x4

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_92
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v9, 0x6

    if-eqz v4, :cond_d1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    const/4 v9, 0x3

    check-cast v4, Ljava/lang/Integer;

    const/4 v9, 0x3

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v9, 0x5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v9, 0x3

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    const/4 v9, 0x4

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {p0, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v8

    const/4 v9, 0x0

    invoke-direct {v6, p0, v4, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    aput-object v6, v5, v3

    move v3, v7

    move v3, v7

    goto :goto_92

    :cond_d1
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->requestLayout()V

    const/4 v9, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->invalidate()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->selectFirst()V

    return-void
.end method


# virtual methods
.method getBoundsAt(IF)Landroid/graphics/RectF;
    .registers 7

    const/4 v3, 0x4

    new-instance v0, Landroid/graphics/RectF;

    const/4 v3, 0x7

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p2, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float p1, p1

    mul-float p1, p1, p2

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    if-eqz p2, :cond_11

    move p2, p1

    goto :goto_13

    :cond_11
    const/4 p2, 0x2

    const/4 p2, 0x0

    :goto_13
    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    if-eqz v2, :cond_19

    const/4 p1, 0x0

    const/4 p1, 0x0

    :cond_19
    invoke-virtual {v0, p2, p1}, Landroid/graphics/RectF;->offset(FF)V

    sget p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->margin:F

    invoke-virtual {v0, p1, p1}, Landroid/graphics/RectF;->inset(FF)V

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    const/4 v4, 0x5

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v4, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->isInEditMode()Z

    move-result v0

    const/4 v4, 0x7

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-nez v0, :cond_12

    const/4 v4, 0x3

    goto :goto_21

    :cond_12
    const/4 v4, 0x4

    array-length v1, v0

    const/4 v2, 0x0

    :goto_15
    const/4 v4, 0x6

    if-ge v2, v1, :cond_21

    aget-object v3, v0, v2

    invoke-virtual {v3, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x1

    goto :goto_15

    :cond_21
    :goto_21
    return-void
.end method

.method protected onMeasure(II)V
    .registers 6

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    const/4 v2, 0x7

    const/4 v1, 0x1

    const/4 v2, 0x6

    if-eqz v0, :cond_18

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz p1, :cond_13

    const/4 v2, 0x7

    array-length p1, p1

    mul-int v1, p1, p2

    :cond_13
    invoke-virtual {p0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->setMeasuredDimension(II)V

    const/4 v2, 0x2

    goto :goto_24

    :cond_18
    const/4 v2, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz p2, :cond_21

    array-length p2, p2

    const/4 v2, 0x3

    mul-int v1, p2, p1

    :cond_21
    invoke-virtual {p0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->setMeasuredDimension(II)V

    :goto_24
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x6

    const/4 v1, 0x1

    const/4 v2, 0x7

    if-ne v0, v1, :cond_16

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v2, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v2, 0x7

    invoke-direct {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->clickedAt(FF)V

    :cond_16
    const/4 v2, 0x4

    return v1
.end method

.method public selectFirst()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz v0, :cond_11

    const/4 v2, 0x2

    array-length v1, v0

    if-nez v1, :cond_a

    const/4 v2, 0x0

    goto :goto_11

    :cond_a
    const/4 v1, 0x0

    const/4 v2, 0x6

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->select(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    :cond_11
    :goto_11
    return-void
.end method

.method public setSelectListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;)V
    .registers 3

    const/4 v0, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ImportedImageList.OnImageListAction (com.imaginstudio.imagetools.pixellab.controls.widgets.ImportedImageList$OnImageListAction)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnImageListAction"
.end annotation


# virtual methods
.method public abstract selected(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ImportedImageList.ResImage (com.imaginstudio.imagetools.pixellab.controls.widgets.ImportedImageList$ResImage)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ResImage"
.end annotation


# instance fields
.field private bmp:Landroid/graphics/Bitmap;

.field private borderRad:F

.field private borderRadSelected:F

.field private final bounds:Landroid/graphics/RectF;

.field private color:I

.field private gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field private gradientCache:Landroid/graphics/Bitmap;

.field private imgArea:Landroid/graphics/Rect;

.field private pnt:Landroid/graphics/Paint;

.field private final pntBorder:Landroid/graphics/Paint;

.field private final pntBorderSelected:Landroid/graphics/Paint;

.field private selected:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

.field private thumbnail:Z

.field private type:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;ILandroid/graphics/RectF;)V
    .registers 6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/16 v1, 0x64

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRad:F

    const/4 p1, 0x2

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRadSelected:F

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->color:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->thumbnail:Z

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->buildPntImgArea()V

    return-void
.end method

.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .registers 6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/16 v1, 0x64

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRad:F

    const/4 p1, 0x2

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRadSelected:F

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    const/4 p1, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->thumbnail:Z

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidImage(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_5c

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->buildPntImgArea()V

    :cond_5c
    return-void
.end method

.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Landroid/graphics/RectF;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRad:F

    const/4 p1, 0x2

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRadSelected:F

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Landroid/graphics/RectF;)V
    .registers 6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    const/4 v1, 0x6

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/16 v1, 0x64

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRad:F

    const/4 p1, 0x2

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRadSelected:F

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->thumbnail:Z

    if-eqz p2, :cond_57

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->buildPntImgArea()V

    :cond_57
    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)Landroid/graphics/RectF;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    const/4 v0, 0x1

    return-object p0
.end method

.method private buildGradientCache()V
    .registers 7

    const/4 v5, 0x0

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v5, 0x4

    const/16 v1, 0x100

    const/4 v5, 0x2

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v5, 0x4

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradientCache:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradientCache:Landroid/graphics/Bitmap;

    invoke-direct {v0, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v3, Landroid/graphics/Rect;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v5, 0x7

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v1

    const/4 v5, 0x1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private buildPntImgArea()V
    .registers 6

    const/4 v4, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getIntrinsicWidth()I

    move-result v1

    const/4 v4, 0x4

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/4 v4, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getIntrinsicHeight()I

    move-result v2

    const/4 v4, 0x7

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getIntrinsicWidth()I

    move-result v2

    const/4 v4, 0x3

    int-to-float v2, v2

    mul-float v2, v2, v0

    float-to-int v2, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getIntrinsicHeight()I

    move-result v3

    const/4 v4, 0x1

    int-to-float v3, v3

    const/4 v4, 0x0

    mul-float v0, v0, v3

    float-to-int v0, v0

    const/4 v4, 0x6

    const/4 v3, 0x0

    invoke-direct {v1, v3, v3, v2, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/4 v4, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x2

    sub-float/2addr v1, v2

    float-to-int v1, v1

    const/4 v4, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    const/4 v4, 0x3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    const/4 v4, 0x7

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    float-to-int v2, v2

    const/4 v4, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->offset(II)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x4

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v4, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    const/4 v4, 0x5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    if-eq v0, v1, :cond_97

    const/4 v4, 0x5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_85

    goto :goto_9f

    :cond_85
    const/4 v4, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    if-eqz v0, :cond_9f

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    const/4 v4, 0x4

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_9f

    :cond_97
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    const/4 v4, 0x7

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->color:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_9f
    :goto_9f
    return-void
.end method

.method private getGradientColor(FF)I
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    if-nez v0, :cond_7

    const/4 p1, -0x7

    const/4 p1, -0x1

    return p1

    :cond_7
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradientCache:Landroid/graphics/Bitmap;

    if-nez v0, :cond_e

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->buildGradientCache()V

    :cond_e
    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradientCache:Landroid/graphics/Bitmap;

    const/4 v1, 0x3

    invoke-direct {p0, v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getImageColor(Landroid/graphics/Bitmap;FF)I

    move-result p1

    return p1
.end method

.method private getImageColor(Landroid/graphics/Bitmap;FF)I
    .registers 7

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidImage(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-nez v0, :cond_8

    const/4 p1, -0x1

    return p1

    :cond_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x6

    int-to-float v0, v0

    const/4 v2, 0x0

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p2, v0

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v2, 0x5

    int-to-float v0, v0

    mul-float p2, p2, v0

    float-to-int p2, p2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {p2, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->clipValue(III)I

    move-result p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    sub-float/2addr p3, v0

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    const/4 v2, 0x1

    int-to-float v0, v0

    div-float/2addr p3, v0

    const/4 v2, 0x2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/4 v2, 0x5

    int-to-float v0, v0

    const/4 v2, 0x7

    mul-float p3, p3, v0

    float-to-int p3, p3

    const/4 v2, 0x5

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/4 v2, 0x5

    add-int/lit8 v0, v0, -0x1

    invoke-static {p3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->clipValue(III)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    return p1
.end method


# virtual methods
.method public copyForDisplay(Landroid/graphics/RectF;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    invoke-direct {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Landroid/graphics/RectF;)V

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    const/4 v2, 0x6

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->color:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->color:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    if-eqz p1, :cond_20

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    const/4 v2, 0x1

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    :goto_21
    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 p1, 0x0

    const/4 v2, 0x3

    iput-boolean p1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->selected:Z

    const/4 v2, 0x4

    iput-boolean p1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->thumbnail:Z

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->buildPntImgArea()V

    return-object v0
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    if-eqz v0, :cond_70

    const/4 v4, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    const/4 v4, 0x2

    const/4 v1, 0x4

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidImage(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_70

    :cond_13
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidRect(Landroid/graphics/RectF;)Z

    move-result v0

    const/4 v4, 0x1

    if-nez v0, :cond_1d

    goto :goto_70

    :cond_1d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    const/4 v4, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    const/4 v4, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->thumbnail:Z

    if-eqz v0, :cond_43

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->selected:Z

    if-eqz v0, :cond_43

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRadSelected:F

    const/4 v4, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorderSelected:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_43
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    if-ne v0, v1, :cond_53

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 v4, 0x1

    goto :goto_5b

    :cond_53
    const/4 v4, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :goto_5b
    const/4 v4, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->thumbnail:Z

    const/4 v4, 0x7

    if-eqz v0, :cond_70

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->selected:Z

    if-nez v0, :cond_70

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->borderRad:F

    const/4 v4, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->pntBorder:Landroid/graphics/Paint;

    const/4 v4, 0x7

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_70
    :goto_70
    return-void
.end method

.method public getBounds()Landroid/graphics/RectF;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;

    const/4 v1, 0x4

    return-object v0
.end method

.method public getColorAt(FF)I
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    if-eqz v0, :cond_50

    iget v0, v0, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x0

    int-to-float v0, v0

    const/4 v2, 0x4

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_50

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    const/4 v2, 0x3

    int-to-float v0, v0

    const/4 v2, 0x7

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_50

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    const/4 v2, 0x3

    cmpl-float v0, p2, v0

    const/4 v2, 0x1

    if-ltz v0, :cond_50

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    const/4 v2, 0x3

    cmpg-float v0, p2, v0

    const/4 v2, 0x4

    if-gtz v0, :cond_50

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    const/4 v2, 0x3

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4d

    const/4 v2, 0x5

    const/4 v1, 0x2

    if-eq v0, v1, :cond_47

    const/4 v1, 0x2

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3e

    goto :goto_50

    :cond_3e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    const/4 v2, 0x7

    invoke-direct {p0, v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getImageColor(Landroid/graphics/Bitmap;FF)I

    move-result p1

    const/4 v2, 0x0

    return p1

    :cond_47
    const/4 v2, 0x6

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->getGradientColor(FF)I

    move-result p1

    return p1

    :cond_4d
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->color:I

    return p1

    :cond_50
    :goto_50
    const/4 p1, -0x1

    const/4 v2, 0x7

    return p1
.end method

.method public getImgArea()Landroid/graphics/Rect;
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->imgArea:Landroid/graphics/Rect;

    return-object v0
.end method

.method getIntrinsicHeight()I
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_10

    const/4 v2, 0x2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    const/4 v2, 0x5

    goto :goto_11

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0
.end method

.method getIntrinsicWidth()I
    .registers 4

    const/4 v2, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->type:I

    const/4 v1, 0x4

    const/4 v1, 0x4

    if-ne v0, v1, :cond_10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bmp:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    goto :goto_12

    :cond_10
    const/4 v0, 0x1

    const/4 v0, 0x1

    :goto_12
    return v0
.end method

.method public setSelected(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->selected:Z

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.$$Lambda$ImportedImageList$D6J2TGSRnUmtMlLfYBiKB_PEQ (com.imaginstudio.imagetools.pixellab.controls.widgets.-$$Lambda$ImportedImageList$-D6J2-TGSRnUmtMlLfYBiKB_PEQ)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImportedImageList$-D6J2-TGSRnUmtMlLfYBiKB_PEQ;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImportedImageList$-D6J2-TGSRnUmtMlLfYBiKB_PEQ;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$ImportedImageList$-D6J2-TGSRnUmtMlLfYBiKB_PEQ;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->lambda$-D6J2-TGSRnUmtMlLfYBiKB_PEQ(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;)V

    return-void
.end method
