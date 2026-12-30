###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;
.super Landroid/widget/LinearLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;
    }
.end annotation


# instance fields
.field currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

.field currIndex:I

.field private listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 10

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currIndex:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0a005f

    invoke-static {p1, v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v1, p1

    move v4, p2

    invoke-direct/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->toggleNumberView(Z)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const p2, 0x7f080183

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {p2, v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setOnColorNotifyChange(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton$colorChangeNotify;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080185

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$3;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080182

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$4;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080187

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080184

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$6;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f080186

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$7;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    return-object p0
.end method


# virtual methods
.method public getCurrIndex()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currIndex:I

    return v0
.end method

.method public modifyCurrentColor(Ljava/util/ArrayList;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;",
            ">;I)V"
        }
    .end annotation

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currIndex:I

    if-ltz v0, :cond_16

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v0, v1, :cond_16

    const/4 v2, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currIndex:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    :cond_16
    return-void
.end method

.method public modifyCurrentTolerance(Ljava/util/ArrayList;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;",
            ">;I)V"
        }
    .end annotation

    const/4 v2, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currIndex:I

    if-ltz v0, :cond_17

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_17

    const/4 v2, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currIndex:I

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    const/4 v2, 0x0

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    :cond_17
    return-void
.end method

.method public setCurrColor(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->getDisplayColor()I

    move-result v0

    if-eq v0, p1, :cond_d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setDisplayColor(I)V

    :cond_d
    return-void
.end method

.method public setCurrIndex(Ljava/util/ArrayList;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;",
            ">;I)V"
        }
    .end annotation

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currIndex:I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    if-eqz v0, :cond_c

    add-int/lit8 v1, p2, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setNumberToView(I)V

    :cond_c
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_1d

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->setCurrColor(I)V

    :cond_1d
    return-void
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton$colorChangeNotify;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorDisplayChanged(I)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object v0

    const/4 v1, 0x4

    if-eqz v0, :cond_16

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    const/4 v1, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->changedColor(I)V

    :cond_16
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v3, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->getDisplayColor()I

    move-result v1

    const/4 v3, 0x4

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;)V

    invoke-direct {v0, p1, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->show()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass2.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$2$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorSelected(I)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;

    const/4 v1, 0x4

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->currColor:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    const/4 v1, 0x0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setDisplayColor(I)V

    const/4 v1, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$3)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    if-eqz p1, :cond_14

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    const/4 v0, 0x2

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->pickColor()V

    :cond_14
    const/4 v0, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$4)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    const/4 v0, 0x3

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    const/4 v0, 0x0

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->requestAdd()V

    :cond_15
    const/4 v0, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$5)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    if-eqz p1, :cond_13

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->requestRemove()V

    :cond_13
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$6)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    const/4 v0, 0x3

    if-eqz p1, :cond_16

    const/4 v0, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    const/4 v0, 0x7

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->requestNext()V

    :cond_16
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.AnonymousClass7 (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$7)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    if-eqz p1, :cond_14

    const/4 v0, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->requestPrev()V

    :cond_14
    const/4 v0, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.OnRemoveColorToolsAction (com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools$OnRemoveColorToolsAction)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnRemoveColorToolsAction"
.end annotation


# virtual methods
.method public abstract changedColor(I)V
.end method

.method public abstract pickColor()V
.end method

.method public abstract requestAdd()V
.end method

.method public abstract requestNext()V
.end method

.method public abstract requestPrev()V
.end method

.method public abstract requestRemove()V
.end method
