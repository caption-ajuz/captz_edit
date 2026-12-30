###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.CustomTextMenu (com.imaginstudio.imagetools.pixellab.controls.widgets.CustomTextMenu)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;
.super Landroid/widget/PopupWindow;


# instance fields
.field private currContext:Landroid/content/Context;

.field private final horPadding:I

.field private itemsContainer:Landroid/widget/LinearLayout;

.field lParamsSep:Landroid/widget/LinearLayout$LayoutParams;

.field lParamsText:Landroid/widget/LinearLayout$LayoutParams;

.field private largestChildWidth:I

.field private final maxWidth:I

.field private popupView:Landroid/widget/ScrollView;

.field private proItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final verPadding:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xd

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->horPadding:I

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->verPadding:I

    const/16 v0, 0x12c

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->maxWidth:I

    const/16 v0, 0x1e

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->popupView:Landroid/widget/ScrollView;

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsText:Landroid/widget/LinearLayout$LayoutParams;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsText:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x2

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->popupView:Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->popupView:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setContentView(Landroid/view/View;)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setWidth(I)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setHeight(I)V

    const v0, 0x7f070184

    invoke-static {p1, v0}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setFocusable(Z)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    invoke-direct {p1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsSep:Landroid/widget/LinearLayout$LayoutParams;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsSep:Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-void
.end method

.method private addSeparator(Z)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/view/View;

    const/4 v3, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x3

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v3, 0x0

    const-string v2, "#e5e5e5"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x6

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsSep:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_29

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29
    return-void
.end method

.method private createItem(ILjava/lang/Runnable;Z)Landroid/view/View;
    .registers 7

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;

    invoke-direct {p1, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->defaultTextSettings(Landroid/widget/TextView;)V

    if-eqz p3, :cond_4a

    const/4 v2, 0x1

    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    const/4 v2, 0x3

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x2

    const/16 p2, 0x10

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$CustomTextMenu$QVvk7uNOCUHZzjFCKqzlcMQxe0M;

    const/4 v2, 0x6

    invoke-direct {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$CustomTextMenu$QVvk7uNOCUHZzjFCKqzlcMQxe0M;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x7

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    const p3, 0x7f0700ff

    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    new-instance p3, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    invoke-direct {p3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p1

    :cond_4a
    return-object v0
.end method

.method private defaultTextSettings(Landroid/widget/TextView;)V
    .registers 5

    const/4 v0, 0x2

    const/high16 v1, 0x41900000    # 18.0f

    const/4 v2, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v2, 0x6

    const-string v0, "#535353"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v2, 0x7

    const/4 v0, 0x1

    const/4 v2, 0x2

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v2, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->maxWidth:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->horPadding:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->verPadding:I

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    const v1, 0x7f070158

    invoke-static {v0, v1}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static synthetic lambda$createItem$0(Landroid/widget/TextView;Landroid/view/View;)V
    .registers 3

    invoke-virtual {p0}, Landroid/widget/TextView;->performClick()Z

    return-void
.end method


# virtual methods
.method public addItem(ILjava/lang/Runnable;)V
    .registers 5

    const/4 v1, 0x2

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;Z)V

    return-void
.end method

.method public addItem(ILjava/lang/Runnable;Z)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->createItem(ILjava/lang/Runnable;Z)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x1

    const/4 p2, 0x0

    const/4 v1, 0x0

    invoke-virtual {p1, p2, p2}, Landroid/view/View;->measure(II)V

    const/4 v1, 0x6

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    const/4 v1, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    const/4 v1, 0x0

    if-le p2, v0, :cond_17

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    :cond_17
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsText:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x5

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-direct {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addSeparator(Z)V

    if-eqz p3, :cond_29

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_29
    const/4 v1, 0x5

    return-void
.end method

.method public done()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    const/4 v4, 0x2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    const/4 v4, 0x0

    add-int/lit8 v1, v1, -0x1

    const/4 v4, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x6

    if-eqz v0, :cond_1c

    instance-of v1, v0, Landroid/widget/TextView;

    const/4 v4, 0x6

    if-nez v1, :cond_1c

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    :cond_1c
    const/4 v4, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    const/4 v4, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->maxWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v4, 0x2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    const/4 v0, 0x5

    const/4 v0, 0x0

    :goto_2b
    const/4 v4, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_4e

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_4a

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v4, 0x6

    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    :cond_4a
    add-int/lit8 v0, v0, 0x1

    const/4 v4, 0x7

    goto :goto_2b

    :cond_4e
    return-void
.end method

.method public hideFirstItem(Z)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x7

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x4

    const/16 v2, 0x8

    if-eqz p1, :cond_10

    const/16 v3, 0x8

    goto :goto_11

    :cond_10
    const/4 v3, 0x0

    :goto_11
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v3, 0x2

    if-le v0, v3, :cond_2d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x3

    if-eqz p1, :cond_2a

    const/16 v1, 0x8

    :cond_2a
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2d
    return-void
.end method

.method public toggleProItems(Z)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    const/4 v3, 0x2

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x3

    if-eqz v1, :cond_21

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x3

    check-cast v1, Landroid/view/View;

    const/4 v3, 0x3

    if-eqz p1, :cond_1b

    const/4 v2, 0x2

    const/4 v2, 0x0

    goto :goto_1d

    :cond_1b
    const/16 v2, 0x8

    :goto_1d
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_6

    :cond_21
    const/4 v3, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.CustomTextMenu.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.CustomTextMenu$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->createItem(ILjava/lang/Runnable;Z)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

.field final synthetic val$clickListener:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;->val$clickListener:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;->val$clickListener:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v0, 0x7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.$$Lambda$CustomTextMenu$QVvk7uNOCUHZzjFCKqzlcMQxe0M (com.imaginstudio.imagetools.pixellab.controls.widgets.-$$Lambda$CustomTextMenu$QVvk7uNOCUHZzjFCKqzlcMQxe0M)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$CustomTextMenu$QVvk7uNOCUHZzjFCKqzlcMQxe0M;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$CustomTextMenu$QVvk7uNOCUHZzjFCKqzlcMQxe0M;->f$0:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/-$$Lambda$CustomTextMenu$QVvk7uNOCUHZzjFCKqzlcMQxe0M;->f$0:Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lambda$createItem$0(Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
