###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector (com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;
.super Landroid/support/v7/widget/AppCompatTextView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;
    }
.end annotation


# instance fields
.field DRAG_HANDLE_1:I

.field DRAG_HANDLE_2:I

.field currText:Ljava/lang/String;

.field dragId:I

.field escapeTouchFor:Landroid/widget/ScrollView;

.field fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private frozen:Z

.field handle:Landroid/graphics/Rect;

.field handle1:Landroid/graphics/PointF;

.field handle1F:Landroid/graphics/PointF;

.field handle2:Landroid/graphics/PointF;

.field handle2F:Landroid/graphics/PointF;

.field handleDrawable:Landroid/graphics/Bitmap;

.field handleDrawable1:Landroid/graphics/Bitmap;

.field handleMargin:I

.field private maxHeight:I

.field paddingSides:I

.field previousPos:Landroid/graphics/PointF;

.field public selectionEnd:I

.field public selectionStart:I

.field showBackground:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    new-instance v1, Landroid/graphics/PointF;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    new-instance v2, Landroid/graphics/Rect;

    const/16 v3, 0x19

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v3

    invoke-direct {v2, v0, v0, v4, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->paddingSides:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const-string p1, "new text"

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->currText:Ljava/lang/String;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7

    invoke-direct {p0, p1, p2}, Landroid/support/v7/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    const/4 p2, 0x2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    const/4 p2, 0x0

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0x19

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v2

    invoke-direct {v1, p2, p2, v3, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->paddingSides:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const-string p1, "new text"

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->currText:Ljava/lang/String;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateFonts()V

    return-void
.end method

.method private getRectToLeft(Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .registers 6

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    const/4 v3, 0x5

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    const/4 v3, 0x6

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->offsetTo(FF)V

    return-object v0
.end method

.method private getRectToRight(Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .registers 5

    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->offsetTo(FF)V

    return-object v0
.end method

.method private updateFonts()V
    .registers 9

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v7, 0x1

    const-class v2, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    array-length v2, v1

    const/4 v7, 0x6

    const/4 v4, 0x0

    :goto_1b
    if-ge v4, v2, :cond_25

    aget-object v5, v1, v4

    invoke-virtual {v0, v5}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1b

    :cond_25
    const/4 v7, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v7, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_31
    :goto_31
    const/4 v7, 0x4

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_78

    const/4 v7, 0x4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v7, 0x1

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v7, 0x6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v7, 0x1

    if-ge v4, v6, :cond_31

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v2

    const/4 v7, 0x7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-direct {v6, v2}, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    const/16 v2, 0x22

    invoke-virtual {v0, v6, v4, v5, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_31

    :cond_78
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    const/4 v7, 0x3

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setSelection(II)V

    const/4 v7, 0x5

    return-void
.end method


# virtual methods
.method public createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 5

    const/4 v2, 0x2

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :try_start_3
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_f} :catch_11

    const/4 v2, 0x6

    goto :goto_16

    :catch_11
    :try_start_11
    const/4 v2, 0x4

    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_16} :catch_16

    :catch_16
    :goto_16
    return-object v0
.end method

.method dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 7

    new-instance v0, Landroid/graphics/PointF;

    iget v1, p2, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x6

    iget v2, p1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x5

    sub-float/2addr v1, v2

    iget p2, p2, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, p1

    invoke-direct {v0, v1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x0

    iget p1, v0, Landroid/graphics/PointF;->x:F

    iget p2, v0, Landroid/graphics/PointF;->x:F

    mul-float p1, p1, p2

    iget p2, v0, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x0

    iget v0, v0, Landroid/graphics/PointF;->y:F

    mul-float p2, p2, v0

    add-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    const/4 v3, 0x1

    double-to-float p1, p1

    return p1
.end method

.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    const/4 v2, 0x7

    return p1
.end method

.method public freezeRedraw()V
    .registers 3

    const/4 v0, 0x1

    const/4 v1, 0x7

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    const/4 v1, 0x5

    return-void
.end method

.method public getCharIndexFromCoordinate(FF)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    const/4 v1, 0x3

    if-eqz v0, :cond_1a

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    float-to-int p2, p2

    invoke-virtual {v0, p2}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p2

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1

    :cond_1a
    const/4 p1, -0x1

    const/4 v1, 0x1

    return p1
.end method

.method public getFontsIds()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v1, 0x3

    return-object v0
.end method

.method public init()V
    .registers 6

    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setGravity(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    const/4 v4, 0x7

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    const/4 v4, 0x5

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v2, v3

    const/4 v4, 0x3

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setPadding(IIII)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v4, 0x4

    const v1, 0x7f070138

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v4, 0x7

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable:Landroid/graphics/Bitmap;

    const v1, 0x7f070139

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v4, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable1:Landroid/graphics/Bitmap;

    return-void
.end method

.method public invalidate()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/support/v7/widget/AppCompatTextView;->invalidate()V

    :cond_7
    return-void
.end method

.method public invalidate(IIII)V
    .registers 7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->invalidate(IIII)V

    :cond_7
    return-void
.end method

.method public invalidate(Landroid/graphics/Rect;)V
    .registers 4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_8

    const/4 v1, 0x5

    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;->invalidate(Landroid/graphics/Rect;)V

    :cond_8
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    const/4 v4, 0x0

    invoke-super {p0, p1}, Landroid/support/v7/widget/AppCompatTextView;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v4, 0x5

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    const/4 v4, 0x4

    int-to-float v0, v0

    const/4 v4, 0x1

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v4, 0x7

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v4, 0x5

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-eqz v1, :cond_4d

    const/4 v4, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToLeft(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x3

    invoke-virtual {p1, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v4, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToRight(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {p1, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_4d
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v4, 0x3

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 10

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    const/4 v7, 0x7

    sub-float/2addr v1, v2

    const/4 v7, 0x7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    const/4 v7, 0x3

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    const/4 v7, 0x5

    and-int/lit16 p1, p1, 0xff

    const/4 v1, 0x1

    const/4 v7, 0x6

    if-eqz p1, :cond_2c5

    const/4 v7, 0x0

    if-eq p1, v1, :cond_2bb

    const/4 v2, 0x5

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2c

    goto/16 :goto_365

    :cond_2c
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    if-ne p1, v3, :cond_176

    new-instance p1, Landroid/graphics/PointF;

    const/4 v7, 0x2

    iget v3, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x6

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    iget v4, v0, Landroid/graphics/PointF;->y:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    const/4 v7, 0x2

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v7, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    const/4 v7, 0x7

    iget v4, p1, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x6

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v3, v4, p1}, Landroid/graphics/PointF;->offset(FF)V

    new-instance p1, Landroid/graphics/PointF;

    const/4 v7, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    const/4 v7, 0x5

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    const/4 v7, 0x5

    int-to-float v5, v5

    const/4 v7, 0x0

    sub-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    const/4 v7, 0x0

    div-int/2addr v5, v2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    float-to-int v3, v3

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    const/4 v7, 0x2

    invoke-virtual {v3, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v3

    const/4 v7, 0x4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    const/4 v7, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x6

    invoke-virtual {v5, p1, v6}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v4, v5}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    const/4 v7, 0x5

    invoke-virtual {v5, p1, v4}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    const/4 v7, 0x0

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    const/4 v7, 0x3

    if-le v5, v6, :cond_eb

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    new-instance p1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float v2, v4, v2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v5, v3, v5

    invoke-direct {p1, v2, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    const/4 v7, 0x1

    invoke-virtual {v2, v4, v3}, Landroid/graphics/PointF;->set(FF)V

    const/4 v7, 0x6

    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x7

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v2, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x3

    invoke-virtual {v0, v2, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_365

    :cond_eb
    const/4 v7, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    const/4 v7, 0x5

    iget v4, v4, Landroid/graphics/PointF;->y:F

    float-to-int v4, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    const/4 v7, 0x5

    sub-int/2addr v4, v5

    const/4 v7, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    const/4 v7, 0x1

    div-int/2addr v5, v2

    sub-int/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v2, v3

    const/4 v7, 0x7

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x6

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    invoke-virtual {v4, p1, v3}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    if-ne p1, v4, :cond_143

    add-int/2addr p1, v1

    const/4 v7, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    const/4 v7, 0x7

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v3

    :cond_143
    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    new-instance p1, Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    const/4 v7, 0x5

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float v4, v3, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v5, v2, v5

    invoke-direct {p1, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    invoke-virtual {v4, v3, v2}, Landroid/graphics/PointF;->set(FF)V

    new-instance v2, Landroid/graphics/PointF;

    const/4 v7, 0x3

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v2, p1, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x6

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v2, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_365

    :cond_176
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    if-ne p1, v3, :cond_365

    new-instance p1, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x5

    sub-float/2addr v3, v4

    iget v4, v0, Landroid/graphics/PointF;->y:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x4

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    const/4 v7, 0x6

    iget v4, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v3, v4, p1}, Landroid/graphics/PointF;->offset(FF)V

    const/4 v7, 0x5

    new-instance p1, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    const/4 v7, 0x5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    const/4 v7, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    div-int/2addr v5, v2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    const/4 v7, 0x5

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    float-to-int v3, v3

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    const/4 v7, 0x1

    invoke-virtual {v3, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v3

    const/4 v7, 0x0

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    const/4 v7, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    const/4 v7, 0x0

    iget v6, v6, Landroid/graphics/PointF;->x:F

    invoke-virtual {v5, p1, v6}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    const/4 v7, 0x0

    invoke-virtual {v5, p1, v4}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    if-ge v5, v6, :cond_230

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    new-instance p1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    const/4 v7, 0x1

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float v2, v4, v2

    const/4 v7, 0x3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x2

    sub-float v5, v3, v5

    invoke-direct {p1, v2, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-virtual {v2, v4, v3}, Landroid/graphics/PointF;->set(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x4

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v7, 0x1

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    const/4 v7, 0x4

    iget v2, p1, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x3

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v2, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_365

    :cond_230
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    float-to-int v4, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    sub-int/2addr v4, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    const/4 v7, 0x1

    div-int/2addr v5, v2

    sub-int/2addr v4, v5

    const/4 v7, 0x7

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    const/4 v7, 0x2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    const/4 v7, 0x4

    iget v4, v4, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x5

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const/4 v7, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    invoke-virtual {v4, p1, v3}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    if-ne p1, v4, :cond_286

    sub-int/2addr p1, v1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    const/4 v7, 0x6

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v3

    :cond_286
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    new-instance p1, Landroid/graphics/PointF;

    const/4 v7, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    const/4 v7, 0x3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float v4, v3, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    const/4 v7, 0x6

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v5, v2, v5

    invoke-direct {p1, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-virtual {v4, v3, v2}, Landroid/graphics/PointF;->set(FF)V

    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x7

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    const/4 v7, 0x5

    iget v2, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x3

    invoke-virtual {v0, v2, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_365

    :cond_2bb
    const/4 p1, -0x1

    const/4 p1, -0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    const/4 v7, 0x6

    goto/16 :goto_365

    :cond_2c5
    const/4 v7, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    const/4 v7, 0x1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToRight(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object p1

    const/4 v7, 0x1

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v3

    const/4 v7, 0x0

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, p1, Landroid/graphics/RectF;->top:F

    iget v2, p1, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x6

    const/16 v3, 0xa

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    iput v2, p1, Landroid/graphics/RectF;->right:F

    iget v2, p1, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x3

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    iput v2, p1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToLeft(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v7, 0x4

    iget v4, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iput v4, v2, Landroid/graphics/RectF;->top:F

    iget v4, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v5

    const/4 v7, 0x3

    int-to-float v5, v5

    sub-float/2addr v4, v5

    const/4 v7, 0x3

    iput v4, v2, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x1

    iget v4, v2, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x2

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v3

    const/4 v7, 0x7

    int-to-float v3, v3

    add-float/2addr v4, v3

    const/4 v7, 0x3

    iput v4, v2, Landroid/graphics/RectF;->right:F

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v4, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    const/4 v7, 0x4

    if-eqz v2, :cond_340

    const/4 v7, 0x7

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v4, v0, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x7

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    const/4 v7, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    if-eqz v2, :cond_340

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    :cond_340
    iget v2, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x0

    iget v3, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    const/4 v7, 0x4

    if-eqz p1, :cond_365

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    new-instance p1, Landroid/graphics/PointF;

    const/4 v7, 0x2

    iget v2, v0, Landroid/graphics/PointF;->x:F

    const/4 v7, 0x4

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {p1, v2, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    const/4 v7, 0x3

    if-eqz p1, :cond_365

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    :cond_365
    :goto_365
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->invalidate()V

    const/4 v7, 0x3

    return v1
.end method

.method public postInvalidate()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    const/4 v1, 0x1

    if-nez v0, :cond_8

    invoke-super {p0}, Landroid/support/v7/widget/AppCompatTextView;->postInvalidate()V

    :cond_8
    return-void
.end method

.method public postInvalidate(IIII)V
    .registers 7

    const/4 v1, 0x2

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_8

    invoke-super {p0, p1, p2, p3, p4}, Landroid/support/v7/widget/AppCompatTextView;->postInvalidate(IIII)V

    :cond_8
    return-void
.end method

.method public rectRad(Landroid/graphics/Rect;)F
    .registers 7

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    const/4 v4, 0x5

    mul-int v0, v0, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    const/4 v4, 0x7

    mul-int v1, v1, p1

    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    double-to-float p1, v0

    const/4 v4, 0x2

    return p1
.end method

.method public requestLayout()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    invoke-super {p0}, Landroid/support/v7/widget/AppCompatTextView;->requestLayout()V

    :cond_8
    const/4 v1, 0x2

    return-void
.end method

.method public setFontToSelected(Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v6, 0x0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    const/4 v6, 0x6

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v5

    const/4 v6, 0x3

    invoke-direct {v4, p1, v5}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;-><init>(Ljava/lang/String;Landroid/graphics/Typeface;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(IILcom/imaginstudio/imagetools/pixellab/font/customTypeface;)V

    const/4 v6, 0x2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateFonts()V

    return-void
.end method

.method public setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    if-eqz p1, :cond_3

    goto :goto_8

    :cond_3
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    :goto_8
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v0, 0x5

    return-void
.end method

.method public setParentTouchInterceptor(Landroid/widget/ScrollView;)V
    .registers 3

    const/4 v0, 0x6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    return-void
.end method

.method public setSelection(II)V
    .registers 5

    const/4 v1, 0x5

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    const/4 v1, 0x2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setShowBackground(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    const/4 v0, 0x0

    return-void
.end method

.method public unfreezeRedraw()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->requestLayout()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->invalidate()V

    return-void
.end method

.method public updateBackgroundColor()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    if-eqz v0, :cond_c

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_c
    const/4 v1, 0x4

    return-void
.end method

.method public updateSelection()V
    .registers 9

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v7, 0x1

    check-cast v0, Landroid/text/SpannableString;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v7, 0x5

    const-class v2, Landroid/text/style/BackgroundColorSpan;

    const/4 v7, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/BackgroundColorSpan;

    array-length v2, v1

    const/4 v4, 0x0

    :goto_1c
    if-ge v4, v2, :cond_27

    aget-object v5, v1, v4

    const/4 v7, 0x1

    invoke-virtual {v0, v5}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1c

    :cond_27
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    const/4 v7, 0x5

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v7, 0x3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v7, 0x2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    const/4 v7, 0x3

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    const/4 v7, 0x6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v7, 0x0

    new-instance v3, Landroid/text/style/BackgroundColorSpan;

    const/4 v7, 0x2

    const/16 v4, 0x9c

    const/4 v7, 0x2

    const/16 v5, 0xce

    const/4 v7, 0x5

    const/16 v6, 0xff

    invoke-static {v4, v5, v6}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    const/4 v7, 0x1

    invoke-direct {v3, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    const/4 v7, 0x5

    const/16 v4, 0x21

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public updateText(Ljava/lang/String;)V
    .registers 4

    sget-object v0, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    const/4 v1, 0x7

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateBackgroundColor()V

    const/4 p1, 0x5

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    const/4 v1, 0x4

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    const/4 v1, 0x2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateText(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    const/4 v1, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;
.super Landroid/graphics/drawable/Drawable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateBackgroundColor()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 10

    const-string v7, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/graphics/Paint;

    const/4 v7, 0x1

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v1

    const/4 v7, 0x6

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/16 v1, 0x8d

    const/16 v2, 0x8b

    const/4 v7, 0x6

    invoke-static {v1, v2, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v7, 0x2

    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getPaddingLeft()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    const/4 v7, 0x2

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->paddingSides:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    const/4 v7, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getPaddingTop()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v4

    const/4 v7, 0x7

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    const/4 v7, 0x4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getPaddingRight()I

    move-result v5

    const/4 v7, 0x4

    sub-int/2addr v4, v5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->paddingSides:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    const/4 v7, 0x4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getHeight()I

    move-result v5

    const/4 v7, 0x3

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getPaddingBottom()I

    move-result v6

    const/4 v7, 0x5

    sub-int/2addr v5, v6

    int-to-float v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v7, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-boolean v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    if-eqz v2, :cond_77

    const/4 v7, 0x6

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_77
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v2, -0x1

    const/4 v7, 0x3

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .registers 3

    const/4 v1, 0x4

    const/4 v0, 0x0

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    const/4 v0, 0x0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector$3)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setSelection(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    const/4 v5, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    const/4 v5, 0x4

    if-eqz v0, :cond_71

    :try_start_c
    const/4 v5, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {v1, v2}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    const/4 v5, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    const/4 v5, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    const/4 v5, 0x6

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-virtual {v1, v2}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    const/4 v5, 0x2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v3

    const/4 v5, 0x7

    invoke-virtual {v2, v3}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    const/4 v5, 0x3

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_6f} :catch_70

    goto :goto_71

    :catch_70
    move-exception v0

    :cond_71
    :goto_71
    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    const/4 v5, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->postInvalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector.circle (com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector$circle)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "circle"
.end annotation


# instance fields
.field center:Landroid/graphics/PointF;

.field rad:F

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;Landroid/graphics/PointF;F)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/PointF;

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->rad:F

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->rad:F

    return-void
.end method

.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;Landroid/graphics/Rect;)V
    .registers 6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->rad:F

    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->rectRad(Landroid/graphics/Rect;)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->rad:F

    return-void
.end method


# virtual methods
.method public getCenter()Landroid/graphics/PointF;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    return-object v0
.end method

.method public getRad()F
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->rad:F

    return v0
.end method

.method offset(FF)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/PointF;->offset(FF)V

    return-void
.end method

.method offsetCopy(FF)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;
    .registers 7

    const/4 v3, 0x2

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    const/4 v3, 0x0

    iget v1, v1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x0

    invoke-virtual {v0, p1, p2}, Landroid/graphics/PointF;->offset(FF)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->rad:F

    const/4 v3, 0x1

    invoke-direct {p1, p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;Landroid/graphics/PointF;F)V

    return-object p1
.end method

.method public setCenter(Landroid/graphics/PointF;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->center:Landroid/graphics/PointF;

    return-void
.end method

.method public setRad(F)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;->rad:F

    return-void
.end method
