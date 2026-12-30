###### Class com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector (com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;,
        Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;
    }
.end annotation


# instance fields
.field aChoiceArea:Landroid/graphics/RectF;

.field additionalHorPadding:I

.field anIconArea:Landroid/graphics/RectF;

.field choices:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;",
            ">;"
        }
    .end annotation
.end field

.field fullArea:Landroid/graphics/RectF;

.field hoverColor:I

.field itemHeight:I

.field itemWidth:I

.field listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

.field padding:I

.field pntArrow:Landroid/graphics/Paint;

.field pntFill:Landroid/graphics/Paint;

.field pntStroke:Landroid/graphics/Paint;

.field pntText:Landroid/graphics/Paint;

.field pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

.field radius:I

.field selectedColor:I

.field selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

.field unselectedColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    const/16 v0, 0x18

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemHeight:I

    const/16 v0, 0x8

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->additionalHorPadding:I

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntArrow:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    const/high16 v0, -0x1000000

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedColor:I

    const-string v0, "#f5f3f0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->unselectedColor:I

    const-string v0, "#9d9d9d"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->hoverColor:I

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    const/16 p2, 0x18

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemHeight:I

    const/16 p2, 0x8

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->additionalHorPadding:I

    const/4 p2, 0x4

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntArrow:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    const/high16 p2, -0x1000000

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedColor:I

    const-string p2, "#f5f3f0"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->unselectedColor:I

    const-string p2, "#9d9d9d"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->hoverColor:I

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->init()V

    return-void
.end method

.method private actionClick(FF)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    const/4 v1, 0x7

    if-eqz v0, :cond_23

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getItemAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    move-result-object p1

    const/4 v1, 0x7

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    const/4 v1, 0x6

    if-ne p1, p2, :cond_23

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v1, 0x7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    if-eqz p2, :cond_23

    const/4 v1, 0x7

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;->selected(I)V

    :cond_23
    const/4 v1, 0x7

    return-void
.end method

.method private actionPress(FF)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getItemAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_11

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->playSoundEffect(I)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->setHovered(Z)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    :cond_11
    const/4 v0, 0x6

    return-void
.end method


# virtual methods
.method public varargs addItems([I)V
    .registers 9

    array-length v0, p1

    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_4
    const/4 v6, 0x6

    if-ge v2, v0, :cond_19

    aget v3, p1, v2

    const/4 v6, 0x2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v6, 0x5

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-direct {v5, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;I)V

    const/4 v6, 0x1

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_19
    const/4 v6, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->requestLayout()V

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    const/4 v6, 0x7

    return-void
.end method

.method public varargs addItems([Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 9

    array-length v0, p1

    const/4 v1, 0x0

    const/4 v6, 0x3

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v0, :cond_16

    aget-object v3, p1, v2

    const/4 v6, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-direct {v5, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_16
    const/4 v6, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->requestLayout()V

    const/4 v6, 0x6

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    return-void
.end method

.method public varargs addItems([Ljava/lang/String;)V
    .registers 9

    const/4 v6, 0x7

    array-length v0, p1

    const/4 v6, 0x6

    const/4 v1, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_19

    aget-object v3, p1, v2

    const/4 v6, 0x7

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-direct {v5, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    const/4 v6, 0x4

    goto :goto_6

    :cond_19
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->requestLayout()V

    const/4 v6, 0x0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    const/4 v6, 0x0

    return-void
.end method

.method public getArrowHeadFromId(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    if-eqz p1, :cond_f

    const/4 v1, 0x3

    goto :goto_16

    :cond_f
    const/4 v1, 0x6

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    const/4 v1, 0x7

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    :goto_16
    return-object p1
.end method

.method getItemAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offsetTo(FF)V

    const/4 v0, 0x0

    :goto_17
    const/4 v4, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v4, 0x2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_44

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    const/4 v4, 0x6

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_35

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v4, 0x4

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    const/4 v4, 0x6

    return-object p1

    :cond_35
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v4, 0x5

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    add-int/lit8 v0, v0, 0x1

    const/4 v4, 0x6

    goto :goto_17

    :cond_44
    const/4 p1, 0x0

    return-object p1
.end method

.method init()V
    .registers 5

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f05002c

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    const/4 v1, 0x3

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/4 v3, 0x6

    new-instance v0, Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntFill:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntFill:Landroid/graphics/Paint;

    const/4 v3, 0x6

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    const/4 v3, 0x5

    const/16 v1, 0xe

    const/4 v3, 0x0

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->spToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v3, 0x4

    invoke-static {v0, v2}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    const/4 v3, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedColor:I

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    const/4 v10, 0x5

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    const/4 v10, 0x5

    int-to-float v2, v1

    const/4 v10, 0x4

    int-to-float v1, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    const/4 v10, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offsetTo(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    const/4 v10, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/4 v10, 0x3

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v10, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v10, 0x7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_41
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_e6

    const/4 v10, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v10, 0x5

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v10, 0x1

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->isSelected()Z

    move-result v2

    const/4 v10, 0x5

    const/4 v3, 0x1

    const/4 v10, 0x3

    if-eqz v2, :cond_83

    const/4 v10, 0x3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    const/4 v10, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    const/4 v10, 0x3

    int-to-float v5, v2

    if-nez v1, :cond_6b

    const/4 v10, 0x7

    const/4 v6, 0x1

    const/4 v10, 0x4

    goto :goto_6d

    :cond_6b
    const/4 v6, 0x0

    const/4 v6, 0x0

    :goto_6d
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v10, 0x6

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v10, 0x3

    sub-int/2addr v2, v3

    if-ne v1, v2, :cond_7a

    const/4 v7, 0x1

    goto :goto_7b

    :cond_7a
    const/4 v7, 0x0

    :goto_7b
    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntFill:Landroid/graphics/Paint;

    move-object v9, p1

    invoke-static/range {v4 .. v9}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->drawRoundedRectCustom(Landroid/graphics/RectF;FZZLandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    const/4 v10, 0x5

    goto :goto_a6

    :cond_83
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v3

    if-eq v1, v2, :cond_a6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    const/4 v10, 0x3

    iget v4, v2, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/RectF;->top:F

    const/4 v10, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v6, v2, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v7, v2, Landroid/graphics/RectF;->bottom:F

    const/4 v10, 0x6

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    move-object v3, p1

    const/4 v10, 0x7

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_a6
    :goto_a6
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v10, 0x1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v2, p1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->drawIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v10, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    sub-float/2addr v3, v4

    const/4 v10, 0x6

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    sub-float/2addr v4, v5

    const/4 v10, 0x5

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v10, 0x6

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_41

    :cond_e6
    const/4 v10, 0x0

    return-void
.end method

.method protected onMeasure(II)V
    .registers 6

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    const/4 v2, 0x4

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->additionalHorPadding:I

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v2, 0x3

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x1

    const/4 v2, 0x3

    sub-int/2addr p2, v0

    const/4 v2, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int/lit8 p2, p2, 0x2

    const/4 v2, 0x3

    mul-int p1, p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    const/4 v2, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    const/4 v2, 0x4

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/4 v2, 0x0

    mul-int p2, p2, v0

    add-int/2addr p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemHeight:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setMeasuredDimension(II)V

    const/4 v2, 0x7

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->updateAreas()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    const/4 v4, 0x5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    const/4 v4, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v4, 0x2

    const/4 v2, 0x1

    if-eqz p1, :cond_2d

    if-eq p1, v2, :cond_1a

    const/4 v3, 0x2

    const/4 v3, 0x3

    if-eq p1, v3, :cond_1a

    const/4 v4, 0x0

    goto :goto_33

    :cond_1a
    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->actionClick(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    if-eqz p1, :cond_25

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->setHovered(Z)V

    :cond_25
    const/4 v4, 0x2

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->invalidate()V

    goto :goto_33

    :cond_2d
    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->actionPress(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->invalidate()V

    :goto_33
    return v2
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;)V
    .registers 3

    const/4 v0, 0x5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    const/4 v0, 0x3

    return-void
.end method

.method public setSelected(I)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v4, 0x6

    if-eqz v0, :cond_a

    return-void

    :cond_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v4, 0x2

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v4, 0x7

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e
    const/4 v4, 0x6

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_49

    const/4 v4, 0x3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    if-ne v0, v3, :cond_43

    const/4 v3, 0x6

    const/4 v3, 0x1

    goto :goto_45

    :cond_43
    const/4 v4, 0x6

    const/4 v3, 0x0

    :goto_45
    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->setSelected(Z)V

    goto :goto_2e

    :cond_49
    const/4 v4, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->invalidate()V

    return-void
.end method

.method updateAreas()V
    .registers 10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getHeight()I

    move-result v2

    const/4 v8, 0x7

    int-to-float v2, v2

    const/4 v3, 0x0

    const/4 v8, 0x5

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    const/4 v8, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/4 v8, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    const/4 v8, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    const/4 v8, 0x2

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    const/4 v8, 0x5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    const/4 v8, 0x3

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/4 v8, 0x0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x7

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    const/4 v8, 0x6

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    const/4 v8, 0x7

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const/4 v8, 0x1

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v8, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    int-to-float v2, v1

    const/4 v8, 0x5

    int-to-float v1, v1

    const/4 v8, 0x0

    invoke-virtual {v0, v3, v3, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v8, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    const/4 v8, 0x1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    const/4 v8, 0x7

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v8, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    const/4 v8, 0x7

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/4 v8, 0x1

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector.OnSegmentedSelect (com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector$OnSegmentedSelect)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSegmentedSelect"
.end annotation


# virtual methods
.method public abstract selected(I)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector.SegmentedItem (com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector$SegmentedItem)
.class Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SegmentedItem"
.end annotation


# instance fields
.field arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

.field hovered:Z

.field iconD:Landroid/graphics/drawable/Drawable;

.field iconRes:I

.field selected:Z

.field text:Ljava/lang/String;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;I)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconRes:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->selected:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->hovered:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconRes:I

    :try_start_15
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_1f} :catch_20

    goto :goto_22

    :catch_20
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    :goto_22
    return-void
.end method

.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconRes:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->selected:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->hovered:Z

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    return-void
.end method

.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconRes:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->selected:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->hovered:Z

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public drawIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .registers 9

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->selected:Z

    if-nez v0, :cond_16

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->hovered:Z

    if-nez v0, :cond_10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v5, 0x1

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedColor:I

    goto :goto_1a

    :cond_10
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v5, 0x4

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->hoverColor:I

    goto :goto_1a

    :cond_16
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->unselectedColor:I

    :goto_1a
    const/4 v5, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    if-eqz v1, :cond_44

    iget v2, p2, Landroid/graphics/RectF;->left:F

    float-to-int v2, v2

    iget v3, p2, Landroid/graphics/RectF;->top:F

    float-to-int v3, v3

    iget v4, p2, Landroid/graphics/RectF;->right:F

    float-to-int v4, v4

    const/4 v5, 0x5

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    const/4 v5, 0x2

    float-to-int p2, p2

    invoke-virtual {v1, v2, v3, v4, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p2, v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_c1

    :cond_44
    const/4 v5, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    if-eqz v1, :cond_6f

    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntArrow:Landroid/graphics/Paint;

    const/4 v5, 0x5

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntArrow:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/4 v5, 0x4

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v5, 0x5

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    invoke-virtual {v0, p1, v1, v2, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/PointF;F)V

    goto :goto_c1

    :cond_6f
    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    if-eqz v1, :cond_c1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v5, 0x7

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v5, 0x2

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    const v1, 0x3f4ccccd    # 0.8f

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float v2, v2, v1

    const/4 v5, 0x5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v5, 0x3

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v5, 0x6

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v3

    const/4 v5, 0x3

    iget v3, v3, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    const/4 v5, 0x5

    mul-float v2, v2, v3

    const/4 v5, 0x1

    sub-float/2addr p2, v2

    const/4 v5, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v5, 0x1

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, p2, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_c1
    :goto_c1
    const/4 v5, 0x4

    return-void
.end method

.method getTextWidth()F
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    if-nez v0, :cond_8

    const/4 v0, 0x3

    const/4 v0, 0x0

    const/4 v2, 0x7

    return v0

    :cond_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    return v0
.end method

.method public isHovered()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->hovered:Z

    return v0
.end method

.method public isSelected()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->selected:Z

    return v0
.end method

.method public setHovered(Z)V
    .registers 3

    const/4 v0, 0x2

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->hovered:Z

    return-void
.end method

.method public setSelected(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->selected:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->iconD:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x5

    if-nez p1, :cond_8

    :cond_8
    return-void
.end method
