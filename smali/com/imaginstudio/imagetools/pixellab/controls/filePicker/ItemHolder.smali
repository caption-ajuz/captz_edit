###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder (com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder)
.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;
.super Landroid/support/v7/widget/RecyclerView$ViewHolder;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;
    }
.end annotation


# instance fields
.field private cbItemCheck:Landroid/widget/CheckBox;

.field private itemClickListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

.field private ivItemIcon:Landroid/widget/ImageView;

.field private tvItemName:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/support/v7/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->itemClickListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

    const p2, 0x7f080119

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->ivItemIcon:Landroid/widget/ImageView;

    const p2, 0x7f08011a

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->tvItemName:Landroid/widget/TextView;

    const p2, 0x7f080118

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/CheckBox;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->cbItemCheck:Landroid/widget/CheckBox;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;)Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->itemClickListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

    const/4 v0, 0x5

    return-object p0
.end method


# virtual methods
.method bind(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;Z)V
    .registers 6

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->tvItemName:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->ivItemIcon:Landroid/widget/ImageView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->itemView:Landroid/view/View;

    const/4 v2, 0x1

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$1;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->cbItemCheck:Landroid/widget/CheckBox;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const/4 v2, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->isCheckable()Z

    move-result p1

    if-eqz p1, :cond_41

    const/4 v2, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->cbItemCheck:Landroid/widget/CheckBox;

    const/4 v2, 0x4

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setChecked(Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->cbItemCheck:Landroid/widget/CheckBox;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setVisibility(I)V

    const/4 v2, 0x7

    goto :goto_4a

    :cond_41
    const/4 v2, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->cbItemCheck:Landroid/widget/CheckBox;

    const/4 v2, 0x2

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/CheckBox;->setVisibility(I)V

    :goto_4a
    const/4 v2, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->bind(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$1;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;)Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$1;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;->onItemClick(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->bind(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    if-eqz p2, :cond_12

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    const/4 v0, 0x5

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;)Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

    move-result-object p1

    const/4 v0, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;->onItemCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V

    goto :goto_1f

    :cond_12
    const/4 v0, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;)Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

    move-result-object p1

    const/4 v0, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;->onItemUnCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V

    :goto_1f
    const/4 v0, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder.OnItemClickListener (com.imaginstudio.imagetools.pixellab.controls.filePicker.ItemHolder$OnItemClickListener)
.class interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "OnItemClickListener"
.end annotation


# virtual methods
.method public abstract onItemCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
.end method

.method public abstract onItemClick(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
.end method

.method public abstract onItemUnCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
.end method
