###### Class com.imaginstudio.imagetools.pixellab.export_image_dialog (com.imaginstudio.imagetools.pixellab.export_image_dialog)
.class public Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;
.super Landroid/support/v7/app/AlertDialog;


# instance fields
.field customDims:Landroid/widget/LinearLayout;

.field dialogLayout:Landroid/view/View;

.field format:Landroid/widget/Spinner;

.field public gallerySaveButton:Landroid/widget/Button;

.field public heightVal:Landroid/widget/EditText;

.field quality:Landroid/widget/Spinner;

.field public shareButton:Landroid/widget/Button;

.field public widthVal:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;IIZIIZ)V
    .registers 14

    invoke-direct {p0, p1}, Landroid/support/v7/app/AlertDialog;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0a0060

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setView(Landroid/view/View;IIII)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0800c1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f08027c

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0800fc

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0800e7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->format:Landroid/widget/Spinner;

    const/4 p1, 0x1

    if-eqz p7, :cond_57

    iget-object p7, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->format:Landroid/widget/Spinner;

    invoke-virtual {p7, p1}, Landroid/widget/Spinner;->setSelection(I)V

    :cond_57
    iget-object p7, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f080176

    invoke-virtual {p7, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p7

    check-cast p7, Landroid/widget/Spinner;

    iput-object p7, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->quality:Landroid/widget/Spinner;

    iget-object p7, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->quality:Landroid/widget/Spinner;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;

    invoke-direct {v0, p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;II)V

    invoke-virtual {p7, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    if-nez p4, :cond_76

    sget p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V

    goto :goto_84

    :cond_76
    invoke-direct {p0, p5, p6}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setDims(II)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->quality:Landroid/widget/Spinner;

    invoke-virtual {p2, p1}, Landroid/widget/Spinner;->setSelection(I)V

    :goto_84
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const p2, 0x7f08018e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->gallerySaveButton:Landroid/widget/Button;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const p2, 0x7f08018d

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->shareButton:Landroid/widget/Button;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V

    return-void
.end method

.method private applyRes(III)V
    .registers 7

    const-string v0, ""

    if-lt p2, p3, :cond_3c

    const/4 v2, 0x5

    int-to-float p3, p3

    const/4 v2, 0x6

    int-to-float v1, p1

    int-to-float p2, p2

    div-float/2addr v1, p2

    mul-float p3, p3, v1

    float-to-int p2, p3

    const/4 v2, 0x5

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    const/4 v2, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x7

    invoke-virtual {p3, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x7

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x5

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_72

    :cond_3c
    int-to-float p2, p2

    int-to-float v1, p1

    int-to-float p3, p3

    const/4 v2, 0x7

    div-float/2addr v1, p3

    const/4 v2, 0x6

    mul-float p2, p2, v1

    float-to-int p2, p2

    const/4 v2, 0x5

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    const/4 v2, 0x7

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x7

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :goto_72
    return-void
.end method

.method private setDims(II)V
    .registers 7

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x4

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public getSelectedFormat()Landroid/graphics/Bitmap$CompressFormat;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->format:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    const/4 v2, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x6

    if-ne v0, v1, :cond_e

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    goto :goto_11

    :cond_e
    const/4 v2, 0x3

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    :goto_11
    const/4 v2, 0x1

    return-object v0
.end method

.method public onStart()V
    .registers 5

    const/4 v3, 0x0

    invoke-super {p0}, Landroid/support/v7/app/AlertDialog;->onStart()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v3, 0x4

    const/4 v1, -0x1

    const/4 v3, 0x1

    const/4 v2, -0x2

    const/4 v3, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v3, 0x5

    const/16 v1, 0x400

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    :cond_21
    return-void
.end method

.method public setOnGalleryButtonClicked(Landroid/view/View$OnClickListener;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->gallerySaveButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnShareButtonClicked(Landroid/view/View$OnClickListener;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->shareButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnSocialMediaShare(Landroid/view/View$OnClickListener;)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0801bc

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x5

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    :goto_d
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/4 v4, 0x7

    if-gt v1, v2, :cond_25

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v3, v2, Landroid/widget/ImageButton;

    if-eqz v3, :cond_20

    const/4 v4, 0x4

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_20
    const/4 v4, 0x3

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x0

    goto :goto_d

    :cond_25
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.export_image_dialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.export_image_dialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;
.super Lcom/google/android/gms/ads/AdListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;-><init>(Landroid/content/Context;IIZIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-direct {p0}, Lcom/google/android/gms/ads/AdListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdLoaded()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-super {p0}, Lcom/google/android/gms/ads/AdListener;->onAdLoaded()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f08004a

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.export_image_dialog.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.export_image_dialog$2)
.class Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;-><init>(Landroid/content/Context;IIZIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

.field final synthetic val$aspectX:I

.field final synthetic val$aspectY:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;II)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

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

    const/16 p1, 0x8

    packed-switch p3, :pswitch_data_94

    goto/16 :goto_92

    :pswitch_9
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_ULTRA:I

    const/4 v0, 0x7

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_92

    :pswitch_1d
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_VERY_HIGH:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    const/4 v0, 0x5

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v0, 0x7

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x4

    goto :goto_92

    :pswitch_33
    const/4 v0, 0x6

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_HIGH:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    const/4 v0, 0x4

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_92

    :pswitch_48
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    const/4 v0, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_92

    :pswitch_5c
    const/4 v0, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v0, 0x3

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_LOW:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    const/4 v0, 0x5

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_92

    :pswitch_72
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    const/4 v0, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_92

    :pswitch_7c
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    const/4 v0, 0x5

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    const/4 v0, 0x5

    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    const/4 v0, 0x6

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v0, 0x3

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_92
    const/4 v0, 0x3

    return-void

    :pswitch_data_94
    .packed-switch 0x0
        :pswitch_7c
        :pswitch_72
        :pswitch_5c
        :pswitch_48
        :pswitch_33
        :pswitch_1d
        :pswitch_9
    .end packed-switch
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
