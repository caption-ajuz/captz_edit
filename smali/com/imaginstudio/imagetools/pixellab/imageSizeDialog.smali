###### Class com.imaginstudio.imagetools.pixellab.imageSizeDialog (com.imaginstudio.imagetools.pixellab.imageSizeDialog)
.class public Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;
    }
.end annotation


# instance fields
.field aspectX:I

.field aspectY:I

.field currHeight:I

.field currWidth:I

.field dialogLayout:Landroid/view/View;

.field private final edit_image_height:Landroid/widget/EditText;

.field private final edit_image_width:Landroid/widget/EditText;

.field keepCropSwitch:Landroid/support/v7/widget/SwitchCompat;

.field listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

.field private onClickListener:Landroid/content/DialogInterface$OnClickListener;

.field preset_spinner:Landroid/widget/Spinner;

.field private final text_aspect_info:Landroid/widget/TextView;


# direct methods
.method protected constructor <init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;)V
    .registers 9

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    const/4 v1, 0x1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0a003b

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setView(Landroid/view/View;)V

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    const p5, 0x104000a

    invoke-virtual {p1, p5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, p5, v0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/high16 p5, 0x1040000

    invoke-virtual {p1, p5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, -0x2

    invoke-virtual {p0, v0, p1, p5}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p5, 0x7f080052

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->preset_spinner:Landroid/widget/Spinner;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p5, 0x7f08010f

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->text_aspect_info:Landroid/widget/TextView;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p5, 0x7f080111

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p5, 0x7f080110

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateAspect()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateTextFieldsVal()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->preset_spinner:Landroid/widget/Spinner;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$1;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    invoke-virtual {p1, p3}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f08011d

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/SwitchCompat;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->keepCropSwitch:Landroid/support/v7/widget/SwitchCompat;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f08011e

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_bd

    const/4 p2, 0x0

    goto :goto_bf

    :cond_bd
    const/16 p2, 0x8

    :goto_bf
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;I)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->applyPreset(I)V

    const/4 v0, 0x5

    return-void
.end method

.method private applyPreset(I)V
    .registers 6

    const/4 v3, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    const/4 v3, 0x5

    const/16 v2, 0x400

    const/4 v3, 0x3

    packed-switch p1, :pswitch_data_3e

    const/4 v3, 0x7

    goto :goto_2f

    :pswitch_e
    const/16 v0, 0x5dc

    const/4 v3, 0x0

    const/16 v1, 0x1f4

    goto :goto_2f

    :pswitch_14
    const/16 v0, 0x848

    const/16 v1, 0x4a8

    goto :goto_2f

    :pswitch_19
    const/16 v0, 0x3d5

    const/16 v1, 0x16b

    goto :goto_2f

    :pswitch_1e
    const/16 v0, 0x500

    const/4 v3, 0x6

    const/16 v1, 0x2d0

    goto :goto_2f

    :pswitch_24
    const/4 v3, 0x6

    const/16 v0, 0xa00

    const/16 v1, 0x5a0

    goto :goto_2f

    :pswitch_2a
    const/4 v3, 0x7

    const/16 v0, 0x400

    const/16 v1, 0x400

    :goto_2f
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    if-ne v0, p1, :cond_39

    const/4 v3, 0x4

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    const/4 v3, 0x6

    if-eq v1, p1, :cond_3c

    :cond_39
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setSize(II)V

    :cond_3c
    return-void

    nop

    :pswitch_data_3e
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_2a
        :pswitch_24
        :pswitch_1e
        :pswitch_19
        :pswitch_14
        :pswitch_e
    .end packed-switch
.end method

.method public static asFraction(JJ)[I
    .registers 8

    const/4 v3, 0x4

    invoke-static {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->gcm(JJ)J

    move-result-wide v0

    const/4 v2, 0x2

    const/4 v3, 0x6

    new-array v2, v2, [I

    div-long/2addr p0, v0

    long-to-int p1, p0

    const/4 p0, 0x0

    aput p1, v2, p0

    div-long/2addr p2, v0

    const/4 v3, 0x3

    long-to-int p0, p2

    const/4 v3, 0x5

    const/4 p1, 0x1

    const/4 v3, 0x1

    aput p0, v2, p1

    return-object v2
.end method

.method public static gcm(JJ)J
    .registers 8

    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-nez v2, :cond_7

    goto :goto_e

    :cond_7
    const/4 v3, 0x0

    rem-long/2addr p0, p2

    const/4 v3, 0x6

    invoke-static {p2, p3, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->gcm(JJ)J

    move-result-wide p0

    :goto_e
    const/4 v3, 0x6

    return-wide p0
.end method


# virtual methods
.method commitValue(Landroid/text/Editable;)I
    .registers 4

    const/16 v0, 0x64

    if-nez p1, :cond_5

    return v0

    :cond_5
    :try_start_5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_e} :catch_e

    :catch_e
    const/4 v1, 0x0

    const/4 p1, 0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    :try_start_0
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x4

    const/16 v1, 0x400

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_d

    const/4 v2, 0x1

    goto :goto_12

    :catch_d
    move-exception v0

    const/4 v2, 0x5

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_12
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 v2, 0x6

    return-void
.end method

.method setSize(II)V
    .registers 5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    const/4 v1, 0x6

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    const/4 v1, 0x2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    const/4 v1, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    const/4 v1, 0x3

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateAspect()V

    return-void
.end method

.method updateAspect()V
    .registers 6

    const/4 v4, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    const/4 v4, 0x7

    int-to-long v0, v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    int-to-long v2, v2

    const/4 v4, 0x4

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->asFraction(JJ)[I

    move-result-object v0

    const/4 v4, 0x2

    const/4 v1, 0x0

    aget v1, v0, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    const/4 v4, 0x5

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->text_aspect_info:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x0

    return-void
.end method

.method updateTextFieldsVal()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    const/4 v2, 0x5

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    const/4 v2, 0x2

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    const/4 v2, 0x5

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.imageSizeDialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.imageSizeDialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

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

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-static {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;I)V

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

###### Class com.imaginstudio.imagetools.pixellab.imageSizeDialog.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.imageSizeDialog$2)
.class Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->commitValue(Landroid/text/Editable;)I

    move-result p1

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateAspect()V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.imageSizeDialog.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.imageSizeDialog$3)
.class Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->commitValue(Landroid/text/Editable;)I

    move-result p1

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateAspect()V

    const/4 v1, 0x2

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x4

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.imageSizeDialog.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.imageSizeDialog$4)
.class Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, -0x2

    if-eq p2, v0, :cond_2c

    const/4 v2, 0x7

    const/4 p1, -0x1

    if-eq p2, p1, :cond_a

    goto :goto_2f

    :cond_a
    const/4 v2, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    const/4 v2, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    if-eqz p1, :cond_2f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    const/4 v2, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget p2, p2, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->keepCropSwitch:Landroid/support/v7/widget/SwitchCompat;

    invoke-virtual {v1}, Landroid/support/v7/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-interface {p1, p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;->onSizePicked(IIZ)V

    goto :goto_2f

    :cond_2c
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :cond_2f
    :goto_2f
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.imageSizeDialog.imageSizeListener (com.imaginstudio.imagetools.pixellab.imageSizeDialog$imageSizeListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "imageSizeListener"
.end annotation


# virtual methods
.method public abstract onSizePicked(IIZ)V
.end method
