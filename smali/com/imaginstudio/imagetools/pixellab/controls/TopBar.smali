###### Class com.imaginstudio.imagetools.pixellab.controls.TopBar (com.imaginstudio.imagetools.pixellab.controls.TopBar)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;
.super Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->init()V

    return-void
.end method


# virtual methods
.method init()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x5

    const v1, 0x7f0a0075

    invoke-static {v0, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    return-void
.end method
