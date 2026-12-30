###### Class com.imaginstudio.imagetools.pixellab.controls.ThemesTab (com.imaginstudio.imagetools.pixellab.controls.ThemesTab)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;
.super Landroid/support/v4/app/Fragment;


# instance fields
.field private callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field cancelled:Z

.field private layoutParams:Landroid/widget/LinearLayout$LayoutParams;

.field v:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->cancelled:Z

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x2

    return-object p0
.end method

.method private getDirIsEmpty(Ljava/io/File;)Z
    .registers 7

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v4, 0x4

    if-eqz p1, :cond_21

    array-length v0, p1

    if-lez v0, :cond_21

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x6

    const/4 v2, 0x0

    :goto_e
    if-ge v2, v0, :cond_21

    const/4 v4, 0x2

    aget-object v3, p1, v2

    const/4 v4, 0x4

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    const/4 v4, 0x2

    if-eqz v3, :cond_1d

    const/4 v4, 0x5

    return v1

    :cond_1d
    const/4 v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :cond_21
    const/4 p1, 0x5

    const/4 p1, 0x1

    return p1
.end method

.method private getDirLists(Ljava/io/File;)Ljava/util/List;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1e

    array-length v1, p1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1e

    const/4 v5, 0x2

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1e
    return-object v0
.end method

.method private getPresetsIsEmpty(Ljava/io/File;)Z
    .registers 9

    const/4 v6, 0x0

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    const/4 v6, 0x3

    if-eqz p1, :cond_3d

    array-length v0, p1

    if-lez v0, :cond_3d

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x6

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v0, :cond_3d

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_3a

    new-instance v4, Ljava/io/File;

    const-string v5, "leseetd"

    const-string v5, "deleted"

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v6, 0x2

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_3a

    const/4 v6, 0x5

    new-instance v4, Ljava/io/File;

    const-string v5, "data.plab"

    invoke-direct {v4, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v6, 0x7

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3a

    return v1

    :cond_3a
    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_3d
    const/4 p1, 0x1

    return p1
.end method

.method private updateAssetPresets(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 6

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;

    const/4 v2, 0x5

    invoke-direct {v1, p0, v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;Landroid/content/res/AssetManager;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x2

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x4

    float-to-int p1, p1

    return p1
.end method

.method public onAttach(Landroid/app/Activity;)V
    .registers 5

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/app/Activity;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    const/4 p3, 0x1

    const/4 p3, 0x0

    const/4 v1, 0x7

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->cancelled:Z

    const/4 v1, 0x0

    const v0, 0x7f0a0035

    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    const p2, 0x7f080079

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$1;

    const/4 v1, 0x1

    invoke-direct {p2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    const p2, 0x7f080057

    const/4 v1, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 p3, -0x2

    const/4 v1, 0x1

    invoke-direct {p2, p3, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, 0x5

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->dpToPixels(I)I

    move-result v0

    const/4 v1, 0x0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->dpToPixels(I)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->dpToPixels(I)I

    move-result v0

    iput v0, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/4 v1, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->dpToPixels(I)I

    move-result p3

    const/4 v1, 0x3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->updateAssetPresets(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->updateCustomProjectsVisibility()V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .registers 3

    const/4 v1, 0x4

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDestroyView()V

    const/4 v0, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x2

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->cancelled:Z

    return-void
.end method

.method public onDetach()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x2

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDetach()V

    return-void
.end method

.method public updateCustomProjectsVisibility()V
    .registers 5

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/pixelLab/presets"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_20
    const/4 v3, 0x2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->getPresetsIsEmpty(Ljava/io/File;)Z

    move-result v0

    const v1, 0x7f08016a

    const v2, 0x7f080079

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    const/4 v3, 0x5

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x3

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_5e

    :cond_44
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x1

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_59} :catch_5a

    goto :goto_5e

    :catch_5a
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_5e
    const/4 v3, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.ThemesTab.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.ThemesTab$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

.field final synthetic val$browseButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$1;->val$browseButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$1;->val$browseButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    const/4 v1, 0x7

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->actionDo:I

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.ThemesTab.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.ThemesTab$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->updateAssetPresets(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

.field final synthetic val$assetManager:Landroid/content/res/AssetManager;

.field final synthetic val$holder:Landroid/widget/LinearLayout;

.field final synthetic val$layoutParams:Landroid/widget/LinearLayout$LayoutParams;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;Landroid/content/res/AssetManager;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->val$assetManager:Landroid/content/res/AssetManager;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->val$holder:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->val$layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 10

    :try_start_0
    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->val$assetManager:Landroid/content/res/AssetManager;

    const/4 v8, 0x2

    const-string v1, "presets"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    const/4 v8, 0x1

    if-ge v2, v1, :cond_54

    aget-object v3, v0, v2

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    const/4 v8, 0x2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    const/4 v8, 0x2

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->v:Landroid/view/View;

    const/4 v8, 0x7

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;-><init>(Landroid/content/Context;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_22} :catch_54

    :try_start_22
    const/4 v8, 0x4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->val$assetManager:Landroid/content/res/AssetManager;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x5

    const-string v7, "presets/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x4

    const-string v7, "/thumb"

    const/4 v8, 0x7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v5

    invoke-static {v5}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v5
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_22 .. :try_end_46} :catch_51
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_46} :catch_54

    :try_start_46
    const/4 v8, 0x5

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;

    const/4 v8, 0x3

    invoke-direct {v6, p0, v4, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Landroid/graphics/Bitmap;Ljava/lang/String;)V

    const/4 v8, 0x2

    invoke-static {v6}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_51} :catch_54

    :catch_51
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :catch_54
    :cond_54
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.ThemesTab.AnonymousClass2.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.ThemesTab$2$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;

.field final synthetic val$aPreset:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

.field final synthetic val$preset:Ljava/lang/String;

.field final synthetic val$thumb:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->val$aPreset:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->val$thumb:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->val$preset:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->val$aPreset:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->val$thumb:Landroid/graphics/Bitmap;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;)V

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setContent(Landroid/graphics/Bitmap;Landroid/view/View$OnClickListener;)V

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->val$holder:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->val$aPreset:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->val$layoutParams:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v3, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.ThemesTab.AnonymousClass2.AnonymousClass1.ViewOnClickListenerC00071 (com.imaginstudio.imagetools.pixellab.controls.ThemesTab$2$1$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->doInUIThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object p1

    const/4 v2, 0x7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "presets/"

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab$2$1;->val$preset:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromAsset(Ljava/lang/String;)V

    const/4 v2, 0x5

    return-void
.end method
