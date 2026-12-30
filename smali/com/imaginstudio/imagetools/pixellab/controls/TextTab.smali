###### Class com.imaginstudio.imagetools.pixellab.controls.TextTab (com.imaginstudio.imagetools.pixellab.controls.TextTab)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;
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
    const/4 v3, 0x1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v3, 0x3

    if-ge v0, v1, :cond_24

    const/4 v3, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v2, :cond_21

    const/4 v3, 0x1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    const/4 v3, 0x1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_21
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_24
    return-void
.end method

.method public getTextStylesButtonRegion()Landroid/graphics/Rect;
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const v1, 0x7f08026c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v5, 0x0

    if-eqz v0, :cond_2f

    const/4 v1, 0x2

    new-array v1, v1, [I

    fill-array-data v1, :array_32

    invoke-virtual {v0, v1}, Landroid/view/View;->getLocationInWindow([I)V

    new-instance v2, Landroid/graphics/Rect;

    const/4 v5, 0x3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    const/4 v5, 0x6

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    const/4 v4, 0x0

    invoke-direct {v2, v4, v4, v3, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    aget v0, v1, v4

    const/4 v5, 0x6

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    return-object v2

    :cond_2f
    const/4 v0, 0x0

    return-object v0

    nop

    :array_32
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    const/4 p3, 0x0

    const v0, 0x7f0a0034

    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const p2, 0x7f08020b

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const v0, 0x7f080209

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    const/4 v1, 0x7

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v1, 0x0

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 p2, -0x1

    const/4 v1, 0x6

    if-eq p1, p2, :cond_38

    const/4 p3, 0x1

    :cond_38
    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->togglePanels(Z)V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    return-object p1
.end method

.method public togglePanels(Z)V
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    if-eqz v0, :cond_30

    const v1, 0x7f08020b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const v2, 0x7f080209

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    const/4 v5, 0x6

    const/16 v3, 0x8

    if-nez p1, :cond_21

    const/4 v5, 0x3

    const/4 v4, 0x0

    goto :goto_23

    :cond_21
    const/16 v4, 0x8

    :goto_23
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    if-eqz p1, :cond_2a

    const/4 v5, 0x4

    goto :goto_2d

    :cond_2a
    const/4 v5, 0x5

    const/16 v2, 0x8

    :goto_2d
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_30
    const/4 v5, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.TextTab.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.TextTab$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->addClickListenersTo(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

.field final synthetic val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    const/4 v2, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->actionDo:I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    const/4 v2, 0x3

    return-void
.end method
