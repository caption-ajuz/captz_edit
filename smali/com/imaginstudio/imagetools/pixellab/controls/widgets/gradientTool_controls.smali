###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;
.super Landroid/widget/LinearLayout;


# instance fields
.field currentColorControl:Landroid/widget/ImageButton;

.field sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 9

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0a0038

    invoke-static {p1, p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0801b5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0801b6

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const v0, 0x7f080044

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f080188

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0800e0

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x28

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->dpToPixels(I)I

    move-result v5

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->dpToPixels(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x11

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v4, 0x3

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->dpToPixels(I)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->dpToPixels(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const v3, 0x7f0801b2

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageButton;

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->currentColorControl:Landroid/widget/ImageButton;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->currentColorControl:Landroid/widget/ImageButton;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$2;

    invoke-direct {v3, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$3;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$4;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$5;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$6;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;I)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->changeCurrentColor(I)V

    return-void
.end method

.method private changeCurrentColor(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    if-eqz v0, :cond_16

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v1, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setColor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v1, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientColorsChanged()V

    :cond_16
    return-void
.end method

.method private changeCurrentPosition(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v1, 0x6

    if-eqz v0, :cond_15

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->setCurrentColorPosition(I)V

    const/4 v1, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v1, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    :cond_15
    return-void
.end method


# virtual methods
.method public connectSlider(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->connectControls(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V

    return-void
.end method

.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x2

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public selectionChanged()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    if-eqz v0, :cond_6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    :cond_6
    const/4 v1, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    const/4 v3, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v3, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v1

    const/4 v3, 0x5

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;)V

    invoke-direct {p1, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->show()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.AnonymousClass1.C00121 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls$1$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorSelected(I)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;I)V

    const/4 v1, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->addNewColor()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls$3)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    const/4 v0, 0x3

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->removeCurrentColor()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls$4)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->selectLeft()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls$5)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->selectRight()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.controls.widgets.gradientTool_controls$6)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->sliderPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->flipPositions()V

    return-void
.end method
