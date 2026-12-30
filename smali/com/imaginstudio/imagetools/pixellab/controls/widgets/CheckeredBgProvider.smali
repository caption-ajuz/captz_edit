###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.CheckeredBgProvider (com.imaginstudio.imagetools.pixellab.controls.widgets.CheckeredBgProvider)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;
.super Landroid/view/View;


# instance fields
.field private backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field private bounds:Landroid/graphics/Rect;

.field pntCheckers:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->pntCheckers:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->pntCheckers:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->init()V

    return-void
.end method

.method static drawGrid(Landroid/graphics/Rect;Landroid/graphics/Canvas;ILandroid/graphics/Paint;)V
    .registers 17

    move-object v0, p0

    move-object v7, p1

    move-object v7, p1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    const/4 v1, -0x7

    const/4 v1, -0x1

    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v8, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v9, 0x0

    :goto_1b
    mul-int v10, v9, p2

    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-ge v10, v1, :cond_5b

    const/4 v11, 0x4

    const/4 v11, 0x0

    :goto_25
    mul-int v1, v11, p2

    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-ge v1, v2, :cond_58

    add-int v2, v1, p2

    add-int v3, v10, p2

    rem-int/lit8 v4, v11, 0x2

    const/4 v5, 0x5

    const/4 v5, 0x1

    if-nez v4, :cond_3a

    const/4 v4, 0x7

    const/4 v4, 0x1

    goto :goto_3c

    :cond_3a
    const/4 v4, 0x1

    const/4 v4, 0x0

    :goto_3c
    rem-int/lit8 v6, v9, 0x2

    if-nez v6, :cond_41

    goto :goto_43

    :cond_41
    const/4 v5, 0x6

    const/4 v5, 0x0

    :goto_43
    if-ne v4, v5, :cond_55

    int-to-float v4, v1

    int-to-float v5, v10

    int-to-float v6, v2

    int-to-float v12, v3

    move-object v1, p1

    move-object v1, p1

    move v2, v4

    move v2, v4

    move v3, v5

    move v4, v6

    move v5, v12

    move-object/from16 v6, p3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_55
    add-int/lit8 v11, v11, 0x1

    goto :goto_25

    :cond_58
    add-int/lit8 v9, v9, 0x1

    goto :goto_1b

    :cond_5b
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method


# virtual methods
.method init()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x5

    const v1, 0x7f070090

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v2, 0x7

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->pntCheckers:Landroid/graphics/Paint;

    const-string v1, "#b1b1b1"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->bounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_19

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_19
    return-void
.end method

.method public setBounds(Landroid/graphics/Rect;)V
    .registers 4

    if-eqz p1, :cond_d

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->bounds:Landroid/graphics/Rect;

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->invalidate()V

    :cond_d
    const/4 v1, 0x5

    return-void
.end method
