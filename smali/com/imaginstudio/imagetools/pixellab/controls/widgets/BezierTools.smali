###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;
.super Landroid/widget/LinearLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;
    }
.end annotation


# instance fields
.field bezierMode:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

.field capSelector:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

.field closePathButton:Landroid/view/View;

.field currBezier:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

.field divideButton:Landroid/view/View;

.field fillOptions:Landroid/view/View;

.field fill_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

.field fill_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

.field maskMode:Z

.field navigationOptions:Landroid/view/ViewGroup;

.field oldScroll:I

.field openPathButton:Landroid/view/View;

.field primaryOptions:Landroid/view/ViewGroup;

.field removePButton:Landroid/view/View;

.field rotButton:Landroid/view/View;

.field rotSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field rotateOptions:Landroid/widget/LinearLayout;

.field scaleButton:Landroid/view/View;

.field scaleOptions:Landroid/widget/LinearLayout;

.field scaleSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field secondaryOptions:Landroid/view/ViewGroup;

.field strokeOptions:Landroid/view/View;

.field stroke_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

.field stroke_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field stroke_width:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;Z)V
    .registers 14

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->oldScroll:I

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->maskMode:Z

    const v1, 0x7f0a0022

    invoke-static {p1, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    const v2, 0x7f05002c

    invoke-static {p1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v1

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->currBezier:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->currBezier:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->disableStroke()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->currBezier:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->toggleNumberView(Z)V

    const v1, 0x7f080065

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->currBezier:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const v1, 0x7f080138

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0c005e

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v8, 0x3

    move-object v3, v9

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const v1, 0x7f08003e

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0c0049

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v3, v9

    move-object v4, p1

    invoke-direct/range {v3 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const p1, 0x7f080060

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->bezierMode:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 p1, 0x2

    const/4 v1, 0x3

    if-eqz p3, :cond_97

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->bezierMode:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    new-array v4, p1, [I

    fill-array-data v4, :array_196

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->addItems([I)V

    goto :goto_a1

    :cond_97
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->bezierMode:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    new-array v4, v1, [I

    fill-array-data v4, :array_19e

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->addItems([I)V

    :goto_a1
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->bezierMode:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;

    invoke-direct {v4, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;)V

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;)V

    const v3, 0x7f080071

    const v4, 0x7f080069

    if-nez p3, :cond_c5

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addFillOptions(Landroid/widget/LinearLayout;)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout;

    invoke-direct {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addStrokeOptions(Landroid/widget/LinearLayout;)V

    :cond_c5
    const v5, 0x7f080072

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->openPathButton:Landroid/view/View;

    const v5, 0x7f080066

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->closePathButton:Landroid/view/View;

    if-eqz p3, :cond_e0

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->closePathButton:Landroid/view/View;

    const/16 v5, 0x8

    invoke-virtual {p3, v5}, Landroid/view/View;->setVisibility(I)V

    :cond_e0
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fillOptions:Landroid/view/View;

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->strokeOptions:Landroid/view/View;

    const p3, 0x7f08006b

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/view/ViewGroup;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->navigationOptions:Landroid/view/ViewGroup;

    const p3, 0x7f08006a

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->removePButton:Landroid/view/View;

    const p3, 0x7f080067

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->divideButton:Landroid/view/View;

    const p3, 0x7f080070

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleButton:Landroid/view/View;

    const p3, 0x7f08006f

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotButton:Landroid/view/View;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->navigationOptions:Landroid/view/ViewGroup;

    const/4 v3, 0x6

    new-array v3, v3, [Landroid/view/View;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->removePButton:Landroid/view/View;

    aput-object v4, v3, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->divideButton:Landroid/view/View;

    aput-object v0, v3, v2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->closePathButton:Landroid/view/View;

    aput-object v0, v3, p1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->openPathButton:Landroid/view/View;

    aput-object p1, v3, v1

    const/4 p1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleButton:Landroid/view/View;

    aput-object v0, v3, p1

    const/4 p1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotButton:Landroid/view/View;

    aput-object v0, v3, p1

    invoke-direct {p0, p3, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addButtonsListeners(Landroid/view/ViewGroup;[Landroid/view/View;)V

    const p1, 0x7f08005e

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    const p3, 0x7f08005d

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageButton;

    sget v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setColorFilter(I)V

    sget v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {p3, v0}, Landroid/widget/ImageButton;->setColorFilter(I)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;

    invoke-direct {v0, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;

    invoke-direct {p1, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;)V

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f08005f

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->primaryOptions:Landroid/view/ViewGroup;

    const p1, 0x7f080063

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->secondaryOptions:Landroid/view/ViewGroup;

    const p1, 0x7f080061

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotateOptions:Landroid/widget/LinearLayout;

    const p1, 0x7f080062

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleOptions:Landroid/widget/LinearLayout;

    return-void

    :array_196
    .array-data 4
        0x7f07010b
        0x7f070159
    .end array-data

    :array_19e
    .array-data 4
        0x7f070067
        0x7f07010b
        0x7f070159
    .end array-data
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->restoreScroll()V

    return-void
.end method

.method private varargs addButtonsListeners(Landroid/view/ViewGroup;[Landroid/view/View;)V
    .registers 7

    const/4 v3, 0x7

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v1, 0x0

    :goto_4
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x6

    if-ge v1, v2, :cond_20

    const/4 v3, 0x6

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Landroid/widget/ImageButton;

    if-eqz v2, :cond_1c

    const/4 v3, 0x6

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1c
    add-int/lit8 v1, v1, 0x1

    const/4 v3, 0x2

    goto :goto_4

    :cond_20
    array-length p1, p2

    :goto_21
    const/4 v3, 0x7

    if-ge v0, p1, :cond_2c

    aget-object v1, p2, v0

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_21

    :cond_2c
    const/4 v3, 0x7

    return-void
.end method

.method private addFillOptions(Landroid/widget/LinearLayout;)V
    .registers 16

    const/4 v0, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f0c009c

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x4

    const/4 v6, 0x2

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, 0x64

    invoke-direct {v1, v2, v0, v3, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v13}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/4 v10, 0x0

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v12, -0x1

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$6;

    invoke-direct {v1, p0, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f0c00ed

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x6

    const/4 v4, 0x0

    const/4 v6, 0x5

    const/4 v6, 0x3

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addRotOptions(Landroid/widget/LinearLayout;)V
    .registers 11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v8, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    const/4 v8, 0x2

    return-void

    :cond_b
    const/4 v8, 0x7

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    const/4 v8, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    const v4, 0x7f0c00a6

    const/4 v8, 0x2

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, v0

    const/4 v8, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v8, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v8, 0x3

    const/16 v4, -0xb4

    const/16 v5, 0xb4

    invoke-direct {v2, v3, v4, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    const/4 v8, 0x3

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;

    const/4 v8, 0x5

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    const/4 v8, 0x4

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v8, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v8, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addScaleOptions(Landroid/widget/LinearLayout;)V
    .registers 11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v8, 0x7

    const/16 v1, 0x2d

    const/4 v8, 0x4

    if-eqz v0, :cond_c

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    return-void

    :cond_c
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v8, 0x5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    const/4 v8, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v8, 0x6

    const v4, 0x7f0c003c

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/16 v6, 0x64

    const/4 v7, 0x2

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v8, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x5f

    invoke-direct {v2, v3, v4, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;

    const/4 v8, 0x7

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v8, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private addStrokeOptions(Landroid/widget/LinearLayout;)V
    .registers 16

    const/4 v0, 0x3

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f0c0144

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->defaultStrokeWidth:I

    const/4 v4, 0x3

    const/4 v4, 0x1

    const/4 v6, 0x3

    const/4 v6, 0x3

    move-object v1, v7

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, 0x14

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v3

    sget v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->defaultStrokeWidth:I

    invoke-direct {v1, v2, v0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_width:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0c009c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v11, 0x1

    const/16 v12, 0x64

    const/4 v13, 0x7

    const/4 v13, 0x2

    move-object v8, v1

    move-object v8, v1

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v4, 0x64

    invoke-direct {v2, v3, v0, v4, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v13}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/4 v10, 0x3

    const/4 v10, 0x1

    const/4 v12, -0x7

    const/4 v12, -0x1

    move-object v8, v0

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_width:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;

    invoke-direct {v2, p0, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->capSelector:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->capSelector:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v2, 0x7

    const/4 v2, 0x3

    new-array v2, v2, [I

    fill-array-data v2, :array_fe

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->addItems([I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->capSelector:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$12;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;)V

    invoke-virtual {p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_width:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v2, 0x11

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v2, 0xa

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->capSelector:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getContext()Landroid/content/Context;

    move-result-object v1

    const v3, 0x7f0c01a1

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v5, 0x0

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    nop

    :array_fe
    .array-data 4
        0x7f0701a8
        0x7f07008a
        0x7f0701d4
    .end array-data
.end method

.method private restoreScroll()V
    .registers 4

    :try_start_0
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v2, 0x0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    check-cast v0, Landroid/widget/ScrollView;
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    goto :goto_2b

    :catch_12
    :try_start_12
    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v2, 0x5

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    check-cast v0, Landroid/widget/ScrollView;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_29} :catch_2a

    goto :goto_2b

    :catch_2a
    const/4 v0, 0x0

    :goto_2b
    if-nez v0, :cond_2e

    return-void

    :cond_2e
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$4;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private saveScroll()V
    .registers 3

    :try_start_0
    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x2

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    check-cast v0, Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->oldScroll:I
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_1a

    const/4 v1, 0x6

    goto :goto_37

    :catch_1a
    :try_start_1a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x6

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    const/4 v1, 0x1

    check-cast v0, Landroid/widget/ScrollView;

    check-cast v0, Landroid/widget/ScrollView;

    const/4 v1, 0x2

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->oldScroll:I
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_37} :catch_37

    :catch_37
    :goto_37
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v2, 0x5

    if-nez v0, :cond_6

    return-void

    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v2, 0x1

    const/4 v0, 0x0

    const/4 v2, 0x5

    const/16 v1, 0x8

    packed-switch p1, :pswitch_data_92

    :pswitch_12
    goto/16 :goto_91

    :pswitch_14
    const/4 v2, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->openSelected()V

    goto :goto_91

    :pswitch_1b
    const/4 v2, 0x2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->saveScroll()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotateOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->primaryOptions:Landroid/view/ViewGroup;

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->secondaryOptions:Landroid/view/ViewGroup;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleOptions:Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addScaleOptions(Landroid/widget/LinearLayout;)V

    goto :goto_91

    :pswitch_3b
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->saveScroll()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleOptions:Landroid/widget/LinearLayout;

    const/4 v2, 0x6

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotateOptions:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->primaryOptions:Landroid/view/ViewGroup;

    const/4 v2, 0x5

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->secondaryOptions:Landroid/view/ViewGroup;

    const/4 v2, 0x5

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotateOptions:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addRotOptions(Landroid/widget/LinearLayout;)V

    const/4 v2, 0x3

    goto :goto_91

    :pswitch_5d
    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v2, 0x4

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->removeSelectedBezier()V

    goto :goto_91

    :pswitch_65
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->selectPrevBezier()V

    goto :goto_91

    :pswitch_6b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->selectNextBezier()V

    goto :goto_91

    :pswitch_71
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v2, 0x5

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->removeSelectedPoint()V

    const/4 v2, 0x6

    goto :goto_91

    :pswitch_79
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->copySelected()V

    goto :goto_91

    :pswitch_7f
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->divideNext()V

    goto :goto_91

    :pswitch_85
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v2, 0x6

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->closeSelected()V

    goto :goto_91

    :pswitch_8c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->addNew()V

    :goto_91
    return-void

    :pswitch_data_92
    .packed-switch 0x7f080064
        :pswitch_8c
        :pswitch_12
        :pswitch_85
        :pswitch_7f
        :pswitch_79
        :pswitch_12
        :pswitch_71
        :pswitch_12
        :pswitch_6b
        :pswitch_65
        :pswitch_5d
        :pswitch_3b
        :pswitch_1b
        :pswitch_12
        :pswitch_14
    .end packed-switch
.end method

.method public setMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->bezierMode:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne p1, v1, :cond_9

    const/4 v1, 0x0

    const/4 v1, 0x0

    goto :goto_11

    :cond_9
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne p1, v1, :cond_10

    const/4 v2, 0x3

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x2

    :goto_11
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz v0, :cond_1c

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setCurrMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V

    :cond_1c
    return-void
.end method

.method public updateActionsVisibility(IZZZ)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->divideButton:Landroid/view/View;

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-nez p4, :cond_f

    if-eqz p2, :cond_c

    const/4 v3, 0x7

    if-eqz p3, :cond_f

    :cond_c
    const/4 p2, 0x1

    const/4 p2, 0x0

    goto :goto_11

    :cond_f
    const/16 p2, 0x8

    :goto_11
    const/4 v3, 0x7

    invoke-virtual {v0, p2}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotButton:Landroid/view/View;

    const/4 p4, 0x1

    if-le p1, p4, :cond_1d

    const/4 v0, 0x0

    const/4 v3, 0x5

    goto :goto_1f

    :cond_1d
    const/16 v0, 0x8

    :goto_1f
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleButton:Landroid/view/View;

    if-le p1, p4, :cond_29

    const/4 v0, 0x0

    goto :goto_2c

    :cond_29
    const/4 v3, 0x7

    const/16 v0, 0x8

    :goto_2c
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->closePathButton:Landroid/view/View;

    if-le p1, p4, :cond_3e

    const/4 v3, 0x5

    if-nez p3, :cond_3e

    const/4 v3, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->maskMode:Z

    const/4 v3, 0x7

    if-nez v0, :cond_3e

    const/4 v0, 0x0

    goto :goto_41

    :cond_3e
    const/4 v3, 0x5

    const/16 v0, 0x8

    :goto_41
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->openPathButton:Landroid/view/View;

    const/4 v3, 0x3

    if-le p1, p4, :cond_53

    const/4 v3, 0x5

    if-eqz p3, :cond_53

    const/4 v3, 0x0

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->maskMode:Z

    const/4 v3, 0x0

    if-nez p1, :cond_53

    goto :goto_55

    :cond_53
    const/16 v1, 0x8

    :goto_55
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public updateFor(ILjava/util/ArrayList;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;",
            ">;)V"
        }
    .end annotation

    if-ltz p1, :cond_116

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v8, 0x7

    sub-int/2addr v0, v1

    const/4 v8, 0x0

    if-le p1, v0, :cond_e

    goto/16 :goto_116

    :cond_e
    const/4 v8, 0x1

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->currBezier:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    const/4 v8, 0x7

    add-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setNumberToView(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->openPathButton:Landroid/view/View;

    const/4 v8, 0x6

    iget-object v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v3, 0x0

    if-le v0, v1, :cond_36

    iget-boolean v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->maskMode:Z

    if-nez v0, :cond_36

    const/4 v8, 0x2

    const/4 v0, 0x0

    goto :goto_38

    :cond_36
    const/16 v0, 0x8

    :goto_38
    const/4 v8, 0x7

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->closePathButton:Landroid/view/View;

    iget-object v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    if-le v0, v1, :cond_53

    const/4 v8, 0x6

    iget-boolean v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-nez v0, :cond_53

    const/4 v8, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->maskMode:Z

    if-nez v0, :cond_53

    const/4 v0, 0x1

    const/4 v0, 0x0

    goto :goto_55

    :cond_53
    const/16 v0, 0x8

    :goto_55
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    const/4 v8, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fillOptions:Landroid/view/View;

    iget-boolean v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_61

    const/4 v2, 0x3

    const/4 v2, 0x0

    :cond_61
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fillOptions:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v8, 0x3

    const/high16 v2, 0x42c80000    # 100.0f

    const/high16 v4, 0x437f0000    # 255.0f

    if-nez v0, :cond_9e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    const/4 v8, 0x2

    if-eqz v0, :cond_8c

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v5

    const/4 v8, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v6

    const/4 v8, 0x3

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v7

    const/4 v8, 0x3

    invoke-virtual {v0, v5, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setParamsQuietly(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    :cond_8c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    if-eqz v0, :cond_9e

    const/4 v8, 0x2

    iget v5, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/4 v8, 0x4

    int-to-float v5, v5

    div-float/2addr v5, v4

    const/4 v8, 0x1

    mul-float v5, v5, v2

    const/4 v8, 0x6

    float-to-int v5, v5

    invoke-virtual {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    :cond_9e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->strokeOptions:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_fb

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    const/4 v8, 0x1

    if-eqz v0, :cond_bc

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v5

    const/4 v8, 0x7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v6

    const/4 v8, 0x1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    invoke-virtual {v0, v5, v6, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setParamsQuietly(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    :cond_bc
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    if-eqz p1, :cond_cb

    const/4 v8, 0x2

    iget v0, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    int-to-float v0, v0

    div-float/2addr v0, v4

    mul-float v0, v0, v2

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    :cond_cb
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_width:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    if-eqz p1, :cond_db

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v0

    const/4 v8, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    :cond_db
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->capSelector:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    if-eqz p1, :cond_fb

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_cap()Landroid/graphics/Paint$Cap;

    move-result-object p1

    const/4 v8, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->capSelector:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    sget-object v2, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    if-ne p1, v2, :cond_f1

    const/4 v8, 0x5

    const/4 v1, 0x2

    goto :goto_f8

    :cond_f1
    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    if-ne p1, v2, :cond_f6

    goto :goto_f8

    :cond_f6
    const/4 v8, 0x7

    const/4 v1, 0x0

    :goto_f8
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    :cond_fb
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->scaleSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v8, 0x5

    if-eqz p1, :cond_10b

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getCurrScale()I

    move-result v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->scaleBezierInverse(I)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    :cond_10b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->rotSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    if-eqz p1, :cond_116

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getCurrRot()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    :cond_116
    :goto_116
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public selected(I)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->maskMode:Z

    const/4 v2, 0x3

    if-nez v0, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_15

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    goto :goto_1c

    :cond_15
    if-nez p1, :cond_1a

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    goto :goto_1c

    :cond_1a
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    :goto_1c
    const/4 v2, 0x7

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setCurrMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V

    goto :goto_31

    :cond_21
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$1;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v1, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x1

    if-ne p1, v1, :cond_2b

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    goto :goto_2d

    :cond_2b
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    :goto_2d
    const/4 v2, 0x6

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setCurrMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V

    :cond_31
    :goto_31
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass10 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$10)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addStrokeOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorChanged(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 8

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v3, 0x4

    if-ne p1, v0, :cond_1f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    int-to-float v1, v1

    const/4 v3, 0x3

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    const/4 v3, 0x6

    goto :goto_29

    :cond_1f
    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->stroke_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    :goto_29
    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setStroke(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    :cond_37
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass11 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$11)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addStrokeOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$stroke_opacity_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;->val$stroke_opacity_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;->val$stroke_opacity_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    const/4 v0, 0x7

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    if-nez p3, :cond_c

    const/4 v0, 0x7

    return-void

    :cond_c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz p1, :cond_24

    const/4 v0, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    int-to-float p2, p2

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p2, p3

    const/high16 p3, 0x437f0000    # 255.0f

    mul-float p2, p2, p3

    float-to-int p2, p2

    const/4 v0, 0x1

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setStrokeOpacity(I)V

    :cond_24
    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    const/4 v0, 0x1

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    const/4 v0, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass12 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$12)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$12;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addStrokeOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public selected(I)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v2, 0x4

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    const/4 v2, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_15

    sget-object p1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    const/4 v2, 0x5

    goto :goto_1f

    :cond_15
    const/4 v2, 0x7

    const/4 v1, 0x1

    const/4 v2, 0x6

    if-ne p1, v1, :cond_1d

    sget-object p1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    goto :goto_1f

    :cond_1d
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    :goto_1f
    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    :cond_22
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->primaryOptions:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    const/4 v1, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->secondaryOptions:Landroid/view/ViewGroup;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$2;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v1, 0x3

    if-eqz p1, :cond_24

    const/4 v1, 0x7

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->commitTransform(Z)V

    :cond_24
    const/4 v1, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$3)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->primaryOptions:Landroid/view/ViewGroup;

    const/4 v0, 0x3

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    const/4 v2, 0x4

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->secondaryOptions:Landroid/view/ViewGroup;

    const/4 v2, 0x6

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$3;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v2, 0x1

    if-eqz p1, :cond_23

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->commitTransform(Z)V

    :cond_23
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$4)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->restoreScroll()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$finalScroller:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Landroid/widget/ScrollView;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$4;->val$finalScroller:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$4;->val$finalScroller:Landroid/widget/ScrollView;

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    const/4 v3, 0x5

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->oldScroll:I

    const/4 v3, 0x7

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$5)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addFillOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorChanged(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 8

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne p1, v0, :cond_1f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v3, 0x2

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    const/4 v3, 0x5

    int-to-float v1, v1

    const/high16 v2, 0x437f0000    # 255.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v3, 0x3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    const/4 v3, 0x0

    goto :goto_29

    :cond_1f
    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->fill_opacity:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    :goto_29
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v3, 0x0

    invoke-interface {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setFill(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    :cond_37
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$6)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addFillOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$fill_opacity_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$6;->val$fill_opacity_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$6;->val$fill_opacity_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    const/4 v0, 0x1

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    const/4 v0, 0x6

    if-nez p3, :cond_d

    const/4 v0, 0x0

    return-void

    :cond_d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    const/4 v0, 0x2

    int-to-float p2, p2

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr p2, p3

    const/high16 p3, 0x437f0000    # 255.0f

    const/4 v0, 0x0

    mul-float p2, p2, p3

    float-to-int p2, p2

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setFillOpacity(I)V

    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass7 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$7)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addScaleOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;->val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->scaleBezier(I)I

    move-result p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;->val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    const/4 v0, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz p2, :cond_1c

    if-eqz p3, :cond_1c

    const/4 v0, 0x6

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->scaleBezier(I)V

    :cond_1c
    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass8 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$8)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addRotOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;->val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;->val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    const/4 v0, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz p1, :cond_19

    const/4 v0, 0x1

    if-eqz p3, :cond_19

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->rotateBezier(I)V

    :cond_19
    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    const/4 v0, 0x1

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    const/4 v0, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.AnonymousClass9 (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$9)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->addStrokeOptions(Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

.field final synthetic val$stroke_width_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;->val$stroke_width_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;->val$stroke_width_label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    if-nez p3, :cond_a

    return-void

    :cond_a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    if-eqz p1, :cond_18

    const/4 v0, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;->setStrokeWidth(I)V

    :cond_18
    const/4 v0, 0x1

    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    const/4 v0, 0x7

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools.OnBezierToolsAction (com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools$OnBezierToolsAction)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnBezierToolsAction"
.end annotation


# virtual methods
.method public abstract addNew()V
.end method

.method public abstract closeSelected()V
.end method

.method public abstract commitTransform(Z)V
.end method

.method public abstract copySelected()V
.end method

.method public abstract divideNext()V
.end method

.method public abstract openSelected()V
.end method

.method public abstract removeSelectedBezier()V
.end method

.method public abstract removeSelectedPoint()V
.end method

.method public abstract rotateBezier(I)V
.end method

.method public abstract scaleBezier(I)V
.end method

.method public abstract selectNextBezier()V
.end method

.method public abstract selectPrevBezier()V
.end method

.method public abstract setCurrMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V
.end method

.method public abstract setFill(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
.end method

.method public abstract setFillOpacity(I)V
.end method

.method public abstract setStroke(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
.end method

.method public abstract setStrokeCap(Landroid/graphics/Paint$Cap;)V
.end method

.method public abstract setStrokeOpacity(I)V
.end method

.method public abstract setStrokeWidth(I)V
.end method
