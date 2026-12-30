###### Class com.imaginstudio.imagetools.pixellab.quotes_browser (com.imaginstudio.imagetools.pixellab.quotes_browser)
.class public Lcom/imaginstudio/imagetools/pixellab/quotes_browser;
.super Landroid/support/v7/app/AppCompatActivity;


# static fields
.field private static final LANG_ENG:Ljava/lang/String; = "en"

.field private static final LANG_FR:Ljava/lang/String; = "fr"

.field public static final QUOTE_EXPORTED:Ljava/lang/String; = "quoteExported"


# instance fields
.field currJob:Ljava/lang/String;

.field lpa:Landroid/widget/LinearLayout$LayoutParams;

.field quotesHolder:Landroid/widget/LinearLayout;

.field quotesHolderScroll:Landroid/widget/ScrollView;

.field quotesLang:Landroid/widget/Spinner;

.field quotesSection:Landroid/widget/Spinner;

.field sectionSpinnerArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field selectedLangDir:Ljava/lang/String;

.field selectedLangId:I

.field spinnerArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    const-string v0, "en"

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangId:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    return-void
.end method

.method private LoadLangs()V
    .registers 8

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    :try_start_6
    const/4 v6, 0x3

    new-instance v1, Ljava/util/ArrayList;

    const/4 v6, 0x7

    const-string v2, "quotes"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x3

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v6, 0x2

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_1b} :catch_1c

    goto :goto_20

    :catch_1c
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_20
    const/4 v6, 0x3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2c
    const/4 v6, 0x7

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const/4 v6, 0x1

    const-string v5, "string"

    invoke-virtual {v4, v2, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    const/4 v6, 0x5

    if-eqz v3, :cond_5a

    const/4 v6, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_5a
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_5e
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090008

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v0, 0x1090009

    const/4 v6, 0x7

    invoke-virtual {v1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    const/4 v6, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    const/4 v6, 0x6

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x4

    const-string v1, "fr"

    const-string v1, "fr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x3

    if-eqz v0, :cond_8a

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    :cond_8a
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v6, 0x5

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangId:I

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangId:I

    const/4 v6, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    const/4 v6, 0x7

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadSections()V

    return-void
.end method

.method private LoadQuotes()V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "quotes/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    const/4 v4, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemId()J

    move-result-wide v2

    long-to-int v3, v2

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_53

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolder:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v4, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolderScroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$4;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    const/4 v4, 0x6

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    const/4 v4, 0x4

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    :cond_53
    return-void
.end method

.method private LoadSections()V
    .registers 7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    :try_start_4
    new-instance v1, Ljava/util/ArrayList;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x6

    const-string v3, "quotes/"

    const/4 v5, 0x1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v5, 0x7

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;
    :try_end_29
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_29} :catch_2a

    goto :goto_2f

    :catch_2a
    move-exception v0

    const/4 v5, 0x2

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_2f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v5, 0x4

    if-eqz v2, :cond_62

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x1

    check-cast v2, Ljava/lang/String;

    const/4 v5, 0x1

    const-string v3, "."

    const/4 v5, 0x3

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x2

    add-int/lit8 v3, v3, 0x1

    const/4 v5, 0x4

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x6

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x7

    goto :goto_3a

    :cond_62
    const/4 v5, 0x2

    new-instance v1, Landroid/widget/ArrayAdapter;

    const/4 v5, 0x4

    const v2, 0x1090008

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v0, 0x1090009

    invoke-virtual {v1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadQuotes()V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 2

    const/4 v0, 0x5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadSections()V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadQuotes()V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x6

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sendQuoteToMain(Ljava/lang/String;)V

    return-void
.end method

.method private sendQuoteToMain(Ljava/lang/String;)V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const/4 v2, 0x2

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "quoteExported"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0xc

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->setResult(ILandroid/content/Intent;)V

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->finish()V

    const/4 v2, 0x1

    return-void
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x5

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    const/4 v2, 0x4

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->supportRequestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 v2, 0x7

    const p1, 0x7f0a001f

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->setContentView(I)V

    const/4 v2, 0x3

    const p1, 0x7f080040

    const/4 v2, 0x2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    const/4 v2, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x2

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v1

    const/4 v2, 0x7

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v1

    const/4 v2, 0x4

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v0

    const/4 v2, 0x7

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/4 v2, 0x7

    const p1, 0x7f08017e

    const/4 v2, 0x3

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolder:Landroid/widget/LinearLayout;

    const/4 v2, 0x6

    const p1, 0x7f08017f

    const/4 v2, 0x4

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolderScroll:Landroid/widget/ScrollView;

    const/4 v2, 0x3

    const p1, 0x7f08017c

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    const p1, 0x7f08017d

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x5

    check-cast p1, Landroid/widget/Spinner;

    const/4 v2, 0x6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadLangs()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;

    const/4 v2, 0x4

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$3;

    const/4 v2, 0x3

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 3

    const/4 v0, 0x7

    const/4 p1, 0x0

    const/4 v0, 0x3

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 3

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .registers 2

    const/4 v0, 0x4

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onResume()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.quotes_browser$1)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$1;
.super Lcom/google/android/gms/ads/AdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

.field final synthetic val$adContainer:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Landroid/widget/LinearLayout;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$1;->val$adContainer:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/google/android/gms/ads/AdListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdLoaded()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-super {p0}, Lcom/google/android/gms/ads/AdListener;->onAdLoaded()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$1;->val$adContainer:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v2, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.quotes_browser$2)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object p2, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const/4 v0, 0x0

    iput p3, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangId:I

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->access$000(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.quotes_browser$3)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->access$100(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    const/4 v0, 0x3

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.quotes_browser$4)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$4;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadQuotes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolderScroll:Landroid/widget/ScrollView;

    const/4 v2, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.quotes_browser$5)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadQuotes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

.field final synthetic val$job:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 8

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x2

    if-eqz v0, :cond_106

    const/4 v6, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v6, 0x5

    if-eqz v0, :cond_106

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const/4 v6, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const v1, 0x7f0c00d9

    const/4 v2, 0x1

    const/4 v2, 0x0

    :try_start_25
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    const/4 v6, 0x2

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_106

    const/4 v6, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_106

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v6, 0x0

    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/4 v6, 0x3

    const/16 v4, 0x400

    new-array v4, v4, [C

    :goto_56
    const/4 v6, 0x7

    invoke-virtual {v3, v4}, Ljava/io/BufferedReader;->read([C)I

    move-result v5

    if-lez v5, :cond_61

    invoke-virtual {v0, v4, v2, v5}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_60} :catch_ec

    goto :goto_56

    :cond_61
    :try_start_61
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    const/4 v6, 0x3

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_106

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_106

    new-instance v3, Lorg/json/JSONObject;

    const/4 v6, 0x5

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x3

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x6

    const-string v0, "quotes"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_106

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const/4 v6, 0x7

    if-eqz v3, :cond_106

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->shuffleJsonArray(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    const/4 v3, 0x0

    :goto_a1
    const/4 v6, 0x3

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_106

    const/4 v6, 0x3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const/4 v6, 0x5

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    const/4 v6, 0x3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    const/4 v6, 0x4

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_cf

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_cf

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x3

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    const/4 v6, 0x7

    invoke-direct {v5, p0, v4}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;Ljava/lang/String;)V

    const/4 v6, 0x3

    invoke-static {v5}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V
    :try_end_cf
    .catch Lorg/json/JSONException; {:try_start_61 .. :try_end_cf} :catch_d2
    .catch Ljava/io/IOException; {:try_start_61 .. :try_end_cf} :catch_ec

    :cond_cf
    add-int/lit8 v3, v3, 0x1

    goto :goto_a1

    :catch_d2
    move-exception v0

    :try_start_d3
    const/4 v6, 0x4

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const/4 v6, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_eb
    .catch Ljava/io/IOException; {:try_start_d3 .. :try_end_eb} :catch_ec

    goto :goto_106

    :catch_ec
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const/4 v6, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v6, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    const/4 v6, 0x3

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_106
    :goto_106
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass5.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.quotes_browser$5$1)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

.field final synthetic val$quoteText:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->val$quoteText:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 7

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/quoteCard;

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    const/4 v5, 0x5

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const/4 v5, 0x6

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->val$quoteText:Ljava/lang/String;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$1;

    invoke-direct {v3, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;)V

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$2;

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;)V

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/quoteCard;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;Landroid/view/View$OnLongClickListener;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolder:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const/4 v5, 0x1

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass5.AnonymousClass1.ViewOnClickListenerC00141 (com.imaginstudio.imagetools.pixellab.quotes_browser$5$1$1)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->doInUIThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    const/4 v1, 0x1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->val$quoteText:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->access$200(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Ljava/lang/String;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.quotes_browser.AnonymousClass5.AnonymousClass1.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.quotes_browser$5$1$2)
.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->doInUIThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.intent.action.SEND"

    const/4 v2, 0x7

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x80000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v0, "t*s/xe"

    const-string v0, "text/*"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    const/4 v2, 0x7

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->val$quoteText:Ljava/lang/String;

    const-string v1, "XrEmxt.taiTaerToinnen.dtd"

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    const/4 v2, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    const-string v1, "Share the quote : "

    invoke-static {p1, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    const/4 v2, 0x7

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    const/4 v2, 0x0

    return p1
.end method
