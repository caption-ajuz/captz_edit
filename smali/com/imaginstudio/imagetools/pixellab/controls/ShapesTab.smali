###### Class com.imaginstudio.imagetools.pixellab.controls.ShapesTab (com.imaginstudio.imagetools.pixellab.controls.ShapesTab)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;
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
    const/4 v3, 0x3

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    const/4 v3, 0x0

    if-eqz v2, :cond_1f

    const/4 v3, 0x6

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    const/4 v3, 0x0

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_1f
    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x6

    goto :goto_3

    :cond_23
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    const/4 v1, 0x6

    const p3, 0x7f0a0033

    const/4 v0, 0x2

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const p2, 0x7f0801bb

    const/4 v1, 0x4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const/4 v1, 0x7

    const p3, 0x7f0801ba

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v1, 0x3

    check-cast p2, Landroid/view/ViewGroup;

    const/4 v1, 0x3

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    const/4 v1, 0x2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    return-object p1
.end method

.method public togglePanels(ZI)V
    .registers 10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    if-eqz v0, :cond_8a

    const/4 v6, 0x4

    const v1, 0x7f0801bb

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v6, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v2, 0x7f0801ba

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v6, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const/4 v6, 0x0

    const v3, 0x7f080246

    const/4 v6, 0x7

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    const/4 v6, 0x2

    const/16 v4, 0x8

    const/4 v6, 0x3

    const/4 v5, 0x0

    if-eq p2, v3, :cond_34

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    if-ne p2, v3, :cond_31

    const/4 v6, 0x7

    goto :goto_34

    :cond_31
    const/16 v3, 0x8

    goto :goto_35

    :cond_34
    :goto_34
    const/4 v3, 0x0

    :goto_35
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v3, 0x7f080237

    const/4 v6, 0x5

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_BEZIER:I

    if-ne p2, v3, :cond_48

    const/4 v3, 0x0

    goto :goto_4a

    :cond_48
    const/16 v3, 0x8

    :goto_4a
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v3, 0x7f080238

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_SHAPE:I

    const/4 v6, 0x5

    if-ne p2, v3, :cond_5d

    const/4 v3, 0x0

    goto :goto_5f

    :cond_5d
    const/16 v3, 0x8

    :goto_5f
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v6, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v3, 0x7f080236

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v6, 0x4

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_ARROW:I

    if-ne p2, v3, :cond_73

    const/4 p2, 0x0

    goto :goto_75

    :cond_73
    const/16 p2, 0x8

    :goto_75
    const/4 v6, 0x5

    invoke-virtual {v2, p2}, Landroid/view/View;->setVisibility(I)V

    const/4 v6, 0x6

    if-nez p1, :cond_7f

    const/4 p2, 0x3

    const/4 p2, 0x0

    goto :goto_81

    :cond_7f
    const/16 p2, 0x8

    :goto_81
    invoke-virtual {v0, p2}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_87

    const/4 v4, 0x0

    :cond_87
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_8a
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.ShapesTab.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.ShapesTab$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->addClickListenersTo(Landroid/view/ViewGroup;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

.field final synthetic val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const/4 v2, 0x1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->actionDo:I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method
