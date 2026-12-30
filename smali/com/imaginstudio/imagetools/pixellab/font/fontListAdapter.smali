###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter (com.imaginstudio.imagetools.pixellab.font.fontListAdapter)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;
.super Landroid/widget/ArrayAdapter;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;
.implements Landroid/widget/Filterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;,
        Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/imaginstudio/imagetools/pixellab/font/fontItem;",
        ">;",
        "Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;",
        "Landroid/widget/Filterable;"
    }
.end annotation


# instance fields
.field private adapter_section:I

.field changeListener:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;

.field hasActualItems:Z

.field private mAdapterCallback:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->mAdapterCallback:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->changeListener:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->removeSection(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)I
    .registers 2

    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    return p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->mAdapterCallback:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;

    return-object p0
.end method

.method static getDirsImportFonts(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/4 v4, 0x6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    const-string v1, "userFontDirs"

    const/4 v4, 0x2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x3

    if-nez v3, :cond_1c

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->putDefaultCustomFontDirs(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    :cond_1c
    return-object v2
.end method

.method static putDefaultCustomFontDirs(Landroid/content/Context;)V
    .registers 5

    const/4 v3, 0x5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->mainFontDir:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v1, "eDsrtssruoni"

    const-string v1, "userFontDirs"

    const/4 v3, 0x1

    const/4 v2, 0x1

    const/4 v3, 0x3

    invoke-virtual {v0, v1, p0, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putList(Ljava/lang/String;Ljava/util/ArrayList;Z)V

    return-void
.end method

.method private removeSection(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 7

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v4, 0x6

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f0c007e

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->category_name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x4

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v4, 0x5

    const v1, 0x7f0c007c

    const/4 v4, 0x4

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v4, 0x4

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v4, 0x4

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;

    const/4 v4, 0x7

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    const p1, 0x1040013

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 v4, 0x7

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 3

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->clear()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    return-void
.end method

.method generateContentFor(I)V
    .registers 32

    move-object/from16 v1, p0

    move/from16 v0, p1

    move/from16 v0, p1

    const/4 v2, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v3, 0x1

    if-ne v0, v3, :cond_a4

    iput v3, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getDirsImportFonts(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2fe

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/lang/String;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_35

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    :cond_35
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v6, 0x7

    const/4 v6, 0x1

    const/4 v8, 0x5

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v9, 0x0

    const/4 v10, 0x4

    const/4 v10, 0x1

    move-object v5, v11

    invoke-direct/range {v5 .. v10}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    iput v2, v11, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    iput v2, v11, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    if-eqz v4, :cond_1a

    array-length v5, v4

    const/4 v6, 0x7

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v8, 0x1

    :goto_54
    if-ge v6, v5, :cond_1a

    aget-object v9, v4, v6

    invoke-static {v9}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v9}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_a1

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_a1

    const-string v12, "ttf"

    const-string v12, "ttf"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_7e

    const-string v12, "otf"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a1

    :cond_7e
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v13, 0x2

    const/4 v13, 0x0

    const/4 v14, 0x3

    const/4 v14, 0x0

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x1

    move-object v12, v10

    move-object v12, v10

    invoke-direct/range {v12 .. v17}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    iput v2, v10, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    iput v8, v10, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    add-int/lit8 v8, v8, 0x1

    if-nez v7, :cond_9c

    invoke-virtual {v1, v11}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    const/4 v7, 0x3

    const/4 v7, 0x1

    :cond_9c
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    iput-boolean v3, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    :cond_a1
    add-int/lit8 v6, v6, 0x1

    goto :goto_54

    :cond_a4
    const-string v6, "}u-{"

    const-string v6, "{u}-"

    const-string v8, "{t}-"

    const-string v9, "}-{a"

    const-string v9, "{a}-"

    const-string v10, "{"

    const-string v11, "."

    const-string v11, "."

    const-string v12, "/"

    if-nez v0, :cond_1ce

    iput v2, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    :try_start_c2
    const-string v13, "fonts/list"

    invoke-virtual {v0, v13}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v13

    new-instance v15, Ljava/io/BufferedReader;

    new-instance v14, Ljava/io/InputStreamReader;

    invoke-direct {v14, v13}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v15, v14}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 v13, 0x5

    const/4 v13, 0x0

    :goto_d4
    invoke-virtual {v15}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_e1

    const-string v13, ";"

    invoke-virtual {v14, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    goto :goto_d4

    :cond_e1
    invoke-virtual {v15}, Ljava/io/BufferedReader;->close()V

    if-eqz v13, :cond_2fe

    array-length v14, v13

    const/4 v3, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v4, 0x0

    const/4 v15, 0x3

    const/4 v15, 0x0

    :goto_ed
    if-ge v15, v14, :cond_2fe

    aget-object v5, v13, v15

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fonts/"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    move-object/from16 p1, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/16 v19, 0x1

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v18, v0

    move-object/from16 v20, v5

    move-object/from16 v20, v5

    invoke-direct/range {v18 .. v23}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    add-int/lit8 v5, v3, 0x1

    iput v3, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    iput v4, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    array-length v0, v7

    const/4 v3, 0x6

    const/4 v3, 0x0

    :goto_127
    if-ge v3, v0, :cond_1b7

    move/from16 v18, v0

    aget-object v0, v7, v3

    move-object/from16 v19, v7

    move-object/from16 v19, v7

    invoke-virtual {v0, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    move-object/from16 v20, v13

    const/4 v13, 0x7

    const/4 v13, 0x0

    invoke-virtual {v0, v13, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_178

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_155

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v7

    const v13, 0x7f0c0174

    invoke-virtual {v7, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_178

    :cond_155
    invoke-virtual {v7, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_167

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v7

    const v13, 0x7f0c0175

    invoke-virtual {v7, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_178

    :cond_167
    invoke-virtual {v7, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_178

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v7

    const v13, 0x7f0c0176

    invoke-virtual {v7, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    :cond_178
    :goto_178
    move-object/from16 v27, v7

    move-object/from16 v27, v7

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/16 v25, 0x0

    const/16 v26, 0x0

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v28

    const/16 v29, 0x0

    move-object/from16 v24, v7

    move-object/from16 v24, v7

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    iput v4, v7, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    add-int/lit8 v0, v5, 0x1

    iput v5, v7, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    const/4 v5, 0x6

    const/4 v5, 0x1

    iput-boolean v5, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z
    :try_end_1aa
    .catch Ljava/io/IOException; {:try_start_c2 .. :try_end_1aa} :catch_1c8

    add-int/lit8 v3, v3, 0x1

    move v5, v0

    move/from16 v0, v18

    move-object/from16 v7, v19

    move-object/from16 v7, v19

    move-object/from16 v13, v20

    goto/16 :goto_127

    :cond_1b7
    move-object/from16 v20, v13

    move-object/from16 v20, v13

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p1

    move-object/from16 v0, p1

    move v3, v5

    const/4 v2, 0x4

    const/4 v2, 0x0

    goto/16 :goto_ed

    :catch_1c8
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2fe

    :cond_1ce
    const/4 v2, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_2fe

    iput v2, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    const-string v2, "last_fonts"

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    const-string v3, "lttmsr_usnFeos"

    const-string v3, "last_userFonts"

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_28c

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x2

    const/4 v3, 0x0

    :goto_1f7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_290

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v12}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v7, 0x0

    const/4 v7, 0x1

    add-int/2addr v5, v7

    invoke-virtual {v4, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_25e

    invoke-virtual {v5, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_232

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v5

    const v7, 0x7f0c0174

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v21, v5

    const v13, 0x7f0c0175

    :goto_22e
    const v14, 0x7f0c0176

    goto :goto_269

    :cond_232
    const v7, 0x7f0c0174

    invoke-virtual {v5, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_249

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v5

    const v13, 0x7f0c0175

    invoke-virtual {v5, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v21, v5

    goto :goto_22e

    :cond_249
    const v13, 0x7f0c0175

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_264

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v5

    const v14, 0x7f0c0176

    invoke-virtual {v5, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    goto :goto_267

    :cond_25e
    const v7, 0x7f0c0174

    const v13, 0x7f0c0175

    :cond_264
    const v14, 0x7f0c0176

    :goto_267
    move-object/from16 v21, v5

    :goto_269
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v23, 0x0

    move-object/from16 v18, v5

    move-object/from16 v22, v4

    move-object/from16 v22, v4

    invoke-direct/range {v18 .. v23}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v4, 0x3

    const/4 v4, 0x0

    iput v4, v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    add-int/lit8 v15, v3, 0x1

    iput v3, v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    const/4 v3, 0x1

    const/4 v3, 0x1

    iput-boolean v3, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    move v3, v15

    goto/16 :goto_1f7

    :cond_28c
    const/4 v4, 0x7

    const/4 v4, 0x0

    const/4 v3, 0x0

    const/4 v3, 0x0

    :cond_290
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2bc

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v5, 0x3

    const/4 v5, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v4

    const v6, 0x7f0c01af

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x7

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v9, 0x0

    move-object v4, v2

    invoke-direct/range {v4 .. v9}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    add-int/lit8 v4, v3, 0x1

    iput v3, v2, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    const/4 v5, 0x5

    const/4 v5, 0x1

    iput v5, v2, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    move v3, v4

    goto :goto_2be

    :cond_2bc
    const/4 v5, 0x1

    const/4 v5, 0x1

    :goto_2be
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2c2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2fe

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2, v12}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v5

    invoke-virtual {v2, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v20

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v22, 0x0

    move-object/from16 v17, v4

    move-object/from16 v21, v2

    move-object/from16 v21, v2

    invoke-direct/range {v17 .. v22}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    const/4 v2, 0x3

    const/4 v2, 0x1

    iput v2, v4, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    add-int/lit8 v5, v3, 0x1

    iput v3, v4, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    iput-boolean v2, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    move v3, v5

    move v3, v5

    const/4 v5, 0x3

    const/4 v5, 0x1

    goto :goto_2c2

    :cond_2fe
    :goto_2fe
    return-void
.end method

.method public getItemViewType(I)I
    .registers 3

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x5

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v0, 0x1

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    const/4 v0, 0x2

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x5

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v3, 0x7

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_39

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    if-ne v2, v0, :cond_25

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    const/4 v3, 0x7

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const/4 v3, 0x5

    const v2, 0x7f0a002d

    const/4 v3, 0x7

    invoke-virtual {p2, v2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const/4 v3, 0x2

    goto :goto_39

    :cond_25
    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    if-nez v2, :cond_39

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    const/4 v3, 0x2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v2, 0x7f0a002c

    invoke-virtual {p2, v2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_39
    :goto_39
    const/4 v3, 0x3

    iget p3, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    if-ne p3, v0, :cond_79

    const/4 v3, 0x2

    const p3, 0x7f0801a4

    const/4 v3, 0x7

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->category_name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p3, 0x7f0800bf

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->deletable:Z

    if-eqz v0, :cond_72

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->category_name:Ljava/lang/String;

    const/4 v3, 0x4

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->mainFontDir:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x2

    if-nez v0, :cond_72

    const/4 v3, 0x2

    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d1

    :cond_72
    const/4 v3, 0x6

    const/16 p1, 0x8

    invoke-virtual {p3, p1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_d1

    :cond_79
    iget p3, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    const/4 v3, 0x7

    if-nez p3, :cond_d1

    const p3, 0x7f08021f

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :try_start_8f
    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/4 v3, 0x6

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_8f .. :try_end_a3} :catch_a4

    goto :goto_af

    :catch_a4
    :try_start_a4
    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_ad
    .catch Ljava/lang/Exception; {:try_start_a4 .. :try_end_ad} :catch_ae

    goto :goto_af

    :catch_ae
    nop

    :goto_af
    const/4 v3, 0x0

    iget-boolean p3, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->deletable:Z

    if-eqz p3, :cond_c9

    const p3, 0x7f0800c0

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageButton;

    const/4 v3, 0x7

    invoke-virtual {p3, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_c9
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;

    invoke-direct {p3, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_d1
    :goto_d1
    return-object p2
.end method

.method public getViewTypeCount()I
    .registers 3

    const/4 v0, 0x2

    return v0
.end method

.method public isItemViewTypePinned(I)Z
    .registers 4

    const/4 v0, 0x7

    const/4 v0, 0x1

    if-ne p1, v0, :cond_5

    goto :goto_7

    :cond_5
    const/4 v0, 0x4

    const/4 v0, 0x0

    :goto_7
    const/4 v1, 0x3

    return v0
.end method

.method protected onSectionAdded(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;I)V
    .registers 4

    return-void
.end method

.method protected prepareSections(I)V
    .registers 3

    const/4 v0, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.font.fontListAdapter$1)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v1, 0x0

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.font.fontListAdapter$2)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x7

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c0126

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v0, 0x7f0c015f

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;)V

    const/4 v2, 0x1

    const v1, 0x7f0c00b9

    const/4 v2, 0x5

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v0, 0x1040000

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 v2, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter.AnonymousClass2.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.font.fontListAdapter$2$1)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Ljava/io/File;

    const/4 v1, 0x7

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    const/4 v1, 0x0

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x7

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v1, 0x2

    const/4 p2, 0x0

    const/4 v1, 0x7

    if-eqz p1, :cond_4a

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0c00f1

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v1, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v1, 0x7

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->remove(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    const/4 v1, 0x1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->notifyDataSetChanged()V

    const/4 v1, 0x2

    goto :goto_60

    :cond_4a
    const/4 v1, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v1, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0c00f0

    const/4 v1, 0x6

    invoke-static {p1, v0, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_60
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.font.fontListAdapter$3)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 9

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)I

    move-result p1

    const/4 v0, 0x0

    const/4 v0, 0x1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)I

    move-result p1

    const/4 v6, 0x1

    if-ne p1, v0, :cond_6d

    :cond_15
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v6, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v6, 0x0

    invoke-direct {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)I

    move-result v1

    const-string v2, "last_fonts"

    const-string v3, "last_userFonts"

    if-nez v1, :cond_30

    move-object v1, v2

    goto :goto_32

    :cond_30
    move-object v1, v3

    move-object v1, v3

    :goto_32
    const/4 v6, 0x5

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v6, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    invoke-virtual {v1, v4, v5}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_47
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v5, 0xa

    const/4 v6, 0x5

    if-le v4, v5, :cond_5b

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v6, 0x5

    sub-int/2addr v4, v0

    const/4 v6, 0x4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_47

    :cond_5b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v6, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)I

    move-result v0

    const/4 v6, 0x3

    if-nez v0, :cond_67

    const/4 v6, 0x4

    goto :goto_69

    :cond_67
    move-object v2, v3

    move-object v2, v3

    :goto_69
    const/4 v6, 0x2

    invoke-virtual {p1, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_6d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->access$200(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;

    move-result-object p1

    const/4 v6, 0x4

    if-eqz p1, :cond_86

    const/4 v6, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v6, 0x5

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->access$200(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;->onFontClicked(Ljava/lang/String;)V

    :cond_86
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.font.fontListAdapter$4)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->removeSection(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const/4 v2, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x3

    const-string p2, "userFontDirs"

    const/4 v2, 0x0

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v2, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v2, 0x2

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->category_name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x7

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-virtual {p1, p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putList(Ljava/lang/String;Ljava/util/ArrayList;Z)V

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->changeListener:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;->contentInvalidated()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter.AdapterCallback (com.imaginstudio.imagetools.pixellab.font.fontListAdapter$AdapterCallback)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "AdapterCallback"
.end annotation


# virtual methods
.method public abstract onFontClicked(Ljava/lang/String;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontListAdapter.OnContentChangeListener (com.imaginstudio.imagetools.pixellab.font.fontListAdapter$OnContentChangeListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnContentChangeListener"
.end annotation


# virtual methods
.method public abstract contentInvalidated()V
.end method
