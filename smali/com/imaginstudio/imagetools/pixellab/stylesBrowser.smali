###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser (com.imaginstudio.imagetools.pixellab.stylesBrowser)
.class public Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;
    }
.end annotation


# instance fields
.field customHolder:Landroid/view/View;

.field customSpace:Landroid/support/v7/widget/GridLayout;

.field defaultHolder:Landroid/view/View;

.field defaultSpace:Landroid/support/v7/widget/GridLayout;

.field loadCustom:Landroid/widget/Button;

.field loadDefault:Landroid/widget/Button;

.field loadedCustom:Z

.field loadedDefault:Z

.field param:Landroid/widget/FrameLayout$LayoutParams;

.field styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

.field v:Landroid/view/View;

.field warningText:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedCustom:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedDefault:Z

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustomStyles()V

    const/4 v0, 0x2

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefaultStyles()V

    const/4 v0, 0x1

    return-void
.end method

.method private getDirLists(Ljava/io/File;Z)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_25

    invoke-static {p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    const/4 v4, 0x4

    array-length v0, p1

    const/4 v1, 0x5

    const/4 v1, 0x0

    :goto_12
    const/4 v4, 0x1

    if-ge v1, v0, :cond_25

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    const/4 v4, 0x3

    if-eqz v3, :cond_21

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x7

    goto :goto_12

    :cond_25
    const/4 v4, 0x1

    return-object p2
.end method

.method private loadCustomStyles()V
    .registers 15

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    const/4 v1, 0x0

    const/4 v13, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSelected(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    const/4 v13, 0x6

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setSelected(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    const/16 v3, 0x8

    const/4 v13, 0x1

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedCustom:Z

    if-nez v0, :cond_d3

    new-instance v0, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v13, 0x3

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x4

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v5

    const/4 v13, 0x2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v13, 0x6

    const-string v5, "/pixelLab/textstyles"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getDirLists(Ljava/io/File;Z)Ljava/util/List;

    move-result-object v0

    const/4 v13, 0x1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    :goto_50
    if-ltz v4, :cond_d3

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    const/4 v13, 0x3

    if-eqz v6, :cond_cf

    const/4 v13, 0x5

    new-instance v6, Ljava/io/File;

    const-string v7, "deleted"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v13, 0x4

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_cf

    const/4 v13, 0x1

    new-instance v6, Ljava/io/File;

    const/4 v13, 0x6

    const-string v7, ".asalpbad"

    const-string v7, "data.plab"

    const/4 v13, 0x3

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    const/4 v13, 0x4

    if-eqz v6, :cond_cf

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    const/4 v13, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v8

    const/16 v7, 0x64

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v9

    const/4 v13, 0x3

    const/16 v7, 0x28

    const/4 v13, 0x7

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v10

    const/4 v7, 0x2

    const/4 v7, 0x6

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v11

    const/4 v12, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;-><init>(Landroid/content/Context;IIIZ)V

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->ForStyle()V

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroid/support/v7/widget/GridLayout;

    const/4 v13, 0x7

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->param:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v7, v6, v8}, Landroid/support/v7/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v13, 0x5

    new-instance v7, Ljava/io/File;

    const/4 v13, 0x1

    const-string v8, "thumb"

    invoke-direct {v7, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v13, 0x3

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;

    invoke-direct {v8, p0, v5}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/io/File;)V

    invoke-virtual {v6, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setContent(Landroid/graphics/Bitmap;Landroid/view/View$OnClickListener;)V

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    invoke-direct {v7, p0, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/io/File;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V

    const/4 v13, 0x6

    invoke-virtual {v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setDeleteAction(Ljava/lang/Runnable;)V

    :cond_cf
    add-int/lit8 v4, v4, -0x1

    goto/16 :goto_50

    :cond_d3
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedCustom:Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroid/support/v7/widget/GridLayout;

    const/4 v13, 0x5

    invoke-virtual {v0}, Landroid/support/v7/widget/GridLayout;->getChildCount()I

    move-result v0

    const/4 v13, 0x7

    if-ge v0, v2, :cond_ef

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v13, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_ef
    return-void
.end method

.method private loadDefaultStyles()V
    .registers 16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    const/4 v1, 0x7

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSelected(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    const/4 v2, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setSelected(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedDefault:Z

    if-nez v0, :cond_9f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-array v4, v2, [Ljava/lang/String;

    :try_start_2f
    const-string v5, "textstyles"

    invoke-virtual {v0, v5}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4
    :try_end_35
    .catch Ljava/io/IOException; {:try_start_2f .. :try_end_35} :catch_36

    goto :goto_3a

    :catch_36
    move-exception v5

    invoke-virtual {v5}, Ljava/io/IOException;->printStackTrace()V

    :goto_3a
    array-length v5, v4

    if-lez v5, :cond_9f

    invoke-static {v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    array-length v5, v4

    const/4 v6, 0x6

    const/4 v6, 0x0

    :goto_43
    if-ge v6, v5, :cond_9f

    aget-object v7, v4, v6

    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v9

    const/16 v8, 0x64

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v10

    const/16 v8, 0x28

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v11

    const/4 v8, 0x4

    const/4 v8, 0x6

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v12

    const/4 v13, 0x5

    const/4 v13, 0x0

    move-object v8, v14

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;-><init>(Landroid/content/Context;IIIZ)V

    invoke-virtual {v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->ForStyle()V

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultSpace:Landroid/support/v7/widget/GridLayout;

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->param:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v8, v14, v9}, Landroid/support/v7/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "textstyles/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "/thumb"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x3

    const/4 v9, 0x0

    :try_start_87
    invoke-virtual {v0, v8}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v8

    invoke-static {v8}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v9
    :try_end_8f
    .catch Ljava/io/IOException; {:try_start_87 .. :try_end_8f} :catch_90

    goto :goto_94

    :catch_90
    move-exception v8

    invoke-virtual {v8}, Ljava/io/IOException;->printStackTrace()V

    :goto_94
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;

    invoke-direct {v8, p0, v7}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/lang/String;)V

    invoke-virtual {v14, v9, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setContent(Landroid/graphics/Bitmap;Landroid/view/View$OnClickListener;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_43

    :cond_9f
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedDefault:Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultSpace:Landroid/support/v7/widget/GridLayout;

    invoke-virtual {v0}, Landroid/support/v7/widget/GridLayout;->getChildCount()I

    move-result v0

    if-ge v0, v1, :cond_b8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_b8
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v2, 0x4

    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v2, 0x5

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v2, 0x6

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0a0073

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const/4 v2, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const/4 v2, 0x6

    const v0, 0x7f080115

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/GridLayout;

    const/4 v2, 0x3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultSpace:Landroid/support/v7/widget/GridLayout;

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f080114

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/support/v7/widget/GridLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroid/support/v7/widget/GridLayout;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0800be

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0800b8

    const/4 v2, 0x2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f08020a

    const/4 v2, 0x2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const/4 v2, 0x0

    const v0, 0x7f0801e2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    const/4 v2, 0x0

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->param:Landroid/widget/FrameLayout$LayoutParams;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->param:Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, 0x5

    const/4 v2, 0x4

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const/4 v2, 0x6

    const v0, 0x7f0801e0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const/4 v2, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const/4 v2, 0x0

    const v0, 0x7f0801e1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x2

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;

    const/4 v2, 0x3

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefaultStyles()V

    const/4 v2, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.stylesBrowser$1)
.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.stylesBrowser$2)
.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->access$000(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.stylesBrowser$3)
.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    const/4 v0, 0x7

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->access$100(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.stylesBrowser$4)
.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefaultStyles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

.field final synthetic val$style:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;->val$style:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    const/4 v2, 0x1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "essls/xeytt"

    const-string v1, "textstyles/"

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;->val$style:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;->loadStyle(Ljava/lang/String;Z)V

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->dismiss()V

    const/4 v2, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.stylesBrowser$5)
.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustomStyles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

.field final synthetic val$style:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/io/File;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;->val$style:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;->val$style:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;->loadStyle(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.stylesBrowser$6)
.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustomStyles()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

.field final synthetic val$aStyle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

.field final synthetic val$style:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/io/File;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->val$style:Ljava/io/File;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->val$aStyle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v4, 0x1

    const v1, 0x7f0c0155

    const/4 v4, 0x2

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x5

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x2

    const v3, 0x7f0c007c

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v0, 0x1040009

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x1040013

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x0

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.AnonymousClass6.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.stylesBrowser$6$1)
.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->val$style:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x7

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;->removeStyle(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    const/4 v0, 0x3

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroid/support/v7/widget/GridLayout;

    const/4 v0, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    const/4 v0, 0x1

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->val$aStyle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-virtual {p1, p2}, Landroid/support/v7/widget/GridLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroid/support/v7/widget/GridLayout;

    const/4 v0, 0x1

    invoke-virtual {p1}, Landroid/support/v7/widget/GridLayout;->getChildCount()I

    move-result p1

    if-nez p1, :cond_56

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    const/16 p2, 0x8

    const/4 v0, 0x5

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    const/4 v0, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    const/4 p2, 0x0

    const/4 v0, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_56
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.stylesBrowser.stylePickEvent (com.imaginstudio.imagetools.pixellab.stylesBrowser$stylePickEvent)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "stylePickEvent"
.end annotation


# virtual methods
.method public abstract loadStyle(Ljava/lang/String;Z)V
.end method

.method public abstract removeStyle(Ljava/lang/String;)V
.end method
