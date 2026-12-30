###### Class com.imaginstudio.imagetools.pixellab.ContactDialog (com.imaginstudio.imagetools.pixellab.ContactDialog)
.class public Lcom/imaginstudio/imagetools/pixellab/ContactDialog;
.super Landroid/app/AlertDialog;


# instance fields
.field private editArea:Landroid/widget/EditText;

.field info:Ljava/lang/String;

.field type:Landroid/widget/Spinner;

.field v:Landroid/view/View;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const-string p1, ""

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->info:Ljava/lang/String;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->info:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0a0026

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->setView(Landroid/view/View;)V

    const p2, 0x7f08009d

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f08009b

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f08009e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->type:Landroid/widget/Spinner;

    const/4 p2, 0x3

    new-array p2, p2, [Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c00e4

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p2, v1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0c00e7

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p2, v1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f0c00e9

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    aput-object v0, p2, v2

    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x1090008

    invoke-direct {v0, v3, v4, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->type:Landroid/widget/Spinner;

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const p2, 0x7f08009c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    const/16 p2, 0xf

    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$3;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setFocusable(Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    :try_start_a5
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p1, p2, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_b6
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_b6} :catch_b6

    :catch_b6
    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)Ljava/lang/String;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->sendMessage()V

    const/4 v0, 0x0

    return-void
.end method

.method private composeEmail([Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const/4 v2, 0x1

    const-string v1, "android.intent.action.SENDTO"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "iasmtl:"

    const-string v1, "mailto:"

    const/4 v2, 0x3

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.EMAIL"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const-string p1, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance p1, Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "bdkm a(cee"

    const-string p2, "Feedback ("

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") : \n-"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getMessage()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    const-string p2, "cvneo /dntno n e:o/e rv)/o (f//enin/mD"

    const-string p2, "\n\n\n\nDevice info (don\'t remove) : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->info:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.extra.TEXT"

    const/4 v2, 0x3

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v2, 0x4

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/4 v2, 0x2

    invoke-virtual {v0, p1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_70

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_8a

    :cond_70
    const/4 v2, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p2

    const/4 v2, 0x4

    const v0, 0x7f0c011c

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x6

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_8a
    return-void
.end method

.method private getMessage()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v1, 0x3

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    const/4 v1, 0x3

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    goto :goto_1b

    :cond_16
    const/4 v1, 0x7

    const-string v0, ""

    const-string v0, ""

    :goto_1b
    const/4 v1, 0x4

    return-object v0
.end method

.method private sendMessage()V
    .registers 6

    const/4 v4, 0x3

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_3
    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "socigbaium.ptanisdmgo@am.il"

    const-string v2, "imaginstudio.apps@gmail.com"

    aput-object v2, v0, v1

    const-string v2, "Feedback For PixelLab 1.9"

    invoke-direct {p0, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->composeEmail([Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_10} :catch_11

    goto :goto_29

    :catch_11
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v4, 0x1

    const v3, 0x7f0c00c9

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_29
    const/4 v4, 0x5

    return-void
.end method


# virtual methods
.method getType()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->type:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    if-eqz v0, :cond_1b

    const/4 v2, 0x1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_17

    const/4 v1, 0x2

    if-eq v0, v1, :cond_14

    const-string v0, "meesgat"

    const-string v0, "message"

    goto :goto_1d

    :cond_14
    const-string v0, "question"

    goto :goto_1d

    :cond_17
    const-string v0, "idea"

    const/4 v2, 0x1

    goto :goto_1d

    :cond_1b
    const-string v0, "bug"

    :goto_1d
    const/4 v2, 0x7

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ContactDialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.ContactDialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ContactDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v2, 0x0

    const/16 v0, 0xf

    if-le p1, v0, :cond_1e

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->access$100(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V

    const/4 v2, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->dismiss()V

    const/4 v2, 0x1

    goto :goto_31

    :cond_1e
    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    const/4 v2, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "Message below required length !"

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    const/4 v2, 0x5

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_31
    const/4 v2, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ContactDialog.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.ContactDialog$2)
.class Lcom/imaginstudio/imagetools/pixellab/ContactDialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ContactDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->dismiss()V

    const/4 v0, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ContactDialog.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.ContactDialog$3)
.class Lcom/imaginstudio/imagetools/pixellab/ContactDialog$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ContactDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    if-eqz p2, :cond_f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x3

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_f
    const/4 v0, 0x4

    return-void
.end method
