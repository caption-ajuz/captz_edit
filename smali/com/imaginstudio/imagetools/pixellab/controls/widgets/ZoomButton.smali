###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton (com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;
    }
.end annotation


# instance fields
.field label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

.field width:I

.field zoom:Landroid/widget/ImageButton;

.field zoomListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;

.field zoomOn:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    const/16 p1, 0x4c

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->width:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->init()V

    return-void
.end method


# virtual methods
.method init()V
    .registers 7

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v5, 0x2

    invoke-direct {v0, v1}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x2

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v5, 0x6

    const v2, 0x7f0701f0

    invoke-static {v1, v2}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x26

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    const/4 v5, 0x7

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x0

    const/16 v1, 0x11

    const/4 v5, 0x2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f070061

    invoke-static {v3, v4}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    invoke-virtual {v2}, Landroid/widget/ImageButton;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const/4 v5, 0x0

    check-cast v2, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/BitmapDrawable;->setAntiAlias(Z)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$1;

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V

    invoke-direct {v2, p0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;Landroid/content/Context;Landroid/view/View$OnClickListener;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x1e

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v3

    const/4 v5, 0x5

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->setVisibility(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    invoke-virtual {v1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    invoke-virtual {p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    const/4 v5, 0x5

    invoke-virtual {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x4

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    xor-int/lit8 p1, p1, 0x1

    const/4 v0, 0x3

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->setZoomOn(Z)V

    return-void
.end method

.method public setZoomListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;

    const/4 v0, 0x5

    return-void
.end method

.method public setZoomOn(Z)V
    .registers 4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    if-eq v0, p1, :cond_b

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->updateButtons()V

    :cond_b
    const/4 v1, 0x6

    return-void
.end method

.method updateButtons()V
    .registers 11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    const/4 v9, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setSelected(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;

    if-eqz v0, :cond_11

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;->zoomToggle(Z)V

    :cond_11
    const/4 v9, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomOn:Z

    const/4 v9, 0x4

    const-wide/16 v1, 0x96

    const-wide/16 v3, 0x64

    const-wide/16 v3, 0x64

    const/4 v9, 0x2

    const/4 v5, 0x0

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    const/4 v9, 0x6

    invoke-virtual {v0}, Landroid/widget/ImageButton;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v9, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    const/4 v9, 0x7

    invoke-virtual {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->setAlpha(F)V

    const/4 v9, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    const/4 v3, 0x0

    const/4 v9, 0x5

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    const/4 v9, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v9, 0x7

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v9, 0x5

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v9, 0x4

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v9, 0x2

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v9, 0x0

    goto :goto_af

    :cond_63
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v9, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v9, 0x3

    div-float/2addr v6, v7

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoom:Landroid/widget/ImageButton;

    invoke-virtual {v8}, Landroid/widget/ImageButton;->getWidth()I

    move-result v8

    const/4 v9, 0x0

    int-to-float v8, v8

    const/4 v9, 0x3

    div-float/2addr v8, v7

    const/4 v9, 0x3

    sub-float/2addr v6, v8

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v9, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    const/4 v9, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v9, 0x3

    const v3, 0x3f19999a    # 0.6f

    invoke-virtual {v0, v3}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$2;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v9, 0x1

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_af
    return-void
.end method

.method public updateZoom(F)V
    .registers 4

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    const/4 v1, 0x3

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->setZoom(F)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->zoomListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;->zoomReset()V

    :cond_f
    const/4 v0, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->updateButtons()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->setVisibility(I)V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 3

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.OnZoomEvent (com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton$OnZoomEvent)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnZoomEvent"
.end annotation


# virtual methods
.method public abstract zoomReset()V
.end method

.method public abstract zoomToggle(Z)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.ZoomLabel (com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton$ZoomLabel)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ZoomLabel"
.end annotation


# instance fields
.field bounds:Landroid/graphics/RectF;

.field isClicked:Z

.field listener:Landroid/view/View$OnClickListener;

.field pntBg:Landroid/graphics/Paint;

.field pntText:Landroid/graphics/Paint;

.field roundness:F

.field textArea:Landroid/graphics/RectF;

.field textBounds:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field zoomText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;Landroid/content/Context;Landroid/view/View$OnClickListener;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x5

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->roundness:F

    const-string p1, "100%"

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntBg:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntBg:Landroid/graphics/Paint;

    const-string v0, "#152e59"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    const/16 p2, 0xc

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->spToPx(I)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->listener:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_a

    return-void

    :cond_a
    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntBg:Landroid/graphics/Paint;

    const/4 v5, 0x1

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    if-eqz v1, :cond_16

    const/16 v1, 0xaa

    const/4 v5, 0x3

    goto :goto_19

    :cond_16
    const/4 v5, 0x2

    const/16 v1, 0xff

    :goto_19
    const/4 v5, 0x6

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->roundness:F

    const/4 v5, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v2, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    const/4 v5, 0x2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    const/4 v5, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/4 v5, 0x5

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    const/4 v0, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->width:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->getMeasuredHeight()I

    move-result p2

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7

    const/4 v1, 0x6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 v1, 0x2

    new-instance p3, Landroid/graphics/RectF;

    const/4 v1, 0x6

    const/16 p4, 0x14

    invoke-static {p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p4

    const/4 v1, 0x6

    int-to-float p1, p1

    const/4 v1, 0x1

    int-to-float p2, p2

    const/4 v1, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p3, p4, v0, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    const/16 p3, 0x26

    invoke-static {p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->right:F

    const/4 v1, 0x5

    invoke-direct {p1, p3, v0, p4, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textArea:Landroid/graphics/RectF;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    const/4 v2, 0x4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_1c

    if-eq p1, v0, :cond_e

    const/4 v1, 0x3

    if-eq p1, v1, :cond_e

    goto :goto_22

    :cond_e
    const/4 p1, 0x6

    const/4 p1, 0x0

    const/4 v2, 0x5

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->invalidate()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->listener:Landroid/view/View$OnClickListener;

    invoke-interface {p1, p0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_22

    :cond_1c
    const/4 v2, 0x4

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->invalidate()V

    :goto_22
    const/4 v2, 0x7

    return v0
.end method

.method public setZoom(F)V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v1, 0x42c80000    # 100.0f

    const/4 v2, 0x2

    mul-float p1, p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    const/4 v2, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->invalidate()V

    return-void
.end method
