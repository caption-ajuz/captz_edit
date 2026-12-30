###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog (com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;
.super Landroid/support/v7/app/AlertDialog;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;,
        Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;
    }
.end annotation


# instance fields
.field private btnPrevDir:Landroid/widget/ImageButton;

.field btnSelectDir:Landroid/widget/Button;

.field checkedItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

.field private chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

.field private currentDirPath:Ljava/lang/String;

.field private directoryIconId:I

.field private doneText:Ljava/lang/String;

.field private drawableDir:Landroid/graphics/drawable/Drawable;

.field private drawableFile:Landroid/graphics/drawable/Drawable;

.field private fileFormats:[Ljava/lang/String;

.field private fileIconId:I

.field private initDir:Ljava/lang/String;

.field private itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

.field private rvItems:Landroid/support/v7/widget/RecyclerView;

.field private title:Ljava/lang/String;

.field private tvCurrentDir:Landroid/widget/TextView;

.field private tvSelectedCount:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;IILcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;)V
    .registers 10

    invoke-direct {p0, p1}, Landroid/support/v7/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const p1, 0x7f07011b

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileIconId:I

    const p1, 0x7f07011c

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->directoryIconId:I

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->title:Ljava/lang/String;

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;

    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileIconId:I

    iput p8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->directoryIconId:I

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->initDir:Ljava/lang/String;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->doneText:Ljava/lang/String;

    iput-object p9, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;

    return-object p0
.end method

.method private findViews(Landroid/view/View;)V
    .registers 4

    const v0, 0x7f08011c

    const/4 v1, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x3

    check-cast v0, Landroid/support/v7/widget/RecyclerView;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->rvItems:Landroid/support/v7/widget/RecyclerView;

    const v0, 0x7f08016e

    const/4 v1, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x6

    check-cast v0, Landroid/widget/ImageButton;

    const/4 v1, 0x1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnPrevDir:Landroid/widget/ImageButton;

    const v0, 0x7f0801b4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    check-cast v0, Landroid/widget/Button;

    const/4 v1, 0x1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    const/4 v1, 0x3

    const v0, 0x7f0800b2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvCurrentDir:Landroid/widget/TextView;

    const v0, 0x7f0801b7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    return-void
.end method

.method private loadItems(Ljava/lang/String;)V
    .registers 13

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->currentDirPath:Ljava/lang/String;

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v10, 0x0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvCurrentDir:Landroid/widget/TextView;

    const/4 v10, 0x2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)V

    invoke-virtual {v0, p1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_2a

    return-void

    :cond_2a
    array-length v2, p1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_2d
    const/4 v10, 0x4

    if-ge v4, v2, :cond_5f

    const/4 v10, 0x7

    aget-object v5, p1, v4

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_42

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableFile:Landroid/graphics/drawable/Drawable;

    goto :goto_44

    :cond_42
    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableDir:Landroid/graphics/drawable/Drawable;

    :goto_44
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_54

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    sget-object v9, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILES_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v10, 0x1

    if-ne v5, v9, :cond_54

    const/4 v10, 0x6

    const/4 v5, 0x1

    goto :goto_56

    :cond_54
    const/4 v5, 0x2

    const/4 v5, 0x0

    :goto_56
    invoke-direct {v6, v7, v8, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    :cond_5f
    const/4 v10, 0x6

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;->setItems(Ljava/util/List;)V

    const/4 v10, 0x0

    return-void
.end method

.method private setListeners()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnPrevDir:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f08016e

    const/4 v2, 0x2

    if-ne p1, v0, :cond_1e

    const/4 v2, 0x0

    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->currentDirPath:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x6

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_32

    const/4 v2, 0x7

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V

    goto :goto_32

    :cond_1e
    const/4 v2, 0x3

    const v0, 0x7f0801b4

    const/4 v2, 0x3

    if-ne p1, v0, :cond_32

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->currentDirPath:Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    const/4 v2, 0x7

    invoke-interface {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;->onSelectFiles(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->dismiss()V

    :cond_32
    :goto_32
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/support/v7/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    :try_start_4
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->requestWindowFeature(I)Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_7

    :catch_7
    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0a0029

    const/4 v3, 0x5

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const/4 v3, 0x2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->setContentView(Landroid/view/View;)V

    const/4 v3, 0x4

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->findViews(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->setListeners()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->title:Ljava/lang/String;

    if-eqz v0, :cond_46

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_46

    const v0, 0x7f0800dc

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x3

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_46
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->doneText:Ljava/lang/String;

    if-eqz v0, :cond_51

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    const/4 v3, 0x7

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_58

    :cond_51
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    :goto_58
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    invoke-direct {v0, p0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)V

    const/4 v3, 0x2

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->rvItems:Landroid/support/v7/widget/RecyclerView;

    new-instance v1, Landroid/support/v7/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v7/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setLayoutManager(Landroid/support/v7/widget/RecyclerView$LayoutManager;)V

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->rvItems:Landroid/support/v7/widget/RecyclerView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/RecyclerView;->setAdapter(Landroid/support/v7/widget/RecyclerView$Adapter;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->directoryIconId:I

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableDir:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileIconId:I

    const/4 v3, 0x6

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/4 v3, 0x3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableFile:Landroid/graphics/drawable/Drawable;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->initDir:Ljava/lang/String;

    if-eqz p1, :cond_97

    goto :goto_a1

    :cond_97
    const/4 v3, 0x4

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    const/4 v3, 0x6

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_a1
    const/4 v3, 0x2

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V

    const/4 v3, 0x2

    return-void
.end method

.method public onItemCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    const/4 v2, 0x0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    const/4 v0, 0x0

    const/4 v2, 0x3

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    const/4 v2, 0x6

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onItemClick(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 5

    const/4 v2, 0x4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->isDirectory()Z

    move-result v0

    const/4 v2, 0x6

    if-eqz v0, :cond_11

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x6

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V

    goto :goto_23

    :cond_11
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILE_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    if-ne v0, v1, :cond_23

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

    if-eqz v0, :cond_23

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;->onFileSelected(Ljava/io/File;)V

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->dismiss()V

    :cond_23
    :goto_23
    return-void
.end method

.method public onItemUnCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    const/4 v2, 0x2

    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x6

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x5

    return-void
.end method

.method public shouldCheckItem(Ljava/io/File;)Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x0

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .registers 9

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x6

    const/4 v2, 0x1

    const/4 v6, 0x0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    const/4 v6, 0x7

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x4

    array-length v0, v0

    if-lez v0, :cond_56

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_56

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_55

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v6, 0x6

    if-le v0, v2, :cond_54

    const/4 v6, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    const/4 v6, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    :goto_43
    if-ge v4, v3, :cond_54

    const/4 v6, 0x7

    aget-object v5, v0, v4

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_50

    return v2

    :cond_50
    const/4 v6, 0x6

    add-int/lit8 v4, v4, 0x1

    goto :goto_43

    :cond_54
    return v1

    :cond_55
    return v2

    :cond_56
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v6, 0x5

    if-eqz v0, :cond_6d

    const/4 v6, 0x0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x1

    const-string v0, "."

    const/4 v6, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6d

    const/4 v1, 0x1

    :cond_6d
    return v1
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.ChooserListener (com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog$ChooserListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ChooserListener"
.end annotation


# virtual methods
.method public abstract onFileSelected(Ljava/io/File;)V
.end method

.method public abstract onSelectFiles(Ljava/lang/String;Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog.ChooserType (com.imaginstudio.imagetools.pixellab.controls.filePicker.FileChooserDialog$ChooserType)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ChooserType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

.field public static final enum DIRECTORY_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

.field public static final enum FILES_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

.field public static final enum FILE_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v1, 0x0

    const-string v2, "FILES_CHOOSER"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILES_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v2, 0x1

    const-string v3, "DIRECTORY_CHOOSER"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->DIRECTORY_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v3, 0x2

    const-string v4, "FILE_CHOOSER"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILE_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILES_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    aput-object v4, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->DIRECTORY_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILE_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    aput-object v1, v0, v3

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v1, 0x2

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v1, 0x0

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x7

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    return-object v0
.end method
