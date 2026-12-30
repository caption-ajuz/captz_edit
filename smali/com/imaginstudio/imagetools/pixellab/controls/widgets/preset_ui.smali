###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui (com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;
.super Landroid/widget/LinearLayout;


# instance fields
.field clickableArea:Landroid/widget/ImageButton;

.field private currHeight:I

.field private currWidth:I

.field imageDisplay:Landroid/widget/ImageView;

.field labelView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->init(IIIZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIIZ)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->init(IIIZ)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    return p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I
    .registers 2

    const/4 v0, 0x3

    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    return p0
.end method


# virtual methods
.method public ForStyle()V
    .registers 5

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    const/4 v3, 0x1

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;

    const/4 v3, 0x7

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x6

    const v0, 0x7f080167

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f080165

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f070174

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x4

    return-void
.end method

.method init(IIIZ)V
    .registers 8

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0a0056

    invoke-static {v0, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f080166

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    const v0, 0x7f080163

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x3

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->clickableArea:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->clickableArea:Landroid/widget/ImageButton;

    const/4 v1, 0x2

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setClickable(Z)V

    const/4 v2, 0x4

    const v0, 0x7f080168

    const/4 v2, 0x6

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x7

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->labelView:Landroid/widget/TextView;

    const v0, 0x7f080167

    if-eqz p1, :cond_59

    if-eqz p2, :cond_59

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x4

    check-cast v1, Landroid/widget/FrameLayout;

    const/4 v2, 0x3

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const/4 v2, 0x4

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_59
    if-lez p3, :cond_61

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    const/4 v2, 0x5

    invoke-virtual {p1, p3, p3, p3, p3}, Landroid/widget/ImageView;->setPadding(IIII)V

    :cond_61
    if-eqz p4, :cond_79

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->getContext()Landroid/content/Context;

    move-result-object p2

    const/4 v2, 0x7

    const p3, 0x7f070172

    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_79
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    const/4 v0, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    const/4 v0, 0x2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    return-void
.end method

.method public setContent(Landroid/graphics/Bitmap;Landroid/view/View$OnClickListener;)V
    .registers 5

    const/4 v1, 0x1

    if-eqz p1, :cond_8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    :cond_8
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->clickableArea:Landroid/widget/ImageButton;

    const/4 v1, 0x6

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setDeleteAction(Ljava/lang/Runnable;)V
    .registers 6

    const v0, 0x7f080164

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x3

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .registers 5

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->labelView:Landroid/widget/TextView;

    const/4 v2, 0x5

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->labelView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setShareAction(Ljava/lang/Runnable;)V
    .registers 6

    const v0, 0x7f080169

    const/4 v3, 0x7

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x5

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v3, 0x1

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setDeleteAction(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

.field final synthetic val$action:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;->val$action:Ljava/lang/Runnable;

    const/4 v0, 0x6

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setShareAction(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

.field final synthetic val$action:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;->val$action:Ljava/lang/Runnable;

    const/4 v0, 0x0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui$3)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;
.super Landroid/graphics/drawable/Drawable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->ForStyle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field bgGrad:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field pnt:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v0, "#b5bb7b"

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->fromHex(Ljava/lang/String;)I

    move-result v0

    const-string v1, "#3a6367"

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->fromHex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    invoke-direct {p1, v2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->bgGrad:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->pnt:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 10

    const-string v7, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->pnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->bgGrad:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I

    move-result v2

    const/4 v7, 0x4

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v7, 0x7

    mul-float v2, v2, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I

    move-result v4

    const/4 v7, 0x4

    int-to-float v4, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I

    move-result v5

    const/4 v7, 0x5

    int-to-float v5, v5

    mul-float v5, v5, v3

    const/4 v3, 0x0

    const/4 v7, 0x4

    invoke-virtual {v1, v3, v2, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(FFFF)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v7, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I

    move-result v0

    const/4 v7, 0x3

    int-to-float v4, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    const/4 v7, 0x5

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;->pnt:Landroid/graphics/Paint;

    const/4 v7, 0x0

    const/4 v2, 0x0

    move-object v1, p1

    move-object v1, p1

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .registers 3

    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    return-void
.end method
