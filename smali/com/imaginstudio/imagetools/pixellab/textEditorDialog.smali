###### Class com.imaginstudio.imagetools.pixellab.textEditorDialog (com.imaginstudio.imagetools.pixellab.textEditorDialog)
.class public Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;
    }
.end annotation


# instance fields
.field editArea:Landroid/widget/EditText;

.field private final onTextChangedL:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;

.field up:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->up:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->onTextChangedL:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const p3, 0x7f0a0071

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->setView(Landroid/view/View;)V

    const p3, 0x7f080208

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/EditText;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/16 v0, 0xf

    invoke-virtual {p3, v0, v0, v0, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p3, p2}, Landroid/widget/EditText;->append(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$1;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    const p2, 0x7f080005

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    const p3, 0x7f080003

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/Button;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f080004

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    const v0, 0x7f080006

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$4;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V

    invoke-virtual {p2, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V

    invoke-virtual {p3, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setFocusable(Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    :try_start_87
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/4 p3, 0x2

    invoke-virtual {p1, p2, p3}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_99
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_99} :catch_99

    :catch_99
    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->onTextChangedL:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;

    return-object p0
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 5

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x3

    float-to-int p1, p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    const/4 v1, 0x5

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v1, 0x3

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    const/4 v1, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textEditorDialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.textEditorDialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    if-eqz p2, :cond_e

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 p2, 0x5

    invoke-virtual {p1, p2}, Landroid/view/Window;->setSoftInputMode(I)V

    :cond_e
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textEditorDialog.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.textEditorDialog$2)
.class Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/4 v1, 0x4

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    const/4 v1, 0x5

    if-nez p1, :cond_2e

    const/4 v1, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    const/4 v1, 0x5

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;->onTextDone(Ljava/lang/String;)V

    :cond_2e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textEditorDialog.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.textEditorDialog$3)
.class Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-boolean p1, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->up:Z

    if-eqz p1, :cond_37

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/4 v2, 0x7

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->up:Z

    goto :goto_66

    :cond_37
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getSelectionStart()I

    move-result p1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/4 v2, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    const/4 v2, 0x5

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSelection(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->up:Z

    :goto_66
    const/4 v2, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textEditorDialog.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.textEditorDialog$4)
.class Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    const/4 v1, 0x2

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    const/4 v0, 0x0

    const/4 v1, 0x7

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->up:Z

    const/4 v1, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textEditorDialog.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.textEditorDialog$5)
.class Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textEditorDialog.onTextChangedListener (com.imaginstudio.imagetools.pixellab.textEditorDialog$onTextChangedListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "onTextChangedListener"
.end annotation


# virtual methods
.method public abstract onTextDone(Ljava/lang/String;)V
.end method
