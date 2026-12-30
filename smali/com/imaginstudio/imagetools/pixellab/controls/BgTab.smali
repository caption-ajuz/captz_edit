###### Class com.imaginstudio.imagetools.pixellab.controls.BgTab (com.imaginstudio.imagetools.pixellab.controls.BgTab)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;
.super Landroid/support/v4/app/Fragment;


# instance fields
.field v:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method addClickListenersTo(Landroid/view/ViewGroup;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    :goto_3
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_20

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v3, 0x2

    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v2, :cond_1c

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_1c
    const/4 v3, 0x4

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_20
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    const/4 v1, 0x4

    const p3, 0x7f0a002e

    const/4 v0, 0x6

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->v:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->v:Landroid/view/View;

    const/4 v1, 0x0

    const p2, 0x7f080075

    const/4 v1, 0x3

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x2

    check-cast p1, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->v:Landroid/view/View;

    return-object p1
.end method

.method public toggleCropButton(Z)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->v:Landroid/view/View;

    if-eqz v0, :cond_16

    const/4 v2, 0x5

    const v1, 0x7f080222

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    const/4 v2, 0x7

    if-eqz v0, :cond_16

    const/4 v2, 0x2

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setClickEnabled(Z)V

    :cond_16
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.BgTab.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.BgTab$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->addClickListenersTo(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

.field final synthetic val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const/4 v2, 0x7

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    const/4 v2, 0x6

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->actionDo:I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method
