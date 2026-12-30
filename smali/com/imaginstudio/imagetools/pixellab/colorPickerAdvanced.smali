###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced)
.class public Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;
    }
.end annotation


# instance fields
.field acceptHex:Landroid/widget/ImageButton;

.field bValue:Landroid/widget/EditText;

.field currBlueVal:I

.field currGreenVal:I

.field currRedVal:I

.field dialogLayout:Landroid/view/View;

.field gValue:Landroid/widget/EditText;

.field hexValue:Landroid/widget/EditText;

.field justifiedEdit:Z

.field newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

.field private onClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private final onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

.field rValue:Landroid/widget/EditText;


# direct methods
.method protected constructor <init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
    .registers 12

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p3

    const v1, 0x7f0a0023

    const/4 v2, 0x0

    invoke-virtual {p3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setView(Landroid/view/View;)V

    const p3, 0x104000a

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v2, -0x1

    invoke-virtual {p0, v2, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/high16 p3, 0x1040000

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, -0x2

    invoke-virtual {p0, v1, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f080180

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->rValue:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0800e8

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->gValue:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f08005b

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0800fd

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f08000d

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->rValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->gValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f080099

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dpToPixels(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dpToPixels(I)I

    move-result v1

    invoke-direct {p3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dpToPixels(I)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/16 v1, 0x11

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v1

    move v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {p1, v1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setRGBFields(I)V

    invoke-direct {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)I
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getCurrentColor()I

    move-result p0

    const/4 v0, 0x2

    return p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;I)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;
    .registers 2

    const/4 v0, 0x1

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

    const/4 v0, 0x3

    return-object p0
.end method

.method private getCurrentColor()I
    .registers 5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    const/4 v3, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    return v0
.end method

.method private updateHexField(I)V
    .registers 7

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    :try_start_3
    const/4 v4, 0x3

    const-string v1, "0%X6"

    const-string v1, "%06X"

    const/4 v4, 0x6

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x6

    const/4 v2, 0x0

    const v3, 0xffffff

    and-int/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v2

    const/4 v4, 0x3

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1c} :catch_1d

    goto :goto_1f

    :catch_1d
    const/4 p1, 0x4

    const/4 p1, 0x0

    :goto_1f
    if-eqz p1, :cond_37

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    const/4 v4, 0x6

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v4, 0x2

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    const/4 v4, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_37
    const/4 v4, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    const/4 v4, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setDisplayColor(I)V

    return-void
.end method


# virtual methods
.method commitEditTextValue(Landroid/widget/EditText;)I
    .registers 7

    const/4 v4, 0x6

    const/4 v0, 0x0

    if-eqz p1, :cond_49

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-nez v1, :cond_b

    goto :goto_49

    :cond_b
    const/4 v1, 0x1

    :try_start_c
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_19} :catch_1b

    const/4 v4, 0x3

    goto :goto_1f

    :catch_1b
    const/4 v1, 0x1

    const/4 v1, 0x0

    const/4 v4, 0x5

    const/4 v2, 0x0

    :goto_1f
    const/4 v4, 0x0

    const/16 v3, 0xff

    if-eqz v1, :cond_29

    if-ltz v2, :cond_29

    const/4 v4, 0x7

    if-le v2, v3, :cond_48

    :cond_29
    const/4 v4, 0x0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    const/4 v4, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_48
    return v2

    :cond_49
    :goto_49
    return v0
.end method

.method dpToPixels(I)I
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const/4 v2, 0x5

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x5

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x5

    float-to-int p1, p1

    return p1
.end method

.method setRGBFields(I)V
    .registers 4

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    const/4 v1, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    const/4 v1, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->gValue:Landroid/widget/EditText;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    const/4 v1, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->rValue:Landroid/widget/EditText;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method updateHexField()V
    .registers 3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getCurrentColor()I

    move-result v0

    const/4 v1, 0x3

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField(I)V

    const/4 v1, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced$1)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    const/4 v1, 0x0

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->rValue:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->commitEditTextValue(Landroid/widget/EditText;)I

    move-result p1

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    if-eq v0, p1, :cond_1a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField()V

    :cond_1a
    const/4 v1, 0x0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced$2)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->gValue:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->commitEditTextValue(Landroid/widget/EditText;)I

    move-result p1

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    if-eq v0, p1, :cond_1a

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField()V

    :cond_1a
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x6

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced$3)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->commitEditTextValue(Landroid/widget/EditText;)I

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    if-eq v0, p1, :cond_17

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField()V

    :cond_17
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x4

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced$4)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 6

    const/4 v0, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    const/4 v0, 0x0

    iget-boolean p1, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    const/4 p2, 0x0

    if-nez p1, :cond_11

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setVisibility(I)V

    goto :goto_15

    :cond_11
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iput-boolean p2, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    :goto_15
    const/4 v0, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced$5)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string p1, "#"

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    const/4 v3, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    const/4 v3, 0x2

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_12
    const/4 v3, 0x4

    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x4

    if-nez v1, :cond_2b

    const/4 v3, 0x5

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v3, 0x7

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2b
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1
    :try_end_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_2f} :catch_30

    goto :goto_4a

    :catch_30
    const/4 v3, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)I

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x5

    const v1, 0x7f0c0109

    const/4 v3, 0x2

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_4a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setRGBFields(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    const/4 v3, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$100(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced$6)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, -0x2

    if-eq p2, v0, :cond_1d

    const/4 p1, -0x1

    if-eq p2, p1, :cond_9

    goto :goto_20

    :cond_9
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)I

    move-result p1

    const/4 v1, 0x5

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    const/4 v1, 0x6

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$200(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

    move-result-object p2

    const/4 v1, 0x0

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;->colorPicked(I)V

    const/4 v1, 0x2

    goto :goto_20

    :cond_1d
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :goto_20
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerAdvanced.ColorPickedListener (com.imaginstudio.imagetools.pixellab.colorPickerAdvanced$ColorPickedListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "ColorPickedListener"
.end annotation


# virtual methods
.method public abstract colorPicked(I)V
.end method
