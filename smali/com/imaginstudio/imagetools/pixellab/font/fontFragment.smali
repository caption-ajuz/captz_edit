###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment (com.imaginstudio.imagetools.pixellab.font.fontFragment)
.class public Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;
.super Landroid/support/v4/app/Fragment;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;
.implements Ljava/io/Serializable;


# static fields
.field public static final transient ARG_SECTION_NUMBER:Ljava/lang/String; = "section_number"

.field public static final transient LAST_USED_FONT:Ljava/lang/String; = "last_fonts"

.field public static final transient LAST_USED_USER_FONT:Ljava/lang/String; = "last_userFonts"

.field public static final transient SECTION_FONTS:I = 0x0

.field public static final transient SECTION_RECENT:I = 0x2

.field public static final transient SECTION_USER_FONTS:I = 0x1

.field public static final transient USER_FONT_DIRS:Ljava/lang/String; = "userFontDirs"


# instance fields
.field private transient addFontsButton:Landroid/view/View;

.field private transient changeDirsButton:Landroid/view/View;

.field private transient clearSearch:Landroid/view/View;

.field private transient fontListInvalidated:Z

.field transient listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

.field transient listView:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

.field private transient referenceToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

.field transient rootView:Landroid/view/View;

.field private transient searchBar:Landroid/widget/EditText;

.field transient warningFonts:Landroid/widget/TextView;

.field transient warningUserFonts:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;Ljava/util/ArrayList;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->copyFontsToStorage(Ljava/util/ArrayList;)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/widget/EditText;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;

    const/4 v0, 0x7

    return-object p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/view/View;
    .registers 2

    const/4 v0, 0x0

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->clearSearch:Landroid/view/View;

    const/4 v0, 0x7

    return-object p0
.end method

.method private copyFontsToStorage(Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x4

    const-string v1, "/fonts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1f
    const/4 v4, 0x1

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v4, 0x2

    if-eqz v1, :cond_42

    const/4 v4, 0x4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x6

    check-cast v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_39
    invoke-static {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->copyDirectory(Ljava/io/File;Ljava/io/File;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_3c} :catch_3d

    goto :goto_1f

    :catch_3d
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1f

    :cond_42
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    const/4 v4, 0x3

    return-void
.end method

.method public static hideKeyboardFrom(Landroid/content/Context;Landroid/view/View;)V
    .registers 4

    const-string v0, "hesominttup_"

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    const/4 v1, 0x6

    return-void
.end method

.method public static newInstance(ILcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;
    .registers 5

    const/4 v2, 0x2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    const/4 v2, 0x2

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->setReferenceToText(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "section_number"

    invoke-virtual {p1, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    invoke-super {p0, p1, p2, p3}, Landroid/support/v4/app/Fragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    const/4 p3, 0x0

    const v0, 0x7f0a0031

    const/4 v1, 0x5

    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0800e3

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listView:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    const/4 v1, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f080211

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f080210

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningFonts:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const/4 v1, 0x3

    const p2, 0x7f080194

    const/4 v1, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f080089

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->changeDirsButton:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f080045

    const/4 v1, 0x6

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->addFontsButton:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->addFontsButton:Landroid/view/View;

    const/4 v1, 0x6

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->changeDirsButton:Landroid/view/View;

    const/4 v1, 0x3

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f08008c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->clearSearch:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->clearSearch:Landroid/view/View;

    const/4 v1, 0x5

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;

    const/4 v1, 0x4

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;

    const/4 v1, 0x1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    const/4 v1, 0x2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0800b6

    const/4 v1, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string v0, "ubrmenimce_nos"

    const-string v0, "section_number"

    const/4 v1, 0x4

    invoke-virtual {p2, v0, p3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_b9

    const/4 p2, 0x0

    const/4 p2, 0x0

    goto :goto_bb

    :cond_b9
    const/16 p2, 0x8

    :goto_bb
    const/4 v1, 0x3

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$5;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-direct {p1, p2, p3, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listView:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    return-object p1
.end method

.method public onFontClicked(Ljava/lang/String;)V
    .registers 4

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->referenceToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setFontToSelected(Ljava/lang/String;)V

    return-void
.end method

.method public onPause()V
    .registers 3

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onPause()V

    const/4 v0, 0x1

    const/4 v1, 0x6

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->fontListInvalidated:Z

    const/4 v1, 0x0

    return-void
.end method

.method public onResume()V
    .registers 4

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onResume()V

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const/4 v2, 0x7

    const-string v1, "section_number"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x7

    if-ne v0, v1, :cond_20

    const/4 v2, 0x4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->fontListInvalidated:Z

    if-eqz v0, :cond_20

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    const/4 v0, 0x7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->fontListInvalidated:Z

    :cond_20
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/support/v4/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const/4 v0, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    return-void
.end method

.method reloadFonts()V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v5, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->clear()V

    const/4 v5, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const/4 v5, 0x6

    const-string v1, "section_number"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_84

    const/4 v3, 0x1

    if-eq v0, v3, :cond_27

    const/4 v1, 0x4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_20

    goto/16 :goto_aa

    :cond_20
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->generateContentFor(I)V

    goto/16 :goto_aa

    :cond_27
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v5, 0x4

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->generateContentFor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->isEmpty()Z

    move-result v0

    const/4 v5, 0x5

    if-nez v0, :cond_45

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    if-nez v0, :cond_3e

    goto :goto_45

    :cond_3e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v5, 0x1

    goto :goto_aa

    :cond_45
    :goto_45
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getDirsImportFonts(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    const v3, 0x7f0c01bc

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    const/4 v5, 0x7

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5b
    const/4 v5, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7d

    const/4 v5, 0x3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    const-string v4, "-"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    goto :goto_5b

    :cond_7d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    const/4 v5, 0x5

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_aa

    :cond_84
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->generateContentFor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a4

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    const/4 v5, 0x1

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    if-nez v0, :cond_9b

    const/4 v5, 0x1

    goto :goto_a4

    :cond_9b
    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningFonts:Landroid/widget/TextView;

    const/4 v5, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v5, 0x7

    goto :goto_aa

    :cond_a4
    :goto_a4
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningFonts:Landroid/widget/TextView;

    const/4 v5, 0x4

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_aa
    return-void
.end method

.method public setReferenceToText(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->referenceToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.font.fontFragment$1)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 13

    const-string v10, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILES_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    const/4 v10, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    const v3, 0x7f0c004c

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x4

    const/4 v0, 0x2

    new-array v6, v0, [Ljava/lang/String;

    const/4 v10, 0x4

    const/4 v0, 0x0

    const/4 v10, 0x3

    const-string v3, "ttf"

    const/4 v10, 0x5

    aput-object v3, v6, v0

    const/4 v10, 0x3

    const/4 v0, 0x1

    const-string v3, "otf"

    aput-object v3, v6, v0

    const/4 v10, 0x1

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1$1;

    invoke-direct {v9, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v10, 0x3

    const v7, 0x7f07011d

    const v8, 0x7f07011c

    move-object v0, p1

    const/4 v10, 0x1

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;IILcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;)V

    const/4 v10, 0x4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->show()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment.AnonymousClass1.C00131 (com.imaginstudio.imagetools.pixellab.font.fontFragment$1$1)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFileSelected(Ljava/io/File;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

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

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    const/4 v0, 0x6

    invoke-static {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;Ljava/util/ArrayList;)V

    const/4 v0, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.font.fontFragment$2)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 13

    const-string v10, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->DIRECTORY_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    const v3, 0x7f0c004a

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v10, 0x3

    const/4 v0, 0x2

    new-array v6, v0, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v3, "ttf"

    aput-object v3, v6, v0

    const/4 v0, 0x1

    const-string v3, "otf"

    aput-object v3, v6, v0

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;

    const/4 v10, 0x2

    invoke-direct {v9, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const v7, 0x7f07011d

    const/4 v10, 0x1

    const v8, 0x7f07011c

    move-object v0, p1

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;IILcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->show()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment.AnonymousClass2.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.font.fontFragment$2$1)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFileSelected(Ljava/io/File;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public onSelectFiles(Ljava/lang/String;Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->mainFontDir:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v3, 0x2

    if-eqz p2, :cond_b

    const/4 v3, 0x3

    return-void

    :cond_b
    const/4 v3, 0x2

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    const-string v0, "userFontDirs"

    const/4 v3, 0x3

    invoke-virtual {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v2, 0x1

    const/4 v2, 0x0

    invoke-virtual {v1, v2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 v3, 0x4

    const/4 p1, 0x1

    invoke-virtual {p2, v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putList(Ljava/lang/String;Ljava/util/ArrayList;Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;

    const/4 v3, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.font.fontFragment$3)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/4 v1, 0x2

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->hideKeyboardFrom(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.font.fontFragment$4)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result p1

    const/4 v1, 0x0

    if-lez p1, :cond_16

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->access$200(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x5

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_21

    :cond_16
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->access$200(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_21
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getFilter()Landroid/widget/Filter;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/widget/Filter;->filter(Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontFragment.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.font.fontFragment$5)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public contentInvalidated()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    return-void
.end method
