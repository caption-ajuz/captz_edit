###### Class com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView (com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView)
.class public Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;
.super Landroid/widget/TextView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;,
        Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;
    }
.end annotation


# static fields
.field public static final FILL_TYPE_COLOR:I = 0x1

.field public static final FILL_TYPE_GRADIENT:I = 0x2


# instance fields
.field additionalHeightSpace:I

.field additionalWidthSpace:I

.field arcChord:F

.field arcHeight:F

.field boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private canvasStore:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end field

.field colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field curveCenter:Landroid/graphics/PointF;

.field public curveDegree:I

.field curvePaint:Landroid/text/TextPaint;

.field curveRadian:D

.field curveRadius:F

.field private curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

.field defaultColor:I

.field public drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

.field embossFilter:Landroid/graphics/EmbossMaskFilter;

.field fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private frozen:Z

.field gradient_bounds:Landroid/graphics/Rect;

.field inPaddingLeft:I

.field inPaddingRight:I

.field private includeEmbossInStroke:Z

.field public inner_color:I

.field public inner_dx:F

.field public inner_dy:F

.field inner_enabled:Z

.field public inner_r:F

.field public isCurved:Z

.field italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private justifyAlign:Z

.field private letterSpacing:I

.field private maxDim:I

.field offsetY:I

.field private originalText:Ljava/lang/String;

.field path:Landroid/graphics/Path;

.field pathDirection:Landroid/graphics/Path$Direction;

.field public spacing:I

.field public strokeColor:I

.field public strokeFillType:I

.field public strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field public strokeWidth:F

.field public stroke_enabled:Z

.field private tempBitmap:Landroid/graphics/Bitmap;

.field private tempCanvas:Landroid/graphics/Canvas;

.field textWidthLength:F

.field private textureShader:Landroid/graphics/BitmapShader;

.field tmpBottom:I

.field tmpLeft:I

.field tmpRight:I

.field tmpTop:I

.field public tmp_drawing3DDepth:Z

.field unCurvedText:Ljava/lang/String;

.field underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field public userMaxWidth:D

.field public userTextSize:F

.field private wordSpacing:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 8

    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    const/4 v1, 0x0

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpLeft:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpTop:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpRight:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpBottom:I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

    const/16 v2, 0x64

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxDim:I

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    const/high16 v2, -0x1000000

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->defaultColor:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    const/high16 v3, 0x41a00000    # 20.0f

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    iput-wide v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->spacing:I

    const/high16 v3, 0x40800000    # 4.0f

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeColor:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v3, 0x1

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    const/high16 v4, 0x40400000    # 3.0f

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    const/4 v4, 0x0

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    const-string v2, ""

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;-><init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$1;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmp_drawing3DDepth:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxDim:I

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    if-nez p2, :cond_91

    new-instance p2, Ljava/util/WeakHashMap;

    invoke-direct {p2}, Ljava/util/WeakHashMap;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    :cond_91
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMinWidth(I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    mul-float p1, p1, p2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateTextSize(F)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0c0119

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;)V

    invoke-virtual {p0, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setIncludeFontPadding(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)Z
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean p0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    return p0
.end method

.method private applyColorToCurve()V
    .registers 4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmp_drawing3DDepth:Z

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    const/4 v2, 0x3

    if-eqz v0, :cond_2a

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    const/4 v2, 0x5

    goto :goto_2a

    :cond_1a
    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    :cond_2a
    :goto_2a
    const/4 v2, 0x5

    return-void
.end method

.method private applyFontToCurve()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextLength()I

    move-result v1

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->isCoverAll(I)Z

    move-result v0

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextLength()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->isCoverAll(I)Z

    move-result v1

    const/4 v3, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    const/4 v3, 0x7

    if-eqz v1, :cond_24

    const/high16 v1, -0x41800000    # -0.25f

    goto :goto_25

    :cond_24
    const/4 v1, 0x0

    :goto_25
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSkewX(F)V

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    const/4 v3, 0x7

    if-eqz v0, :cond_40

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_40
    return-void
.end method

.method private drawCurvedText(Landroid/graphics/Canvas;)V
    .registers 10

    const/4 v7, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v7, 0x7

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1}, Landroid/text/TextPaint;->getShader()Landroid/graphics/Shader;

    move-result-object v1

    const/4 v7, 0x6

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v7, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->getSpacedText()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-gez v0, :cond_37

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    const/4 v7, 0x3

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    const/4 v7, 0x3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    const/4 v7, 0x4

    move v5, v0

    goto :goto_39

    :cond_37
    const/4 v0, 0x0

    const/4 v5, 0x0

    :goto_39
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    const/4 v4, 0x0

    move-object v1, p1

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawStuff(Landroid/graphics/Canvas;)V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/TextPaint;->clearShadowLayer()V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v0, :cond_f

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawCurvedText(Landroid/graphics/Canvas;)V

    goto :goto_13

    :cond_f
    const/4 v1, 0x7

    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    :goto_13
    const/4 v1, 0x5

    return-void
.end method

.method private generateTempCanvas(FF)V
    .registers 8

    const/4 v0, 0x2

    const/4 v4, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v4, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v4, 0x1

    aput-object v1, v0, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x3

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const/4 v4, 0x2

    const-string v1, "%dx%d"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    if-eqz v1, :cond_3f

    iget-object p1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    const/4 v4, 0x3

    check-cast p1, Landroid/graphics/Canvas;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    iget-object p1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    const/4 v4, 0x6

    check-cast p1, Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x7

    goto :goto_7e

    :cond_3f
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1}, Landroid/graphics/Canvas;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v1

    const/4 v4, 0x3

    int-to-float v1, v1

    mul-float v1, v1, p1

    const/4 v4, 0x1

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p2

    float-to-int v2, v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v4, 0x1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    const/4 v4, 0x6

    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    const/4 v4, 0x1

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    const/4 v4, 0x1

    new-instance p2, Landroid/util/Pair;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p2, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0, p2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_7e
    return-void
.end method

.method static varargs maxList([F)I
    .registers 5

    const/4 v0, 0x0

    aget v0, p0, v0

    const/4 v1, 0x1

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_15

    const/4 v3, 0x0

    aget v2, p0, v1

    const/4 v3, 0x6

    cmpl-float v2, v2, v0

    if-lez v2, :cond_12

    const/4 v3, 0x2

    aget v0, p0, v1

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_15
    float-to-int p0, v0

    return p0
.end method

.method private removeSpans(Landroid/text/SpannableString;)V
    .registers 8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v5, 0x7

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    const/4 v5, 0x4

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    array-length v1, v0

    const/4 v3, 0x1

    const/4 v3, 0x0

    :goto_16
    if-ge v3, v1, :cond_21

    const/4 v5, 0x1

    aget-object v4, v0, v3

    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_16

    :cond_21
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/ForegroundColorSpan;

    const-class v1, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v5, 0x0

    check-cast v0, [Landroid/text/style/ForegroundColorSpan;

    const/4 v5, 0x0

    array-length v1, v0

    const/4 v5, 0x1

    const/4 v3, 0x0

    :goto_38
    if-ge v3, v1, :cond_45

    const/4 v5, 0x2

    aget-object v4, v0, v3

    const/4 v5, 0x3

    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    const/4 v5, 0x3

    add-int/lit8 v3, v3, 0x1

    goto :goto_38

    :cond_45
    const/4 v5, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/StyleSpan;

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/StyleSpan;

    array-length v1, v0

    const/4 v3, 0x0

    :goto_58
    if-ge v3, v1, :cond_62

    aget-object v4, v0, v3

    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_58

    :cond_62
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/UnderlineSpan;

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/UnderlineSpan;

    const/4 v5, 0x5

    array-length v1, v0

    :goto_74
    const/4 v5, 0x0

    if-ge v2, v1, :cond_80

    aget-object v3, v0, v2

    const/4 v5, 0x0

    invoke-virtual {p1, v3}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_74

    :cond_80
    const/4 v5, 0x4

    return-void
.end method

.method public static useNewLetterSpacing()Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_a

    :cond_8
    const/4 v2, 0x0

    const/4 v0, 0x0

    :goto_a
    return v0
.end method


# virtual methods
.method applyJustifyAlign()V
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyJustifyAlign(Landroid/text/SpannableString;)V

    const/4 v1, 0x4

    return-void
.end method

.method applyJustifyAlign(Landroid/text/SpannableString;)V
    .registers 14

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/ScaleXSpan;

    const/4 v11, 0x7

    const/4 v2, 0x0

    const/4 v11, 0x7

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v11, 0x2

    check-cast v0, [Landroid/text/style/ScaleXSpan;

    array-length v1, v0

    const/4 v11, 0x3

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v1, :cond_23

    const/4 v11, 0x4

    aget-object v4, v0, v3

    const/4 v11, 0x0

    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    :cond_23
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    if-eqz v0, :cond_e1

    :try_start_27
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    const/4 v11, 0x5

    const/4 v1, 0x0

    const/4 v11, 0x1

    const/4 v3, 0x0

    :goto_2f
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLineCount()I

    move-result v4

    const/4 v11, 0x3

    add-int/lit8 v4, v4, -0x1

    if-ge v1, v4, :cond_e1

    const/4 v11, 0x7

    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v4

    add-int/lit8 v5, v3, 0x1

    const/4 v11, 0x5

    move v6, v5

    move v6, v5

    const/4 v7, 0x5

    const/4 v7, 0x0

    :goto_44
    add-int/lit8 v8, v4, -0x1

    const/16 v9, 0x20

    if-ge v6, v8, :cond_5d

    const/4 v11, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    const/4 v11, 0x6

    invoke-interface {v8, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    const/4 v11, 0x0

    if-ne v8, v9, :cond_59

    add-int/lit8 v7, v7, 0x1

    :cond_59
    add-int/lit8 v6, v6, 0x1

    const/4 v11, 0x4

    goto :goto_44

    :cond_5d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLayout()Landroid/text/Layout;

    move-result-object v10

    const/4 v11, 0x7

    invoke-virtual {v10}, Landroid/text/Layout;->getPaint()Landroid/text/TextPaint;

    move-result-object v10

    const/4 v11, 0x6

    invoke-static {v6, v3, v4, v10}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCompoundPaddingLeft()I

    move-result v10

    sub-int/2addr v6, v10

    const/4 v11, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCompoundPaddingRight()I

    move-result v10

    const/4 v11, 0x0

    sub-int/2addr v6, v10

    const/4 v11, 0x3

    int-to-float v6, v6

    sub-float/2addr v6, v3

    int-to-float v3, v7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    const-string v10, " "

    const-string v10, " "

    invoke-virtual {v7, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    const/4 v11, 0x3

    mul-float v3, v3, v7

    const/4 v11, 0x1

    div-float/2addr v6, v3

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v6, v3

    cmpl-float v3, v6, v3

    if-lez v3, :cond_b8

    :goto_9b
    const/4 v11, 0x4

    if-ge v5, v8, :cond_b8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    const/4 v11, 0x6

    if-ne v3, v9, :cond_b5

    new-instance v3, Landroid/text/style/ScaleXSpan;

    invoke-direct {v3, v6}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    add-int/lit8 v7, v5, 0x1

    const/16 v10, 0x21

    invoke-virtual {p1, v3, v5, v7, v10}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
    :try_end_b5
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_b5} :catch_bf

    :cond_b5
    add-int/lit8 v5, v5, 0x1

    goto :goto_9b

    :cond_b8
    const/4 v11, 0x7

    add-int/lit8 v1, v1, 0x1

    move v3, v4

    const/4 v11, 0x7

    goto/16 :goto_2f

    :catch_bf
    move-exception v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v11, 0x2

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v11, 0x5

    const-class v3, Landroid/text/style/ScaleXSpan;

    const/4 v11, 0x0

    invoke-virtual {p1, v2, v1, v3}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/ScaleXSpan;

    array-length v3, v1

    :goto_d4
    if-ge v2, v3, :cond_de

    aget-object v4, v1, v2

    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d4

    :cond_de
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_e1
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    return-void
.end method

.method public applySpacing()V
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpacing(Landroid/text/SpannableString;)V

    return-void
.end method

.method public applySpacing(Landroid/text/SpannableString;)V
    .registers 8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v5, 0x5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/ScaleXSpan;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v5, 0x7

    check-cast v0, [Landroid/text/style/ScaleXSpan;

    array-length v1, v0

    :goto_14
    const/4 v5, 0x1

    if-ge v2, v1, :cond_21

    const/4 v5, 0x0

    aget-object v3, v0, v2

    invoke-virtual {p1, v3}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    const/4 v5, 0x0

    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_21
    const/4 v5, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v5, 0x5

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x5

    const/4 v1, 0x1

    if-le v0, v1, :cond_a2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    const/4 v5, 0x3

    if-eqz v0, :cond_a2

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    const/4 v5, 0x1

    const/16 v3, 0x21

    const/high16 v4, 0x41200000    # 10.0f

    if-nez v2, :cond_6c

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    if-eqz v0, :cond_4f

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    const/4 v5, 0x4

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    const/4 v5, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    goto :goto_a2

    :cond_4f
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    int-to-float v0, v0

    div-float/2addr v0, v4

    :goto_53
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v5, 0x2

    if-ge v1, v2, :cond_a2

    new-instance v2, Landroid/text/style/ScaleXSpan;

    invoke-direct {v2, v0}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v2, v1, v4, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v1, v1, 0x2

    const/4 v5, 0x1

    goto :goto_53

    :cond_6c
    const/high16 v2, 0x3f800000    # 1.0f

    int-to-float v0, v0

    const/4 v5, 0x0

    div-float/2addr v0, v4

    add-float/2addr v0, v2

    :goto_72
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v5, 0x5

    if-ge v1, v2, :cond_a2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v5, 0x7

    invoke-interface {v2, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    const/4 v5, 0x0

    invoke-static {v2}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v4

    const/4 v5, 0x4

    if-nez v4, :cond_94

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_9f

    :cond_94
    new-instance v2, Landroid/text/style/ScaleXSpan;

    invoke-direct {v2, v0}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    add-int/lit8 v4, v1, 0x1

    const/4 v5, 0x4

    invoke-virtual {p1, v2, v1, v4, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_9f
    add-int/lit8 v1, v1, 0x1

    goto :goto_72

    :cond_a2
    :goto_a2
    const/4 v5, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public applySpans()V
    .registers 10

    const/4 v8, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v8, 0x1

    check-cast v0, Landroid/text/SpannableString;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpacing(Landroid/text/SpannableString;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeSpans(Landroid/text/SpannableString;)V

    const/4 v8, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v8, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1a
    :goto_1a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v8, 0x5

    const/4 v3, 0x0

    if-eqz v2, :cond_74

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x7

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v4

    const/4 v8, 0x0

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v8, 0x6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v5

    invoke-virtual {p0, v4, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    const/4 v8, 0x3

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    const/4 v8, 0x0

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    const/4 v8, 0x4

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v3, v5, :cond_1a

    if-lt v4, v3, :cond_1a

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v2

    const/4 v8, 0x4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    const/4 v8, 0x4

    invoke-direct {v5, v2}, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    const/16 v2, 0x22

    const/4 v8, 0x1

    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1a

    :cond_74
    const/4 v8, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    const/4 v8, 0x5

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_80
    :goto_80
    const/4 v8, 0x1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v4, 0x21

    if-eqz v2, :cond_d2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v7

    invoke-virtual {p0, v6, v7, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v6

    const/4 v8, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    const/4 v8, 0x6

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    const/4 v8, 0x4

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    const/4 v8, 0x5

    if-ge v5, v7, :cond_80

    if-lt v6, v5, :cond_80

    const/4 v8, 0x6

    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    const/4 v8, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v2

    invoke-direct {v7, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0, v7, v5, v6, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_80

    :cond_d2
    const/4 v8, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_dd
    :goto_dd
    const/4 v8, 0x2

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v8, 0x4

    if-eqz v2, :cond_12f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x1

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    const/4 v8, 0x2

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    const/4 v8, 0x0

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v2

    const/4 v8, 0x6

    invoke-virtual {p0, v6, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v2

    const/4 v8, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    const/4 v8, 0x4

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v8, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v8, 0x0

    if-ge v5, v6, :cond_dd

    if-lt v2, v5, :cond_dd

    new-instance v6, Landroid/text/style/StyleSpan;

    const/4 v7, 0x1

    const/4 v8, 0x2

    invoke-direct {v6, v7}, Landroid/text/style/StyleSpan;-><init>(I)V

    const/4 v8, 0x2

    invoke-virtual {v0, v6, v5, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_dd

    :cond_12f
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_139
    :goto_139
    const/4 v8, 0x2

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_184

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x3

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v2

    invoke-virtual {p0, v6, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v2

    const/4 v8, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v8, 0x3

    if-ge v5, v6, :cond_139

    if-lt v2, v5, :cond_139

    new-instance v6, Landroid/text/style/StyleSpan;

    const/4 v8, 0x1

    const/4 v7, 0x2

    invoke-direct {v6, v7}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0, v6, v5, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_139

    :cond_184
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_18e
    :goto_18e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1db

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v8, 0x4

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    const/4 v8, 0x5

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    const/4 v8, 0x3

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const/4 v8, 0x7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    const/4 v8, 0x6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v2

    invoke-virtual {p0, v6, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v8, 0x5

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    const/4 v8, 0x7

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    const/4 v8, 0x0

    if-ge v5, v6, :cond_18e

    if-lt v2, v5, :cond_18e

    new-instance v6, Landroid/text/style/UnderlineSpan;

    invoke-direct {v6}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v0, v6, v5, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_18e

    :cond_1db
    return-void
.end method

.method public clearStroke()V
    .registers 3

    const/4 v0, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x2

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public clearStyles(II)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v1, 0x7

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->removeInterval(II)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v1, 0x6

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->removeInterval(II)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->removeInterval(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    const/4 v1, 0x7

    return-void
.end method

.method public createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 5

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :try_start_2
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_e} :catch_10

    const/4 v2, 0x1

    goto :goto_14

    :catch_10
    :try_start_10
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_14} :catch_14

    :catch_14
    :goto_14
    return-object v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 3

    const/4 v0, 0x4

    invoke-super {p0, p1}, Landroid/widget/TextView;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    const/4 v6, 0x7

    if-eqz v0, :cond_74

    const/4 v6, 0x4

    const/16 v0, 0x9

    new-array v0, v0, [F

    const/4 v6, 0x2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x5

    const/4 v1, 0x0

    aget v1, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v3, 0x0

    const/4 v3, 0x4

    const/4 v6, 0x1

    aget v0, v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float v0, v0, v2

    const/4 v6, 0x3

    float-to-int v0, v0

    const/4 v6, 0x2

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v6, 0x0

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v6, 0x5

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v6, 0x5

    invoke-super {p0, v1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    const/4 v6, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v3, Landroid/graphics/BitmapShader;

    const/4 v6, 0x2

    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v0, 0x0

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_77

    :cond_74
    invoke-super {p0, p1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    :goto_77
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

    if-eqz v0, :cond_7e

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;->done(Landroid/graphics/Canvas;)V

    :cond_7e
    return-void
.end method

.method public freeze()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    return-void
.end method

.method public getLetterSpace()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    return v0
.end method

.method public getTextLength()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    const/4 v1, 0x2

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_c

    :cond_a
    const/4 v0, 0x5

    const/4 v0, 0x0

    :goto_c
    return v0
.end method

.method public invalidate()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/widget/TextView;->invalidate()V

    :cond_7
    return-void
.end method

.method public invalidate(IIII)V
    .registers 7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->invalidate(IIII)V

    :cond_7
    return-void
.end method

.method public invalidate(Landroid/graphics/Rect;)V
    .registers 4

    const/4 v1, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    const/4 v1, 0x5

    if-nez v0, :cond_9

    invoke-super {p0, p1}, Landroid/widget/TextView;->invalidate(Landroid/graphics/Rect;)V

    :cond_9
    return-void
.end method

.method public isJustifyAlign()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    const/4 v1, 0x7

    return v0
.end method

.method public isWordSpacing()Z
    .registers 3

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    return v0
.end method

.method negativePart(F)F
    .registers 5

    const/4 v0, 0x6

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_7

    goto :goto_b

    :cond_7
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    :goto_b
    const/4 v2, 0x4

    return v0
.end method

.method public offsetEnd(III)I
    .registers 6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-nez v0, :cond_14

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_14

    sub-int/2addr p2, p1

    const/4 v1, 0x2

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p2, p3

    :cond_14
    return p2
.end method

.method public offsetStart(I)I
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-nez v0, :cond_14

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    if-nez v0, :cond_14

    const/4 v1, 0x7

    mul-int/lit8 p1, p1, 0x2

    const/4 v1, 0x6

    add-int/lit8 p1, p1, -0x1

    :cond_14
    return p1
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v1, p1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-nez v2, :cond_d

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyJustifyAlign()V

    :cond_d
    const/16 v2, 0x9

    new-array v2, v2, [F

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v3, 0x0

    const/4 v3, 0x0

    aget v4, v2, v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/4 v6, 0x4

    const/4 v6, 0x4

    aget v2, v2, v6

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    const/4 v6, 0x7

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setDither(Z)V

    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    const/4 v8, 0x7

    const/4 v8, 0x0

    if-eqz v5, :cond_182

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/TextPaint;->getMaskFilter()Landroid/graphics/MaskFilter;

    move-result-object v5

    iget-boolean v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    if-nez v9, :cond_53

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    :cond_53
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->freeze()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeColorSpans()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCurrentTextColor()I

    move-result v9

    new-instance v10, Landroid/text/TextPaint;

    invoke-direct {v10}, Landroid/text/TextPaint;-><init>()V

    invoke-virtual {v10, v6}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    invoke-virtual {v10, v6}, Landroid/text/TextPaint;->setDither(Z)V

    invoke-virtual {v10, v6}, Landroid/text/TextPaint;->setFilterBitmap(Z)V

    new-instance v11, Landroid/text/TextPaint;

    invoke-direct {v11}, Landroid/text/TextPaint;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v12, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    sget-object v12, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    const/4 v13, 0x6

    const/4 v13, 0x2

    if-ne v12, v13, :cond_9a

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    if-eqz v12, :cond_9a

    const/high16 v12, -0x1000000

    goto :goto_9c

    :cond_9a
    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeColor:I

    :goto_9c
    invoke-virtual {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    invoke-virtual {v10, v14}, Landroid/text/TextPaint;->setStrokeWidth(F)V

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setColor(I)V

    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;

    invoke-direct {v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;-><init>()V

    sget v14, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v15, 0x13

    if-ne v14, v15, :cond_e7

    const-wide v14, 0x406fe00000000000L    # 255.0

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextSize()F

    move-result v3

    float-to-double v6, v3

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v14, v6

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v3

    float-to-double v6, v3

    invoke-static {v14, v15, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    double-to-float v3, v6

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v3

    float-to-int v6, v6

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result v7

    int-to-float v7, v7

    mul-float v7, v7, v3

    float-to-int v7, v7

    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v14}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v12, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;->setBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v12, v3, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;->scale(FF)V

    goto :goto_103

    :cond_e7
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v4

    float-to-int v3, v3

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float v6, v6, v2

    float-to-int v6, v6

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v12, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;->setBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v12, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;->scale(FF)V

    :goto_103
    invoke-virtual {v10, v8}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    if-ne v3, v13, :cond_11e

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    if-eqz v3, :cond_11e

    const/16 v3, 0xff

    invoke-virtual {v10, v3}, Landroid/text/TextPaint;->setAlpha(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget-object v7, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    invoke-virtual {v3, v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v3

    invoke-virtual {v10, v3}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_11e
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3, v10}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v3, :cond_137

    new-instance v3, Landroid/text/TextPaint;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    invoke-direct {v3, v7}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    :cond_137
    invoke-direct {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v7, 0x6

    const/4 v7, 0x1

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    new-instance v7, Landroid/graphics/RectF;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v10

    int-to-float v10, v10

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result v12

    int-to-float v12, v12

    const/4 v13, 0x7

    const/4 v13, 0x0

    invoke-direct {v7, v13, v13, v10, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v6, v8, v7, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3, v11}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    invoke-virtual {v0, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->restoreColorSpans()V

    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    if-nez v3, :cond_179

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    :cond_179
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unfreeze()V

    invoke-super/range {p0 .. p0}, Landroid/widget/TextView;->invalidate()V

    invoke-super/range {p0 .. p0}, Landroid/widget/TextView;->requestLayout()V

    :cond_182
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v3, :cond_197

    new-instance v3, Landroid/text/TextPaint;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyColorToCurve()V

    :cond_197
    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3}, Landroid/text/TextPaint;-><init>()V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    if-eqz v5, :cond_1b0

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_1b0
    invoke-direct/range {p0 .. p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    if-eqz v5, :cond_1be

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    :cond_1be
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_enabled:Z

    if-eqz v3, :cond_2ad

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->freeze()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeColorSpans()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCurrentTextColor()I

    move-result v3

    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5}, Landroid/text/TextPaint;-><init>()V

    const/4 v6, 0x6

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setDither(Z)V

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setFilterBitmap(Z)V

    new-instance v6, Landroid/text/TextPaint;

    invoke-direct {v6}, Landroid/text/TextPaint;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    invoke-virtual {v5, v8}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-direct {v0, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->generateTempCanvas(FF)V

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setColor(I)V

    invoke-virtual {v5, v8}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v2, :cond_21b

    new-instance v2, Landroid/text/TextPaint;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    :cond_21b
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setColor(I)V

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    new-instance v2, Landroid/graphics/BlurMaskFilter;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    sget-object v7, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v4, v7}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    invoke-virtual {v2, v4, v7}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v2, :cond_265

    new-instance v2, Landroid/text/TextPaint;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    :cond_265
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    :try_start_26a
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V
    :try_end_26f
    .catch Ljava/lang/IllegalStateException; {:try_start_26a .. :try_end_26f} :catch_26f

    :catch_26f
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x0

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/Rect;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v7

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v9

    const/4 v10, 0x6

    const/4 v10, 0x0

    invoke-direct {v5, v10, v10, v7, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v4, v8, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v10, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->restoreColorSpans()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unfreeze()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    :cond_2ad
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    invoke-super/range {p0 .. p5}, Landroid/widget/TextView;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    const/4 v1, 0x0

    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    const/4 v1, 0x3

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz p1, :cond_2f

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcChord:F

    float-to-int p1, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result p2

    add-int/2addr p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    add-int/2addr p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcHeight:F

    float-to-int p2, p2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalHeightSpace:I

    add-int/2addr p2, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingBottom()I

    move-result v0

    const/4 v1, 0x4

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMeasuredDimension(II)V

    const/4 v1, 0x6

    goto :goto_3d

    :cond_2f
    const/4 v1, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result p1

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result p2

    const/4 v1, 0x5

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMeasuredDimension(II)V

    :goto_3d
    return-void
.end method

.method public postInvalidate()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    const/4 v1, 0x4

    if-nez v0, :cond_8

    invoke-super {p0}, Landroid/widget/TextView;->postInvalidate()V

    :cond_8
    return-void
.end method

.method public postInvalidate(IIII)V
    .registers 7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->postInvalidate(IIII)V

    :cond_7
    return-void
.end method

.method printRect(Landroid/graphics/Rect;I)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x3

    const-string v1, "line : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    const-string p2, "etsf   :L:"

    const-string p2, " : Left : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p1, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", top : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    iget p2, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", right : "

    const/4 v2, 0x5

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x6

    iget p2, p1, Landroid/graphics/Rect;->right:I

    const/4 v2, 0x6

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    const-string p2, "b ,m tm:o t"

    const-string p2, ", bottom : "

    const/4 v2, 0x1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    const/4 v2, 0x5

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x6

    const-string p2, "justify"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x4

    return-void
.end method

.method public removeColorSpans()V
    .registers 7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    const/4 v5, 0x0

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v5, 0x3

    const-class v2, Landroid/text/style/ForegroundColorSpan;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/ForegroundColorSpan;

    array-length v2, v1

    :goto_1a
    if-ge v3, v2, :cond_26

    aget-object v4, v1, v3

    const/4 v5, 0x2

    invoke-virtual {v0, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    const/4 v5, 0x3

    goto :goto_1a

    :cond_26
    return-void
.end method

.method public requestLayout()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_8

    const/4 v1, 0x6

    invoke-super {p0}, Landroid/widget/TextView;->requestLayout()V

    :cond_8
    const/4 v1, 0x7

    return-void
.end method

.method public restoreColorSpans()V
    .registers 8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    const/4 v6, 0x1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    const/4 v3, 0x0

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v4

    const/4 v6, 0x7

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/4 v6, 0x4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    const/4 v6, 0x4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v5

    invoke-virtual {p0, v4, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v4

    const/4 v6, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    const/4 v6, 0x7

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v3, v5, :cond_11

    const/4 v6, 0x4

    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    const/4 v6, 0x7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v2

    const/4 v6, 0x5

    invoke-direct {v5, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v2, 0x21

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_11

    :cond_64
    const/4 v6, 0x1

    return-void
.end method

.method public returnActualText()Ljava/lang/String;
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    const/4 v1, 0x4

    return-object v0
.end method

.method public setBlack()V
    .registers 7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    const/high16 v2, -0x1000000

    invoke-direct {v1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextLength()I

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0x21

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    const/4 v5, 0x7

    return-void
.end method

.method public setBoldToSelection(II)V
    .registers 6

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    const/4 v2, 0x4

    return-void
.end method

.method public setColorToSelection(III)V
    .registers 7

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    const/4 v2, 0x1

    invoke-direct {v1, p2, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(III)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    const/4 v2, 0x5

    return-void
.end method

.method public setCurve(I)V
    .registers 11

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    const/4 v8, 0x2

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v8, 0x3

    if-eqz v0, :cond_2a

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-nez v0, :cond_2a

    const/4 v8, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    const/4 v8, 0x7

    if-nez v0, :cond_26

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    const/4 v8, 0x6

    int-to-float v0, v0

    const/4 v8, 0x5

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    goto :goto_2a

    :cond_26
    const/4 v8, 0x4

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    :cond_2a
    :goto_2a
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    const/4 v8, 0x2

    if-eqz p1, :cond_3a

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    const/4 v8, 0x4

    const p1, 0x7fffffff

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaxWidth(I)V

    :cond_3a
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz p1, :cond_1ed

    new-instance p1, Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    const/4 v8, 0x5

    invoke-virtual {p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->setText(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->getSpacedText()Ljava/lang/String;

    move-result-object p1

    const/4 v8, 0x3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unCurvedText:Ljava/lang/String;

    new-instance p1, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    const/4 v8, 0x2

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->pathDirection:Landroid/graphics/Path$Direction;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unCurvedText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/4 v8, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textWidthLength:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    const/4 v8, 0x2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v8, 0x4

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    const/4 v8, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textWidthLength:F

    float-to-double v2, v0

    iget-wide v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    const/4 v8, 0x6

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v4

    double-to-float v0, v2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    const/4 v8, 0x2

    const/high16 v0, 0x40000000    # 2.0f

    const/4 v8, 0x5

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    mul-float v2, v2, v0

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v0, v3

    mul-float v2, v2, v0

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcChord:F

    const/4 v8, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    add-float/2addr v0, v1

    const/4 v8, 0x2

    iget-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    div-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v8, 0x3

    sub-float v2, v3, v2

    mul-float v0, v0, v2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcHeight:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-lez v0, :cond_d7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    mul-int/lit8 v0, v0, 0x2

    neg-int v0, v0

    goto :goto_ee

    :cond_d7
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    const/4 v8, 0x2

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    const/4 v8, 0x3

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    neg-int v0, v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    const/4 v8, 0x4

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x2

    :goto_ee
    const/4 v8, 0x5

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    const/4 v8, 0x5

    int-to-float v0, v0

    iget-wide v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    const/4 v8, 0x0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v2, v4

    mul-float v0, v0, v2

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    const/4 v8, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    const/4 v8, 0x5

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    const/4 v8, 0x3

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    const/4 v8, 0x3

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-gez v2, :cond_136

    const/4 v8, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    int-to-float v1, v1

    iget-wide v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    div-double/2addr v4, v6

    const/4 v8, 0x0

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const/4 v8, 0x5

    double-to-float v2, v4

    sub-float v2, v3, v2

    const/4 v8, 0x0

    mul-float v1, v1, v2

    :cond_136
    const/4 v8, 0x4

    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalHeightSpace:I

    const/16 v0, 0x5a

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    const/4 v8, 0x4

    iget p1, p1, Landroid/graphics/Paint$FontMetricsInt;->top:I

    const/4 v8, 0x4

    int-to-float p1, p1

    const/4 v8, 0x4

    sub-float/2addr v1, p1

    const/4 v8, 0x7

    float-to-int p1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v1

    const/4 v8, 0x0

    add-int/2addr p1, v1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    const/4 v8, 0x0

    if-gez p1, :cond_18b

    sget-object p1, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    const/4 v8, 0x5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->pathDirection:Landroid/graphics/Path$Direction;

    const/16 v0, -0x5a

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    neg-float p1, p1

    float-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    int-to-float p1, p1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcHeight:F

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v2

    add-int/2addr v1, v2

    const/4 v8, 0x0

    int-to-float v1, v1

    const/4 v8, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    const/4 v8, 0x0

    int-to-float v2, v2

    iget-wide v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    const/4 v8, 0x0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v4, v4

    sub-float/2addr v3, v4

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    add-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    :cond_18b
    const/4 v8, 0x3

    new-instance p1, Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcChord:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result v2

    const/4 v8, 0x4

    int-to-float v2, v2

    const/4 v8, 0x3

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result v2

    const/4 v8, 0x6

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    const/4 v8, 0x5

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    int-to-float v3, v2

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    int-to-float v3, v3

    const/4 v8, 0x4

    sub-float/2addr v1, v3

    const/4 v8, 0x4

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v8, 0x4

    mul-float v1, v1, v3

    int-to-float v2, v2

    const/4 v8, 0x7

    add-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    int-to-float v2, v2

    invoke-direct {p1, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v8, 0x1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    const/4 v8, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->pathDirection:Landroid/graphics/Path$Direction;

    const/4 v8, 0x1

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    new-instance p1, Landroid/graphics/Matrix;

    const/4 v8, 0x3

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    const/4 v8, 0x6

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    const/4 v8, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    const/4 v8, 0x4

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    const/4 v8, 0x3

    invoke-virtual {v0, p1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    :cond_1ed
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->requestLayout()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->postInvalidate()V

    return-void
.end method

.method public setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    const/4 v0, 0x1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setIncludeEmbossInStroke(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    const/4 v0, 0x7

    return-void
.end method

.method public setInnerShadow(ZFFFI)V
    .registers 7

    const/4 v0, 0x6

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_enabled:Z

    const/4 v0, 0x2

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_enabled:Z

    const/4 v0, 0x5

    if-eqz p1, :cond_1b

    const/4 v0, 0x6

    const p1, 0x3dcccccd    # 0.1f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v0, 0x3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    const/4 v0, 0x3

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    :cond_1b
    const/4 v0, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    return-void
.end method

.method public setItalicToSelection(II)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setJustifyAlign(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpace(I)V

    :cond_8
    return-void
.end method

.method public setLetterSpace(I)V
    .registers 4

    if-eqz p1, :cond_5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    :cond_5
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz v0, :cond_c

    const/4 v1, 0x4

    if-nez p1, :cond_19

    :cond_c
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eq v0, p1, :cond_19

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;)V

    const/4 v1, 0x3

    goto :goto_1f

    :cond_19
    const/4 v1, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpacing()V

    :goto_1f
    return-void
.end method

.method public setLineSpacing(FF)V
    .registers 4

    const/4 v0, 0x7

    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v0, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updatePaddings()V

    return-void
.end method

.method public setMaskFilter(Landroid/graphics/EmbossMaskFilter;)V
    .registers 5

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x7

    if-lt v0, v1, :cond_b

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    const/4 v2, 0x6

    goto :goto_12

    :cond_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    :goto_12
    const/4 v2, 0x5

    return-void
.end method

.method public setStrokeFill(ZFIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 7

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz p1, :cond_19

    const/4 v0, 0x0

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-nez p1, :cond_f

    const p2, 0x3dcccccd    # 0.1f

    :cond_f
    const/4 v0, 0x3

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeColor:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    const/4 v0, 0x0

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    :cond_19
    const/4 v0, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updatePaddings()V

    return-void
.end method

.method public setTextureShader(Landroid/graphics/BitmapShader;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    return-void
.end method

.method public setUnderToSelection(II)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v2, 0x0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setWordSpacing(Z)V
    .registers 3

    const/4 v0, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    const/4 v0, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;)V

    const/4 v0, 0x5

    return-void
.end method

.method public textUpdated()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    const/4 v1, 0x4

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setCurve(I)V

    :cond_a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->requestLayout()V

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->postInvalidate()V

    return-void
.end method

.method public unfreeze()V
    .registers 3

    const/4 v0, 0x5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    return-void
.end method

.method updateEnds(II)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    const/4 v1, 0x3

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    return-void
.end method

.method public updatePaddings()V
    .registers 12

    const/4 v10, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result v0

    const/4 v10, 0x7

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpLeft:I

    sub-int/2addr v0, v1

    const/4 v1, 0x2

    new-array v2, v1, [F

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    const/high16 v4, 0x3f000000    # 0.5f

    const/4 v5, 0x0

    if-eqz v3, :cond_18

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    mul-float v3, v3, v4

    goto :goto_19

    :cond_18
    const/4 v3, 0x0

    :goto_19
    const/4 v6, 0x0

    const/4 v10, 0x7

    aput v3, v2, v6

    const/high16 v3, 0x40a00000    # 5.0f

    const/4 v7, 0x1

    aput v3, v2, v7

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v2

    add-int/2addr v0, v2

    const/4 v10, 0x0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    add-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result v2

    iget v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpRight:I

    sub-int/2addr v2, v8

    new-array v8, v1, [F

    iget-boolean v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    const/4 v10, 0x1

    if-eqz v9, :cond_3e

    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    mul-float v9, v9, v4

    goto :goto_40

    :cond_3e
    const/4 v9, 0x7

    const/4 v9, 0x0

    :goto_40
    aput v9, v8, v6

    const/4 v10, 0x3

    aput v3, v8, v7

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v3

    const/4 v10, 0x1

    add-int/2addr v2, v3

    const/4 v10, 0x2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    const/4 v10, 0x7

    add-int/2addr v2, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v3

    const/4 v10, 0x5

    iget v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpTop:I

    sub-int/2addr v3, v8

    new-array v8, v7, [F

    iget-boolean v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz v9, :cond_63

    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    mul-float v9, v9, v4

    goto :goto_64

    :cond_63
    const/4 v9, 0x0

    :goto_64
    aput v9, v8, v6

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v8

    const/4 v10, 0x3

    add-int/2addr v3, v8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingBottom()I

    move-result v8

    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpBottom:I

    sub-int/2addr v8, v9

    new-array v1, v1, [F

    iget-boolean v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz v9, :cond_80

    const/4 v10, 0x0

    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    const/4 v10, 0x1

    mul-float v4, v4, v9

    goto :goto_82

    :cond_80
    const/4 v10, 0x5

    const/4 v4, 0x0

    :goto_82
    const/4 v10, 0x1

    aput v4, v1, v6

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->spacing:I

    const/4 v10, 0x0

    int-to-float v4, v4

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->negativePart(F)F

    move-result v4

    aput v4, v1, v7

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v1

    add-int/2addr v8, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpLeft:I

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpTop:I

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpRight:I

    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpBottom:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    const/4 v10, 0x1

    if-lez v1, :cond_a4

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_a6

    :cond_a4
    const/4 v1, 0x2

    const/4 v1, 0x0

    :goto_a6
    neg-int v4, v0

    int-to-float v4, v4

    invoke-static {v6, v6, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    const/4 v10, 0x3

    invoke-virtual {p0, v1, v4, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setShadowLayer(FFFI)V

    invoke-virtual {p0, v0, v3, v2, v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setPadding(IIII)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public updateText(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x5

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;I)V

    return-void
.end method

.method public updateText(Ljava/lang/String;I)V
    .registers 5

    const/4 v0, -0x1

    const/4 v1, 0x7

    if-eq p2, v0, :cond_6

    const/4 v1, 0x2

    goto :goto_c

    :cond_6
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    :goto_c
    const/4 v1, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-virtual {p0, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateEnds(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz p2, :cond_47

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-eqz p2, :cond_20

    goto :goto_47

    :cond_20
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_3a

    const/4 v1, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    const-string p2, ".(?=.)"

    const-string v0, "$0\u200a"

    const/4 v1, 0x5

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    goto :goto_57

    :cond_3a
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result p2

    if-eqz p2, :cond_57

    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    const/4 v1, 0x5

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    goto :goto_57

    :cond_47
    :goto_47
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result p2

    const/4 v1, 0x1

    if-eqz p2, :cond_52

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    :cond_52
    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    :cond_57
    :goto_57
    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public updateTextSize(F)V
    .registers 10

    const/4 v7, 0x3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    float-to-double v0, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextSize(IF)V

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    iget-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    cmpl-double v6, v2, v4

    if-eqz v6, :cond_29

    float-to-double v4, p1

    const/4 v7, 0x0

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v0

    const/4 v7, 0x0

    mul-double v2, v2, v4

    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    iget-wide v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    const/4 v7, 0x2

    double-to-int p1, v0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaxWidth(I)V

    :cond_29
    const/4 v7, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView$1)
.class synthetic Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation

###### Class com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView.CurveText (com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView$CurveText)
.class Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CurveText"
.end annotation


# instance fields
.field curveSpacing:I

.field spacedText:Ljava/lang/String;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

.field unspacedText:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->this$0:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;-><init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)V

    return-void
.end method


# virtual methods
.method applySpacing()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    if-lez v0, :cond_41

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "$0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    const/4 v1, 0x0

    :goto_12
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    div-int/lit8 v2, v2, 0xa

    const/4 v3, 0x4

    if-ge v1, v2, :cond_23

    const-string v2, "/0s0ua"

    const-string v2, "\u200a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    :cond_23
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->this$0:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->access$100(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)Z

    move-result v2

    const/4 v3, 0x7

    if-eqz v2, :cond_32

    const/4 v3, 0x6

    const-string v2, ".(?=\\s)"

    goto :goto_34

    :cond_32
    const-string v2, ".(?=.)"

    :goto_34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    goto :goto_56

    :cond_41
    if-nez v0, :cond_49

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    const/4 v3, 0x0

    goto :goto_56

    :cond_49
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    const-string v1, "\\s"

    const-string v2, ""

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    :goto_56
    return-void
.end method

.method getSpacedText()Ljava/lang/String;
    .registers 3

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    return-object v0
.end method

.method setText(Ljava/lang/String;I)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_d

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    if-eq v0, p2, :cond_16

    :cond_d
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    const/4 v1, 0x4

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->applySpacing()V

    :cond_16
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView.onFinishDraw (com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView$onFinishDraw)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "onFinishDraw"
.end annotation


# virtual methods
.method public abstract done(Landroid/graphics/Canvas;)V
.end method
