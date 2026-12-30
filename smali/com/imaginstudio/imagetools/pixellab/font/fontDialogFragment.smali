###### Class com.imaginstudio.imagetools.pixellab.font.fontDialogFragment (com.imaginstudio.imagetools.pixellab.font.fontDialogFragment)
.class public Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;
.super Landroid/support/v4/app/DialogFragment;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;
    }
.end annotation


# instance fields
.field fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

.field private previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private previewText:Ljava/lang/String;

.field private titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

.field private view:Landroid/view/View;

.field private viewPager:Landroid/support/v4/view/ViewPager;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/support/v4/app/DialogFragment;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getResultingFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object p0

    return-object p0
.end method

.method private getResultingFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const v1, 0x7f0801eb

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getFontsIds()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    const/4 v2, 0x1

    return-object v0
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/support/v4/app/DialogFragment;->onActivityCreated(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewText:Ljava/lang/String;

    if-nez p1, :cond_e

    :cond_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->dismiss()V

    :cond_e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const v0, 0x7f0800e4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v4/view/ViewPager;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->viewPager:Landroid/support/v4/view/ViewPager;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const v0, 0x7f0800e5

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v5, 0x3

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const/4 v5, 0x5

    const v0, 0x7f0801eb

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v5, 0x6

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewText:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateText(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->viewPager:Landroid/support/v4/view/ViewPager;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getChildFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    const/4 v5, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/support/v4/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const/4 v5, 0x7

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;-><init>(Landroid/support/v4/app/FragmentManager;Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p1, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    const/4 v0, 0x1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->setDistributeEvenly(Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->viewPager:Landroid/support/v4/view/ViewPager;

    const/4 v5, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->setViewPager(Landroid/support/v4/view/ViewPager;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 3

    const/4 v0, 0x0

    invoke-super {p0, p1}, Landroid/support/v4/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    const/4 v0, 0x7

    const p3, 0x7f0a002b

    const/4 v0, 0x2

    invoke-virtual {p1, p3, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const/4 v0, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    const/4 p2, 0x1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x400

    invoke-virtual {p1, p2, p2}, Landroid/view/Window;->setFlags(II)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p2, 0x7f0801eb

    const/4 v0, 0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p3, 0x7f0801ec

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v0, 0x1

    check-cast p2, Landroid/widget/ScrollView;

    const/4 v0, 0x0

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setParentTouchInterceptor(Landroid/widget/ScrollView;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p2, 0x7f0800e2

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v0, 0x0

    check-cast p1, Landroid/widget/Button;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p3, 0x7f0800e1

    const/4 v0, 0x4

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)V

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)V

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .registers 2

    invoke-super {p0}, Landroid/support/v4/app/DialogFragment;->onDestroyView()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onStart()V
    .registers 4

    invoke-super {p0}, Landroid/support/v4/app/DialogFragment;->onStart()V

    :try_start_3
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x5

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x3

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1e} :catch_1e

    :catch_1e
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/support/v4/app/DialogFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method

.method public setInitParams(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 4

    const/4 v0, 0x7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewText:Ljava/lang/String;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    return-void
.end method

.method public setInterface(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontDialogFragment.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.font.fontDialogFragment$1)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    if-eqz p1, :cond_16

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    const/4 v1, 0x3

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;->onOkButton(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    :cond_16
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontDialogFragment.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.font.fontDialogFragment$2)
.class Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.font.fontDialogFragment.fontDialogInterface (com.imaginstudio.imagetools.pixellab.font.fontDialogFragment$fontDialogInterface)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "fontDialogInterface"
.end annotation


# virtual methods
.method public abstract onOkButton(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
.end method
