###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui (com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;
.super Landroid/widget/LinearLayout;


# instance fields
.field minus:Landroid/widget/ImageButton;

.field plus:Landroid/widget/ImageButton;

.field seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

.field private step:I


# direct methods
.method public constructor <init>(Landroid/content/Context;III)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->step:I

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->init()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMax(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMin(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {p1, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->step:I

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)I
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->step:I

    const/4 v0, 0x3

    return p0
.end method

.method private init()V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x7

    const v1, 0x7f0a0066

    invoke-static {v0, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f080275

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->plus:Landroid/widget/ImageButton;

    const v0, 0x7f080274

    const/4 v2, 0x7

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->minus:Landroid/widget/ImageButton;

    const v0, 0x7f0801a5

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->plus:Landroid/widget/ImageButton;

    const/4 v2, 0x0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->minus:Landroid/widget/ImageButton;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->plus:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->minus:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$2;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->toggleBubble(Ljava/lang/Boolean;)V

    return-void
.end method


# virtual methods
.method public getBarValue()I
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    const/4 v1, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getProgress()I

    move-result v0

    return v0
.end method

.method public getMax()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getMax()I

    move-result v0

    const/4 v1, 0x2

    return v0
.end method

.method public getMin()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getMin()I

    move-result v0

    const/4 v1, 0x5

    return v0
.end method

.method public setBarMax(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMax(I)V

    return-void
.end method

.method public setBarMin(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMax(I)V

    return-void
.end method

.method public setBarValue(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    const/4 v1, 0x4

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(I)V

    return-void
.end method

.method public setNotifyButtonAsStopTrack(Z)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    const/4 v1, 0x5

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setNotifyButtonAsStopTrack(Z)V

    return-void
.end method

.method public setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V
    .registers 4

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    const/4 v1, 0x2

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setOnProgressChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    const/4 v1, 0x1

    return-void
.end method

.method public setStep(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->step:I

    return-void
.end method

.method public setValueFromUser(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgressAsIfTheUserHadDoneSo(I)V

    return-void
.end method

.method public toggleBubble(Ljava/lang/Boolean;)V
    .registers 4

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    const/4 v1, 0x4

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setBubbleEnabled(Z)V

    return-void
.end method

.method toggleStepControls(Z)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->plus:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    const/16 v2, 0x8

    const/4 v4, 0x4

    if-eqz p1, :cond_b

    const/4 v3, 0x0

    const/4 v4, 0x1

    goto :goto_d

    :cond_b
    const/16 v3, 0x8

    :goto_d
    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->minus:Landroid/widget/ImageButton;

    if-eqz p1, :cond_15

    goto :goto_17

    :cond_15
    const/16 v1, 0x8

    :goto_17
    const/4 v4, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v2, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getProgress()I

    move-result v0

    const/4 v2, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)I

    move-result v1

    const/4 v2, 0x6

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgressAsIfTheUserHadDoneSo(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getProgress()I

    move-result v0

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgressAsIfTheUserHadDoneSo(I)V

    return-void
.end method
