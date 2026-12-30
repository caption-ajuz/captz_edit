###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog (com.imaginstudio.imagetools.pixellab.colorPickerDialog)
.class public Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;
    }
.end annotation


# instance fields
.field private colorPickerView:Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

.field dialogLayout:Landroid/view/View;

.field private onClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private final onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
    .registers 13

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p3

    const v0, 0x7f0a0024

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x104000a

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/high16 p3, 0x1040000

    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, -0x2

    invoke-virtual {p0, v0, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->setView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f080098

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->colorPickerView:Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->colorPickerView:Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setColor(II)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f080093

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0x28

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dpToPixels(I)I

    move-result v1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dpToPixels(I)I

    move-result v0

    invoke-direct {p3, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dpToPixels(I)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v1

    move v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f080096

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v8, p1

    check-cast v8, Landroid/widget/TextView;

    invoke-direct {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->describeColor(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v8, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f08018c

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    const/4 p1, 0x1

    invoke-virtual {v4, p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->initialize(II)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V

    invoke-virtual {v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColorListener(Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f080273

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    const/4 p1, 0x2

    invoke-virtual {v5, p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->initialize(II)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$2;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V

    invoke-virtual {v5, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColorListener(Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f08004f

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    invoke-virtual {v6, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->initialize(II)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$3;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V

    invoke-virtual {v6, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColorListener(Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p2, 0x7f080160

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->colorPickerView:Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;

    move-object v2, p2

    move-object v3, p0

    move-object v7, v1

    invoke-direct/range {v2 .. v8}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;Landroid/widget/TextView;)V

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setOnColorChangedListener(Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const p2, 0x7f080095

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->colorPickerView:Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    const/4 v0, 0x6

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;I)Ljava/lang/String;
    .registers 3

    const/4 v0, 0x3

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->describeColor(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;

    const/4 v0, 0x0

    return-object p0
.end method

.method private describeColor(I)Ljava/lang/String;
    .registers 9

    const-string v0, ","

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#%06X"

    const/4 v6, 0x6

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    const/4 v6, 0x2

    const v5, 0xffffff

    and-int/2addr v5, p1

    const/4 v6, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x3

    aput-object v5, v3, v4

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v6, 0x7

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x7

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_59} :catch_5b

    const/4 v6, 0x3

    goto :goto_5d

    :catch_5b
    const-string p1, "error"

    :goto_5d
    return-object p1
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x3

    float-to-int p1, p1

    const/4 v2, 0x5

    return p1
.end method

.method public onStart()V
    .registers 4

    const/4 v2, 0x4

    invoke-super {p0}, Landroid/app/AlertDialog;->onStart()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x7

    if-eqz v0, :cond_1f

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x6

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x4

    const/16 v1, 0x400

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    :cond_1f
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorChanged(F)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setSaturation(F)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$2)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorChanged(F)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    const/4 v1, 0x4

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setValue(F)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$3)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorChanged(F)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    const/4 v2, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v0

    const/4 v2, 0x5

    const/high16 v1, 0x437f0000    # 255.0f

    const/4 v2, 0x5

    mul-float p1, p1, v1

    const/4 v2, 0x2

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setAlphaVal(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$4)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    const/4 v2, 0x7

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;)V

    const/4 v2, 0x5

    invoke-direct {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;->show()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass4.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$4$1)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorPicked(I)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setColor(II)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$5)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ColorPicker$ColorChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

.field final synthetic val$alphaControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

.field final synthetic val$newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

.field final synthetic val$saturationControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

.field final synthetic val$textInfo:Landroid/widget/TextView;

.field final synthetic val$valueControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;Landroid/widget/TextView;)V
    .registers 7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$saturationControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$valueControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$alphaControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$textInfo:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorChange()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v0

    const/4 v4, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColor()I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$saturationControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    const/4 v4, 0x2

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v2

    const/4 v4, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getAlphaVal()I

    move-result v2

    const/4 v4, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    const/4 v4, 0x6

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColorHSV()[F

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColor(I[F)V

    const/4 v4, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$valueControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getAlphaVal()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColorHSV()[F

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColor(I[F)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$alphaControl:Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getAlphaVal()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v3

    const/4 v4, 0x3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColorHSV()[F

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider;->setColor(I[F)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setDisplayColor(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->val$textInfo:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    const/4 v4, 0x6

    invoke-static {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$100(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v4, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$6)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColor()I

    move-result v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;)V

    invoke-direct {p1, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->show()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass6.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$6$1)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorPicked(I)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setColor(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.AnonymousClass7 (com.imaginstudio.imagetools.pixellab.colorPickerDialog$7)
.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, -0x2

    if-eq p2, v0, :cond_1f

    const/4 p1, -0x7

    const/4 p1, -0x1

    if-eq p2, p1, :cond_a

    goto :goto_22

    :cond_a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColor()I

    move-result p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$200(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;->onColorSelected(I)V

    const/4 v1, 0x6

    goto :goto_22

    :cond_1f
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    :goto_22
    const/4 v1, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.colorPickerDialog.OnColorSelectedListener (com.imaginstudio.imagetools.pixellab.colorPickerDialog$OnColorSelectedListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnColorSelectedListener"
.end annotation


# virtual methods
.method public abstract onColorSelected(I)V
.end method
