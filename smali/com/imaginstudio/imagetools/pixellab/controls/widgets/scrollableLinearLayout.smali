###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.scrollableLinearLayout (com.imaginstudio.imagetools.pixellab.controls.widgets.scrollableLinearLayout)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;
.super Landroid/widget/HorizontalScrollView;


# instance fields
.field addHere:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->init()V

    return-void
.end method


# virtual methods
.method public add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method init()V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x7

    const v1, 0x7f0a003c

    invoke-static {v0, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f080046

    const/4 v2, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x6

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v2, 0x3

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->addHere:Landroid/widget/LinearLayout;

    const/4 v2, 0x4

    return-void
.end method
