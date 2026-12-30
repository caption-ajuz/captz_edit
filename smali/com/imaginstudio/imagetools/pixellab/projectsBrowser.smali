###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser (com.imaginstudio.imagetools.pixellab.projectsBrowser)
.class public Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;
    }
.end annotation


# static fields
.field static final SORT_DATE_ASC:I = 0x1

.field static final SORT_DATE_DESC:I = 0x0

.field static final SORT_NAME_ASC:I = 0x3

.field static final SORT_NAME_DESC:I = 0x2


# instance fields
.field adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

.field currentSort:I

.field holder:Landroid/widget/ListView;

.field private final pickPLP:Z

.field projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

.field v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLandroid/support/v4/app/FragmentManager;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->pickPLP:Z

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->showPLPPicker()V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;Z)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->openPLP(Ljava/io/File;Z)V

    return-void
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

    if-eqz p1, :cond_1f

    array-length v1, p1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1f

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    const/4 v5, 0x6

    if-eqz v4, :cond_1c

    const/4 v5, 0x4

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1f
    return-object v0
.end method

.method private openPLP(Ljava/io/File;Z)V
    .registers 7

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "sasrLepslbexpt/ei"

    const-string v2, "/pixelLab/presets"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->returnAvailableFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->unzipFile(Ljava/io/File;Ljava/io/File;)Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->loadProject(Ljava/lang/String;)V

    if-nez p2, :cond_46

    const/4 v3, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->removeProject(Ljava/lang/String;)V

    :cond_46
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->dismiss()V

    return-void
.end method

.method private showPLPPicker()V
    .registers 13

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILE_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v11, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v11, 0x1

    const v3, 0x7f0c0125

    invoke-virtual {v0, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v11, 0x5

    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    const/4 v11, 0x5

    invoke-static {v0}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const/4 v11, 0x7

    const/4 v0, 0x1

    new-array v6, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v4, "plp"

    aput-object v4, v6, v0

    const/4 v11, 0x1

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    invoke-direct {v9, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    const/4 v11, 0x5

    const/4 v4, 0x0

    const/4 v11, 0x6

    const v7, 0x7f070143

    const v8, 0x7f07011c

    move-object v0, v10

    move-object v0, v10

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;IILcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;)V

    const/4 v11, 0x1

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->show()V

    const/4 v11, 0x5

    return-void
.end method

.method private updateUserPresets(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;)V
    .registers 7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->clear()V

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v4, 0x4

    const-string v2, "/pixelLab/presets"

    const/4 v4, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getDirLists(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2e
    :goto_2e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    const/4 v4, 0x1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2e

    new-instance v2, Ljava/io/File;

    const/4 v4, 0x2

    const-string v3, "edtmled"

    const-string v3, "deleted"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2e

    new-instance v2, Ljava/io/File;

    const-string v3, "t.abopdaa"

    const-string v3, "data.plab"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v4, 0x6

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2e

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;)V

    const/4 v4, 0x2

    invoke-virtual {p1, v2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->add(Ljava/lang/Object;)V

    goto :goto_2e

    :cond_6b
    const/4 v4, 0x4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;

    const/4 v1, 0x7

    const/4 v1, 0x0

    const/4 v4, 0x7

    invoke-direct {v0, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;)V

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->sort(Ljava/util/Comparator;)V

    const/4 v4, 0x3

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v3, 0x4

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    const/4 v3, 0x6

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v3, 0x6

    const/16 v0, 0x400

    const/4 v3, 0x7

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v3, 0x3

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const/4 v3, 0x5

    const/4 v0, 0x0

    const v2, 0x7f0a0059

    invoke-virtual {p1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const/4 v3, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const/4 v3, 0x6

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->setContentView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const v2, 0x7f080008

    const/4 v3, 0x2

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->holder:Landroid/widget/ListView;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->holder:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->holder:Landroid/widget/ListView;

    const/4 v3, 0x1

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const/4 v3, 0x0

    const v0, 0x7f08014f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const/4 v3, 0x4

    const v0, 0x7f080151

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v3, 0x7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;

    const/4 v3, 0x7

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x6

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-direct {p1, p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->updateUserPresets(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->holder:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const v0, 0x7f080150

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v3, 0x0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$4;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->pickPLP:Z

    if-eqz p1, :cond_be

    :try_start_b6
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->showPLPPicker()V
    :try_end_b9
    .catch Ljava/lang/Exception; {:try_start_b6 .. :try_end_b9} :catch_ba

    goto :goto_be

    :catch_ba
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_be
    :goto_be
    const/4 v3, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.projectsBrowser$1)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.projectsBrowser$2)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v3, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x0

    const v2, 0x7f0c00b5

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v3, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0c00b4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x6

    const v2, 0x7f0c0116

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v3, 0x1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0c0115

    const/4 v3, 0x6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    const/4 v2, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;)V

    const/4 v3, 0x6

    const v1, 0x104000a

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x2

    const/high16 v0, 0x1040000

    invoke-virtual {p1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x2

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass2.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.projectsBrowser$2$1)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;

    const/4 v2, 0x6

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    check-cast p1, Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->getListView()Landroid/widget/ListView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ListView;->getCheckedItemPosition()I

    move-result p1

    iput p1, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v1, 0x1

    const/4 v1, 0x0

    invoke-direct {p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;)V

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->sort(Ljava/util/Comparator;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->notifyDataSetChanged()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.projectsBrowser$3)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public projectClicked(Ljava/lang/String;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    const/4 v1, 0x2

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->loadProject(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v1, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->dismiss()V

    const/4 v1, 0x3

    return-void
.end method

.method public projectDelete(Ljava/lang/String;Z)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    const/4 v1, 0x0

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->removeProject(Ljava/lang/String;)V

    if-eqz p2, :cond_f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->dismiss()V

    :cond_f
    return-void
.end method

.method public projectShare(Ljava/io/File;)V
    .registers 7

    const/4 v4, 0x2

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    const-string v2, "pixelLab"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v4, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x2

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".ppl"

    const-string v2, ".plp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->returnAvailableFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    const/4 v4, 0x6

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x0

    invoke-static {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->zipFolder(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b2

    const/4 v4, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v4, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x4

    const v3, 0x7f0c017b

    const/4 v4, 0x4

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :try_start_84
    new-instance p1, Landroid/content/Intent;

    const-string v1, "cNsdnnaoDEnan.eiitStoti.r."

    const-string v1, "android.intent.action.SEND"

    const/4 v4, 0x6

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "application/zip"

    const/4 v4, 0x0

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v4, 0x0

    const-string v1, "iMame.AnESRta.dTdeorrnx.ttn"

    const-string v1, "android.intent.extra.STREAM"

    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    const/4 v4, 0x6

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_aa} :catch_ac

    const/4 v4, 0x3

    goto :goto_c4

    :catch_ac
    move-exception p1

    const/4 v4, 0x2

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_c4

    :cond_b2
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0c017c

    const/4 v1, 0x0

    const/4 v4, 0x1

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_c4
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.projectsBrowser$4)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->access$100(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    const/4 v0, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.projectsBrowser$5)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->showPLPPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFileSelected(Ljava/io/File;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0c004f

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "icst  jgp :npornee"

    const-string v2, "opening project : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v3, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0c0120

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;

    invoke-direct {v2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;Ljava/io/File;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$1;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;Ljava/io/File;)V

    const p1, 0x7f0c0123

    const/4 v3, 0x4

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 v3, 0x2

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 v3, 0x1

    return-void
.end method

.method public onSelectFiles(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass5.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.projectsBrowser$5$1)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->onFileSelected(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;Ljava/io/File;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$1;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v1, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$1;->val$file:Ljava/io/File;

    const/4 v0, 0x4

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->access$200(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;Z)V

    const/4 v1, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.AnonymousClass5.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.projectsBrowser$5$2)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->onFileSelected(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;Ljava/io/File;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->val$file:Ljava/io/File;

    const/4 v0, 0x1

    const/4 v0, 0x1

    invoke-static {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->access$200(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;Z)V

    const/4 v1, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectAdapterListener (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectAdapterListener)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "ProjectAdapterListener"
.end annotation


# virtual methods
.method public abstract projectClicked(Ljava/lang/String;)V
.end method

.method public abstract projectDelete(Ljava/lang/String;Z)V
.end method

.method public abstract projectShare(Ljava/io/File;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectItem (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectItem)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ProjectItem"
.end annotation


# instance fields
.field projectDir:Ljava/io/File;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectListAdapter (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectListAdapter)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ProjectListAdapter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;",
        ">;"
    }
.end annotation


# instance fields
.field listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 p1, 0x0

    invoke-direct {p0, p2, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

    return-void
.end method


# virtual methods
.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    if-nez p2, :cond_1c

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v2, 0x7

    const v0, 0x7f0a0058

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_1c
    if-eqz p1, :cond_88

    const/4 v2, 0x2

    const p3, 0x7f080173

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;

    invoke-direct {p3, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p3, 0x7f080174

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x5

    const p3, 0x7f080172

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const/4 v2, 0x2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p3, Ljava/io/File;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    const-string v0, "thumb"

    invoke-direct {p3, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v2, 0x1

    if-eqz p1, :cond_88

    const/4 v2, 0x6

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    if-lez p3, :cond_88

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    if-lez p3, :cond_88

    const p3, 0x7f080175

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    const/4 v2, 0x7

    check-cast p3, Landroid/widget/ImageView;

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_88
    return-object p2
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectListAdapter.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectListAdapter$1)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;->val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    const/4 v1, 0x5

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

    const/4 v1, 0x4

    if-eqz p1, :cond_19

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$1;->val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;->projectClicked(Ljava/lang/String;)V

    :cond_19
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectListAdapter.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectListAdapter$2)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    const/4 v1, 0x1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;->projectShare(Ljava/io/File;)V

    :cond_15
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectListAdapter.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectListAdapter$3)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

    if-eqz p1, :cond_56

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0c0155

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0c007c

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p1, 0x1040009

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v3, 0x0

    const v1, 0x1040013

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x5

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;)V

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_56
    const/4 v3, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectListAdapter.AnonymousClass3.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectListAdapter$3$1)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->listener:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    const/4 v2, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x1

    if-ne v0, v1, :cond_21

    goto :goto_23

    :cond_21
    const/4 v1, 0x4

    const/4 v1, 0x0

    :goto_23
    invoke-interface {p1, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;->projectDelete(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    const/4 v2, 0x3

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->val$item:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->remove(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->notifyDataSetChanged()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.ProjectsCompare (com.imaginstudio.imagetools.pixellab.projectsBrowser$ProjectsCompare)
.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProjectsCompare"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    return-void
.end method


# virtual methods
.method public compare(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)I
    .registers 12

    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    const/4 v1, -0x1

    const/4 v2, 0x3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_3a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    const/4 v8, 0x2

    if-nez v0, :cond_14

    const/4 v8, 0x3

    goto :goto_3a

    :cond_14
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_1c

    const/4 v1, 0x1

    :cond_1c
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    const/4 v8, 0x0

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    const/4 v8, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    const/4 v8, 0x5

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    const/4 v8, 0x0

    float-to-int p1, p1

    const/4 v8, 0x5

    mul-int v1, v1, p1

    return v1

    :cond_3a
    :goto_3a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    if-ne v0, v2, :cond_42

    const/4 v0, 0x1

    goto :goto_43

    :cond_42
    const/4 v0, -0x1

    :goto_43
    iget-object v3, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    iget-object v5, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-lez v7, :cond_57

    const/4 v1, 0x7

    const/4 v1, 0x1

    const/4 v8, 0x3

    goto :goto_6e

    :cond_57
    const/4 v8, 0x3

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    const/4 v8, 0x2

    iget-object p1, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    const/4 v8, 0x5

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    cmp-long v4, v2, p1

    const/4 v8, 0x2

    if-gez v4, :cond_6d

    const/4 v8, 0x5

    goto :goto_6e

    :cond_6d
    const/4 v1, 0x0

    :goto_6e
    const/4 v8, 0x4

    mul-int v0, v0, v1

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    const/4 v0, 0x5

    check-cast p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->compare(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)I

    move-result p1

    const/4 v0, 0x6

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.projectsBrowser.projectPickEvent (com.imaginstudio.imagetools.pixellab.projectsBrowser$projectPickEvent)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "projectPickEvent"
.end annotation


# virtual methods
.method public abstract loadProject(Ljava/lang/String;)V
.end method

.method public abstract removeProject(Ljava/lang/String;)V
.end method
