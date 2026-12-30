###### Class com.imaginstudio.imagetools.pixellab.controls.ControlsHolder (com.imaginstudio.imagetools.pixellab.controls.ControlsHolder)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;
.super Landroid/support/v4/app/Fragment;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field bgButton:Landroid/widget/ImageButton;

.field bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

.field buttonArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/ImageButton;",
            ">;"
        }
    .end annotation
.end field

.field private callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field effectsButton:Landroid/widget/ImageButton;

.field pageAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

.field pager:Landroid/support/v4/view/ViewPager;

.field selectedColor:I

.field shapeButton:Landroid/widget/ImageButton;

.field shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

.field textButton:Landroid/widget/ImageButton;

.field texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

.field themesButton:Landroid/widget/ImageButton;

.field themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

.field unselectedColor:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/support/v4/app/Fragment;-><init>()V

    const-string v0, "#b6b6b6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    const-string v0, "#0079ff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p0

    const/4 v0, 0x3

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p0

    const/4 v0, 0x1

    return-object p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-object p0
.end method

.method private getFragments()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/support/v4/app/Fragment;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    const/4 v2, 0x6

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    const/4 v2, 0x7

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    const/4 v2, 0x2

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    const/4 v2, 0x5

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/EffectsTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/EffectsTab;-><init>()V

    const/4 v2, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    if-eqz v0, :cond_27

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_27

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v2, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v2, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x6

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x3

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    goto :goto_28

    :cond_27
    const/4 v0, 0x0

    :goto_28
    return-object v0
.end method

.method private getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v1, 0x0

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method private initTabsLogic(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    const/4 v1, 0x4

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    const/4 v1, 0x6

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroid/support/v4/view/ViewPager;

    const/4 v1, 0x0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)V

    const/4 v1, 0x6

    invoke-virtual {p1, v0}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    return-void
.end method


# virtual methods
.method public getTab()I
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getCurrentItem()I

    move-result v0

    const/4 v1, 0x1

    return v0
.end method

.method public getTextStylesButtonRegion()Landroid/graphics/Rect;
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    if-eqz v0, :cond_b

    const/4 v1, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->getTextStylesButtonRegion()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0

    :cond_b
    const/4 v1, 0x3

    const/4 v0, 0x0

    return-object v0
.end method

.method public informBgTypeChanged(Z)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    if-eqz v0, :cond_7

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->toggleCropButton(Z)V

    :cond_7
    return-void
.end method

.method public informPresetsChanged()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    const/4 v1, 0x2

    if-eqz v0, :cond_9

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->updateCustomProjectsVisibility()V

    :cond_9
    const/4 v1, 0x3

    return-void
.end method

.method public informShapeSelectionChanged(ZI)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    if-eqz v0, :cond_8

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->togglePanels(ZI)V

    :cond_8
    return-void
.end method

.method public informTextSelectionChanged(Z)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    const/4 v1, 0x2

    if-eqz v0, :cond_8

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->togglePanels(Z)V

    :cond_8
    const/4 v1, 0x2

    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .registers 5

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_12

    move-object v0, p1

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    goto :goto_14

    :cond_12
    const/4 v0, 0x1

    const/4 v0, 0x0

    :goto_14
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-super {p0, p1}, Landroid/support/v4/app/Fragment;->onAttach(Landroid/app/Activity;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroid/support/v4/view/ViewPager;

    const/4 v2, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    const/4 v2, 0x3

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    const/4 v2, 0x6

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getArguments()Landroid/os/Bundle;

    move-result-object p3

    const/4 v2, 0x7

    const/4 v0, 0x0

    const-string v1, "currTab"

    invoke-virtual {p3, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    const/4 v2, 0x0

    const v1, 0x7f0a002f

    const/4 v2, 0x6

    invoke-virtual {p1, v1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const/4 v2, 0x7

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getFragments()Ljava/util/List;

    move-result-object p2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;-><init>(Landroid/support/v4/app/FragmentManager;Ljava/util/List;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pageAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

    const p2, 0x7f080279

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v2, 0x6

    check-cast p2, Landroid/support/v4/view/ViewPager;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroid/support/v4/view/ViewPager;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pageAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

    invoke-virtual {p2, v0}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p2, p3}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    const/4 v2, 0x5

    const p2, 0x7f080212

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    const/4 v2, 0x7

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    const/4 v2, 0x1

    const p2, 0x7f0801ef

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    const/4 v2, 0x0

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    const p2, 0x7f0801b8

    const/4 v2, 0x2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    const/4 v2, 0x0

    const p2, 0x7f080073

    const/4 v2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    const/4 v2, 0x4

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    const/4 v2, 0x1

    const p2, 0x7f0800c4

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    const/4 v2, 0x5

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    const/4 v2, 0x6

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->initTabsLogic(Landroid/view/View;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    const/4 v2, 0x3

    check-cast p2, Landroid/widget/ImageButton;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->underLineTab(Landroid/widget/ImageButton;)V

    return-object p1
.end method

.method public onDetach()V
    .registers 3

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x2

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-super {p0}, Landroid/support/v4/app/Fragment;->onDetach()V

    const/4 v1, 0x4

    return-void
.end method

.method public underLineTab(Landroid/widget/ImageButton;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    const/4 v2, 0x3

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    const/4 v2, 0x5

    goto :goto_10

    :cond_d
    const/4 v2, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_10
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    const/4 v2, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_21

    :cond_1f
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_21
    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_31

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_33

    :cond_31
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_33
    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_43

    const/4 v2, 0x6

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_45

    :cond_43
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_45
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v2, 0x7

    if-eqz p1, :cond_55

    const/4 v2, 0x3

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_57

    :cond_55
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_57
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.ControlsHolder.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.ControlsHolder$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/support/v4/view/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->initTabsLogic(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 5

    return-void
.end method

.method public onPageSelected(I)V
    .registers 8

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    const/4 v5, 0x4

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v5, 0x0

    check-cast v1, Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->underLineTab(Landroid/widget/ImageButton;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v5, 0x6

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v5, 0x4

    const/4 v1, 0x1

    const/4 v5, 0x2

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne p1, v0, :cond_5d

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v5, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    if-eqz p1, :cond_c6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    if-eqz p1, :cond_c6

    const/4 v5, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p1

    if-eqz p1, :cond_c6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v3, :cond_4b

    goto :goto_4d

    :cond_4b
    const/4 v1, 0x4

    const/4 v1, 0x0

    :goto_4d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v5, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    const/4 v5, 0x1

    invoke-virtual {p1, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->togglePanels(ZI)V

    goto :goto_c6

    :cond_5d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v5, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ne p1, v0, :cond_92

    const/4 v5, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    if-eqz p1, :cond_c6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p1

    if-eqz p1, :cond_c6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v5, 0x7

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v5, 0x7

    if-eq v0, v3, :cond_8c

    goto :goto_8e

    :cond_8c
    const/4 v5, 0x6

    const/4 v1, 0x0

    :goto_8e
    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->togglePanels(Z)V

    goto :goto_c6

    :cond_92
    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v5, 0x4

    if-ne p1, v0, :cond_c6

    const/4 v5, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    if-eqz p1, :cond_c6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object p1

    const/4 v5, 0x7

    if-eqz p1, :cond_c6

    const/4 v5, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v5, 0x3

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hasBitmapBg()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->toggleCropButton(Z)V

    :cond_c6
    :goto_c6
    const/4 v5, 0x0

    return-void
.end method
