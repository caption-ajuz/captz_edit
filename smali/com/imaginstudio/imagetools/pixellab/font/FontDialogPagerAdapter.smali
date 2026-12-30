###### Class com.imaginstudio.imagetools.pixellab.font.FontDialogPagerAdapter (com.imaginstudio.imagetools.pixellab.font.FontDialogPagerAdapter)
.class public Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;
.super Landroid/support/v4/app/FragmentPagerAdapter;


# instance fields
.field private context:Landroid/content/Context;

.field private final refToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;


# direct methods
.method constructor <init>(Landroid/support/v4/app/FragmentManager;Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/support/v4/app/FragmentPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->refToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x3

    return v0
.end method

.method public getItem(I)Landroid/support/v4/app/Fragment;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->refToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->newInstance(ILcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    move-result-object p1

    const/4 v1, 0x3

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .registers 4

    const/4 v1, 0x4

    if-eqz p1, :cond_22

    const/4 v0, 0x1

    if-eq p1, v0, :cond_18

    const/4 v0, 0x2

    if-eq p1, v0, :cond_c

    const-string p1, "null"

    return-object p1

    :cond_c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    const/4 v1, 0x5

    const v0, 0x7f0c0162

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x4

    return-object p1

    :cond_18
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    const v0, 0x7f0c01af

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_22
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    const v0, 0x7f0c01ad

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x7

    return-object p1
.end method
