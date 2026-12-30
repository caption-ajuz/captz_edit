###### Class com.imaginstudio.imagetools.pixellab.GradientMaker (com.imaginstudio.imagetools.pixellab.GradientMaker)
.class public Lcom/imaginstudio/imagetools/pixellab/GradientMaker;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;,
        Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;
    }
.end annotation


# instance fields
.field dialogLayout:Landroid/view/View;

.field gradientControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

.field gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

.field gradientSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

.field private onClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private onGradientSelectedListener:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->onGradientSelectedListener:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;

    const p3, 0x7f0a001d

    const/4 v1, 0x0

    invoke-virtual {v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    const p3, 0x104000a

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/high16 p3, 0x1040000

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, -0x2

    invoke-virtual {p0, v0, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->setView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0800ec

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0800ea

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_type()I

    move-result p3

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v0

    invoke-virtual {p1, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->setDirection(I[I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_colors()[I

    move-result-object p3

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_positions()[F

    move-result-object p2

    invoke-virtual {p1, p3, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->initializeColors([I[F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    const p2, 0x7f0800e9

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->connectSlider(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->connectPreview(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    const p2, 0x7f0800ee

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->fillWithGradientTypes(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->onGradientSelectedListener:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;

    return-object p0
.end method

.method private addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 13

    const/4 v7, 0x6

    invoke-static {p4, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$defaultDirections;->modifyGradientWith(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;I)V

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v7, 0x7

    const/4 v3, 0x0

    const/4 v5, 0x1

    move-object v0, v6

    move-object v4, p4

    const/4 v7, 0x6

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    const/4 v7, 0x2

    new-instance p4, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;

    const/4 v7, 0x5

    invoke-direct {p4, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;I)V

    invoke-virtual {v6, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, v6, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v7, 0x1

    return-void
.end method

.method private fillWithGradientTypes(Landroid/widget/LinearLayout;)V
    .registers 8

    const/4 v5, 0x2

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x1e

    const/4 v5, 0x1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dpToPixels(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dpToPixels(I)I

    move-result v1

    const/4 v5, 0x3

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x7

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dpToPixels(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v2, 0x11

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v3, "#b3e5fc"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const-string v4, "#01579b"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(II)V

    const/4 v3, 0x1

    invoke-direct {p0, v3, p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v3, 0x2

    invoke-direct {p0, v3, p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v5, 0x6

    const/4 v1, 0x4

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v1, 0x7

    const/4 v1, 0x5

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v1, 0x6

    invoke-direct {p0, v1, p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    return-void
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->dialogLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x5

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v1, 0x5

    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.GradientMaker.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.GradientMaker$1)
.class Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->addAGradientTypeButton(ILandroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

.field final synthetic val$preset:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;->val$preset:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    const/4 v1, 0x3

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;->val$preset:I

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->modifyDirectionsWithDefault(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.GradientMaker.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.GradientMaker$2)
.class Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GradientMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, -0x2

    const/4 v1, 0x5

    if-eq p2, v0, :cond_27

    const/4 p1, -0x1

    if-eq p2, p1, :cond_a

    goto :goto_2a

    :cond_a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->access$000(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;

    move-result-object p1

    if-eqz p1, :cond_2a

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->access$000(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;

    move-result-object p1

    const/4 v1, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    const/4 v1, 0x1

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getCurrentGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p2

    const/4 v1, 0x6

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;->onGradientSelected(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    goto :goto_2a

    :cond_27
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_2a
    :goto_2a
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.GradientMaker.GradientFill (com.imaginstudio.imagetools.pixellab.GradientMaker$GradientFill)
.class public Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GradientMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GradientFill"
.end annotation


# static fields
.field public static final GRADIENT_TYPE_LIN_HOR:I = 0x0

.field public static final GRADIENT_TYPE_LIN_VER:I = 0x1

.field public static final GRADIENT_TYPE_RADIAL:I = 0x2

.field public static final GRADIENT_V2_TYPE_LIN:I = 0x3

.field public static final GRADIENT_V2_TYPE_RAD:I = 0x4


# instance fields
.field private endColor:I

.field private gradV2_colors:[I

.field private gradV2_direction:[I

.field private gradV2_positions:[F

.field private gradV2_type:I

.field private startColor:I

.field private type:I


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_2c

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_38

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    new-array v0, v0, [F

    fill-array-data v0, :array_40

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const v0, -0x333334

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    const v0, -0xbbbbbc

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    return-void

    nop

    :array_2c
    .array-data 4
        0x32
        0x0
        0x32
        0x64
    .end array-data

    :array_38
    .array-data 4
        -0x333334
        -0xbbbbbc
    .end array-data

    :array_40
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(II)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_3c

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_48

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    new-array v1, v0, [F

    fill-array-data v1, :array_50

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v1, 0x1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const v2, -0x333334

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    const v2, -0xbbbbbc

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    new-array v2, v0, [F

    fill-array-data v2, :array_58

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    new-array v0, v0, [I

    const/4 v2, 0x0

    aput p1, v0, v2

    aput p2, v0, v1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    return-void

    nop

    :array_3c
    .array-data 4
        0x32
        0x0
        0x32
        0x64
    .end array-data

    :array_48
    .array-data 4
        -0x333334
        -0xbbbbbc
    .end array-data

    :array_50
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_58
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(III)V
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_34

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_40

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    new-array v0, v0, [F

    fill-array-data v0, :array_48

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const v0, -0x333334

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    const v0, -0xbbbbbc

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToV2(III)V

    return-void

    :array_34
    .array-data 4
        0x32
        0x0
        0x32
        0x64
    .end array-data

    :array_40
    .array-data 4
        -0x333334
        -0xbbbbbc
    .end array-data

    :array_48
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(I[I[I[F)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_34

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_40

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    new-array v0, v0, [F

    fill-array-data v0, :array_48

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const v0, -0x333334

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    const v0, -0xbbbbbc

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    return-void

    nop

    :array_34
    .array-data 4
        0x32
        0x0
        0x32
        0x64
    .end array-data

    :array_40
    .array-data 4
        -0x333334
        -0xbbbbbc
    .end array-data

    :array_48
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 12

    const-string v0, "/"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x3

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v2, 0x4

    new-array v3, v2, [I

    fill-array-data v3, :array_9c

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v3, 0x2

    new-array v4, v3, [I

    fill-array-data v4, :array_a8

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    new-array v4, v3, [F

    fill-array-data v4, :array_b0

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v4, 0x1

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const v5, -0x333334

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    const v5, -0xbbbbbc

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    if-nez p1, :cond_2f

    return-void

    :cond_2f
    const-string v5, ";"

    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    aget-object v8, v6, v7

    :try_start_38
    const-string v9, "v2"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6b

    aget-object p1, v6, v4

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    aget-object v3, v6, v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->stringToInt([Ljava/lang/String;)[I

    move-result-object v3

    aget-object v1, v6, v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->stringToInt([Ljava/lang/String;)[I

    move-result-object v1

    aget-object v2, v6, v2

    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->stringToFloat([Ljava/lang/String;)[F

    move-result-object v0

    invoke-virtual {p0, p1, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Direction(I[I)V

    invoke-virtual {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Colors([I[F)V

    goto :goto_9b

    :cond_6b
    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    invoke-virtual {p1, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I
    :try_end_9b
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_38 .. :try_end_9b} :catch_9b

    :catch_9b
    :goto_9b
    return-void

    :array_9c
    .array-data 4
        0x32
        0x0
        0x32
        0x64
    .end array-data

    :array_a8
    .array-data 4
        -0x333334
        -0xbbbbbc
    .end array-data

    :array_b0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private appendArray([FLjava/lang/StringBuilder;)V
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    :goto_3
    array-length v1, p1

    if-ge v0, v1, :cond_1a

    aget v1, p1, v0

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_16

    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_16
    add-int/lit8 v0, v0, 0x1

    const/4 v2, 0x1

    goto :goto_3

    :cond_1a
    return-void
.end method

.method private appendArray([ILjava/lang/StringBuilder;)V
    .registers 6

    const/4 v2, 0x1

    const/4 v0, 0x0

    :goto_2
    array-length v1, p1

    if-ge v0, v1, :cond_1a

    aget v1, p1, v0

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    array-length v1, p1

    const/4 v2, 0x7

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x7

    if-ge v0, v1, :cond_16

    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_16
    const/4 v2, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_1a
    return-void
.end method

.method private convertToV2(III)V
    .registers 9

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_52

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v4, 0x5

    new-array v1, v0, [I

    const/4 v2, 0x0

    const/4 v4, 0x4

    aput p2, v1, v2

    const/4 p2, 0x1

    aput p3, v1, p2

    const/4 v4, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    const/4 v4, 0x4

    const/4 p3, 0x3

    if-ne p1, v0, :cond_1c

    const/4 v1, 0x4

    const/4 v4, 0x5

    goto :goto_1d

    :cond_1c
    const/4 v1, 0x3

    :goto_1d
    const/4 v4, 0x6

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/16 v1, 0x64

    const/16 v3, 0x32

    if-eqz p1, :cond_45

    if-eq p1, p2, :cond_38

    if-eq p1, v0, :cond_2b

    goto :goto_51

    :cond_2b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    aput v3, p1, v2

    const/4 v4, 0x7

    aput v3, p1, p2

    const/4 v4, 0x2

    aput v1, p1, v0

    aput v1, p1, p3

    goto :goto_51

    :cond_38
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    aput v3, p1, v2

    aput v2, p1, p2

    const/4 v4, 0x6

    aput v3, p1, v0

    const/4 v4, 0x6

    aput v1, p1, p3

    goto :goto_51

    :cond_45
    const/4 v4, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v4, 0x3

    aput v2, p1, v2

    aput v3, p1, p2

    aput v1, p1, v0

    aput v3, p1, p3

    :goto_51
    return-void

    :array_52
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public convertToStringV2()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x2

    const-string v1, "v2;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_type()I

    move-result v1

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v2

    const/4 v3, 0x6

    invoke-direct {p0, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->appendArray([ILjava/lang/StringBuilder;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_colors()[I

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->appendArray([ILjava/lang/StringBuilder;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_positions()[F

    move-result-object v1

    const/4 v3, 0x0

    invoke-direct {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->appendArray([FLjava/lang/StringBuilder;)V

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v5, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v5, 0x2

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(I[I[I[F)V

    return-object v0
.end method

.method public getColorAtTopLeft()I
    .registers 11

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x5

    const/4 v1, 0x2

    const/4 v9, 0x5

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    new-instance v3, Landroid/graphics/Rect;

    const/4 v8, 0x2

    const/4 v8, 0x0

    invoke-direct {v3, v8, v8, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v4, 0x0

    const/high16 v5, 0x40000000    # 2.0f

    const/high16 v6, 0x40000000    # 2.0f

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :try_start_2c
    const/4 v9, 0x1

    invoke-virtual {v0, v8, v8}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v1
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_31} :catch_32

    goto :goto_39

    :catch_32
    move-exception v1

    const/4 v9, 0x5

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    const/high16 v1, -0x1000000

    :goto_39
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    return v1
.end method

.method public getEndColor()I
    .registers 3

    const/4 v1, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    return v0
.end method

.method public getGradV2_colors()[I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    return-object v0
.end method

.method public getGradV2_direction()[I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    return-object v0
.end method

.method public getGradV2_positions()[F
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    return-object v0
.end method

.method public getGradV2_type()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v1, 0x6

    return v0
.end method

.method public getShader(FFFF)Landroid/graphics/Shader;
    .registers 16

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_35

    sub-float p3, p1, p3

    float-to-double v0, p3

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    sub-float p3, p2, p4

    float-to-double p3, p3

    invoke-static {p3, p4, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p3

    add-double/2addr v0, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p3

    double-to-float p3, p3

    const p4, 0x3dcccccd    # 0.1f

    const/4 v10, 0x5

    invoke-static {p3, p4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/4 v10, 0x5

    new-instance p3, Landroid/graphics/RadialGradient;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, p3

    move v1, p1

    move v1, p1

    move v2, p2

    const/4 v10, 0x7

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object p3

    :cond_35
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4f

    new-instance v0, Landroid/graphics/LinearGradient;

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v10, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v2, v0

    move-object v2, v0

    move v3, p1

    move v4, p2

    const/4 v10, 0x4

    move v5, p3

    move v5, p3

    move v6, p4

    const/4 v10, 0x2

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    const/4 v10, 0x6

    return-object v0

    :cond_4f
    const/4 p1, 0x0

    const/4 v10, 0x3

    return-object p1
.end method

.method public getShader(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/Shader;
    .registers 6

    const/4 v2, 0x3

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(FFFF)Landroid/graphics/Shader;

    move-result-object p1

    return-object p1
.end method

.method public getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v6, 0x4

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float v0, v0, v2

    const/4 v6, 0x2

    iget v2, p1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    const/4 v6, 0x4

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    const/4 v6, 0x1

    mul-float v2, v2, v3

    const/4 v6, 0x2

    iget v3, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    const/4 v6, 0x4

    add-float/2addr v2, v3

    const/4 v6, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v6, 0x5

    const/4 v4, 0x2

    const/4 v6, 0x6

    aget v3, v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float v3, v3, v4

    const/4 v6, 0x7

    iget v4, p1, Landroid/graphics/Rect;->left:I

    const/4 v6, 0x1

    int-to-float v4, v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v5, 0x3

    aget v4, v4, v5

    const/4 v6, 0x7

    int-to-float v4, v4

    const/4 v6, 0x2

    div-float/2addr v4, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    const/4 v6, 0x7

    int-to-float v1, v1

    mul-float v4, v4, v1

    const/4 v6, 0x4

    iget p1, p1, Landroid/graphics/Rect;->top:I

    const/4 v6, 0x1

    int-to-float p1, p1

    add-float/2addr v4, p1

    const/4 v6, 0x6

    invoke-virtual {p0, v0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(FFFF)Landroid/graphics/Shader;

    move-result-object p1

    return-object p1
.end method

.method public getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;
    .registers 9

    const/4 v6, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    int-to-float v0, v0

    const/4 v6, 0x6

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float v0, v0, v2

    iget v2, p1, Landroid/graphics/RectF;->left:F

    const/4 v6, 0x6

    add-float/2addr v0, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    const/4 v6, 0x2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v3

    const/4 v6, 0x7

    mul-float v2, v2, v3

    iget v3, p1, Landroid/graphics/RectF;->top:F

    const/4 v6, 0x3

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    int-to-float v3, v3

    const/4 v6, 0x4

    div-float/2addr v3, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float v3, v3, v4

    iget v4, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v4

    const/4 v6, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v6, 0x0

    const/4 v5, 0x3

    aget v4, v4, v5

    int-to-float v4, v4

    div-float/2addr v4, v1

    const/4 v6, 0x2

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float v4, v4, v1

    iget p1, p1, Landroid/graphics/RectF;->top:F

    const/4 v6, 0x3

    add-float/2addr v4, p1

    invoke-virtual {p0, v0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(FFFF)Landroid/graphics/Shader;

    move-result-object p1

    return-object p1
.end method

.method public getStartColor()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    return v0
.end method

.method public getType()I
    .registers 3

    const/4 v1, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const/4 v1, 0x1

    return v0
.end method

.method public hasAlpha()Z
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v6, 0x3

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v1, :cond_18

    aget v4, v0, v3

    invoke-static {v4}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    const/16 v5, 0xff

    const/4 v6, 0x6

    if-eq v4, v5, :cond_15

    const/4 v0, 0x1

    return v0

    :cond_15
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_18
    return v2
.end method

.method public setEndColor(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    const/4 v0, 0x3

    return-void
.end method

.method public setStartColor(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    return-void
.end method

.method public setType(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    return-void
.end method

.method public setV2Colors([I[F)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    return-void
.end method

.method public setV2Direction(I[I)V
    .registers 4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x3

    check-cast p1, [I

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    return-void
.end method

.method stringToFloat([Ljava/lang/String;)[F
    .registers 6

    array-length v0, p1

    new-array v0, v0, [F

    const/4 v1, 0x0

    :goto_4
    const/4 v3, 0x5

    array-length v2, p1

    if-ge v1, v2, :cond_13

    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_13
    return-object v0
.end method

.method stringToInt([Ljava/lang/String;)[I
    .registers 6

    const/4 v3, 0x7

    array-length v0, p1

    new-array v0, v0, [I

    const/4 v1, 0x0

    :goto_5
    array-length v2, p1

    if-ge v1, v2, :cond_16

    const/4 v3, 0x5

    aget-object v2, p1, v1

    const/4 v3, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_16
    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.GradientMaker.OnGradientSelectedListener (com.imaginstudio.imagetools.pixellab.GradientMaker$OnGradientSelectedListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GradientMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnGradientSelectedListener"
.end annotation


# virtual methods
.method public abstract onGradientSelected(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
.end method
