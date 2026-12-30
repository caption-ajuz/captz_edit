###### Class com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.PopupIndicator (com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.PopupIndicator)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;
    }
.end annotation


# instance fields
.field private mDrawingLocation:[I

.field private mListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

.field private mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

.field private mShowing:Z

.field private final mWindowManager:Landroid/view/WindowManager;

.field screenSize:Landroid/graphics/Point;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILjava/lang/String;)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mDrawingLocation:[I

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->screenSize:Landroid/graphics/Point;

    const-string v0, "window"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mWindowManager:Landroid/view/WindowManager;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;Landroid/content/Context;Landroid/util/AttributeSet;ILjava/lang/String;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->screenSize:Landroid/graphics/Point;

    iget p3, p1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget p1, p1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {p2, p3, p1}, Landroid/graphics/Point;->set(II)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    return-object p0
.end method

.method private computeFlags(I)I
    .registers 4

    const v0, -0x68219

    and-int/2addr p1, v0

    const v0, 0x8000

    const/4 v1, 0x2

    or-int/2addr p1, v0

    const/4 v1, 0x5

    or-int/lit8 p1, p1, 0x8

    const/4 v1, 0x1

    or-int/lit8 p1, p1, 0x10

    or-int/lit16 p1, p1, 0x200

    return p1
.end method

.method private createPopupLayout(Landroid/os/IBinder;)Landroid/view/WindowManager$LayoutParams;
    .registers 5

    const/4 v2, 0x7

    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    const/4 v2, 0x7

    const v1, 0x800033

    const/4 v2, 0x0

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const/4 v1, -0x1

    const/4 v2, 0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 v2, 0x5

    const/4 v1, -0x3

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    iget v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->computeFlags(I)I

    move-result v1

    const/4 v2, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v1, 0x3e8

    const/4 v2, 0x4

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    iput-object p1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    const/4 p1, 0x3

    const/4 v2, 0x7

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DiscreteSeekBar Indicator:"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x2

    invoke-virtual {v0, p1}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private invokePopup(Landroid/view/WindowManager$LayoutParams;)V
    .registers 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-interface {v0, v1, p1}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    move-result-object p1

    const/4 v2, 0x5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->animateOpen()V

    const/4 v2, 0x3

    return-void
.end method

.method private measureFloater()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->screenSize:Landroid/graphics/Point;

    const/4 v3, 0x2

    iget v0, v0, Landroid/graphics/Point;->x:I

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    const/4 v3, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->screenSize:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->y:I

    const/4 v3, 0x7

    const/high16 v2, -0x80000000

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-virtual {v2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->measure(II)V

    return-void
.end method

.method private translateViewIntoPosition(I)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mDrawingLocation:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    add-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->setFloatOffset(I)V

    const/4 v3, 0x7

    return-void
.end method

.method private updateLayoutParamsForPosiion(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;I)V
    .registers 8

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->measureFloater()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    const/4 v3, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->getMeasuredHeight()I

    move-result v0

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    move-result-object v1

    const/4 v3, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getPaddingBottom()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mDrawingLocation:[I

    const/4 v3, 0x0

    invoke-virtual {p1, v2}, Landroid/view/View;->getLocationInWindow([I)V

    const/4 p1, 0x0

    const/4 v3, 0x3

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mDrawingLocation:[I

    const/4 v2, 0x1

    aget p1, p1, v2

    sub-int/2addr p1, v0

    const/4 v3, 0x0

    add-int/2addr p1, p3

    const/4 v3, 0x2

    add-int/2addr p1, v1

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->y:I

    const/4 v3, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->screenSize:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->x:I

    iput p1, p2, Landroid/view/WindowManager$LayoutParams;->width:I

    iput v0, p2, Landroid/view/WindowManager$LayoutParams;->height:I

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->animateClose()V

    return-void
.end method

.method public dismissComplete()V
    .registers 4

    const/4 v2, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v2, 0x7

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mShowing:Z

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mWindowManager:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    const/4 v2, 0x2

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    :cond_14
    return-void
.end method

.method public isShowing()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mShowing:Z

    return v0
.end method

.method public move(I)V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->isShowing()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->translateViewIntoPosition(I)V

    const/4 v1, 0x7

    return-void
.end method

.method public setColors(II)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->setColors(II)V

    return-void
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    return-void
.end method

.method public setValue(Ljava/lang/CharSequence;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    const/4 v1, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    move-result-object v0

    const/4 v1, 0x4

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->setValue(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public showIndicator(Landroid/view/View;Landroid/graphics/Rect;)V
    .registers 6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->animateOpen()V

    const/4 v2, 0x6

    return-void

    :cond_12
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const/4 v2, 0x6

    if-eqz v0, :cond_38

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->createPopupLayout(Landroid/os/IBinder;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/4 v2, 0x2

    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget v1, p2, Landroid/graphics/Rect;->bottom:I

    const/4 v2, 0x4

    invoke-direct {p0, p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->updateLayoutParamsForPosiion(Landroid/view/View;Landroid/view/WindowManager$LayoutParams;I)V

    const/4 p1, 0x1

    const/4 v2, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mShowing:Z

    invoke-virtual {p2}, Landroid/graphics/Rect;->centerX()I

    move-result p1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->translateViewIntoPosition(I)V

    const/4 v2, 0x6

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->invokePopup(Landroid/view/WindowManager$LayoutParams;)V

    :cond_38
    return-void
.end method

.method public updateSizes(Ljava/lang/String;)V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->dismissComplete()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mPopupView:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;

    if-eqz v0, :cond_f

    const/4 v1, 0x7

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->resetSizes(Ljava/lang/String;)V

    :cond_f
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.PopupIndicator.Floater (com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.PopupIndicator$Floater)
.class Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Floater"
.end annotation


# instance fields
.field private mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

.field private mOffset:I

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;Landroid/content/Context;Landroid/util/AttributeSet;ILjava/lang/String;)V
    .registers 6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILjava/lang/String;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x2

    const/16 p4, 0x33

    invoke-direct {p2, p3, p3, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    return-object p0
.end method


# virtual methods
.method public onClosingComplete()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    const/4 v1, 0x5

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;->onClosingComplete()V

    :cond_12
    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->dismissComplete()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 7

    const/4 v0, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mOffset:I

    sub-int/2addr p2, p1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    const/4 v0, 0x4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredWidth()I

    move-result p3

    const/4 v0, 0x4

    add-int/2addr p3, p2

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredHeight()I

    move-result p4

    const/4 p5, 0x6

    const/4 p5, 0x0

    const/4 v0, 0x0

    invoke-virtual {p1, p2, p5, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->measureChildren(II)V

    const/4 v0, 0x2

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    const/4 v0, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredHeight()I

    move-result p2

    const/4 v0, 0x4

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->setMeasuredDimension(II)V

    const/4 v0, 0x4

    return-void
.end method

.method public onOpeningComplete()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    const/4 v1, 0x4

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;->onOpeningComplete()V

    :cond_12
    return-void
.end method

.method public setColors(II)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    const/4 v1, 0x5

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->setColors(II)V

    return-void
.end method

.method public setFloatOffset(I)V
    .registers 5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mOffset:I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredWidth()I

    move-result v0

    const/4 v2, 0x3

    div-int/lit8 v0, v0, 0x2

    const/4 v2, 0x2

    sub-int/2addr p1, v0

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getLeft()I

    move-result v1

    const/4 v2, 0x2

    sub-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->offsetLeftAndRight(I)V

    const/4 v2, 0x3

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/SeekBarCompat;->isHardwareAccelerated(Landroid/view/View;)Z

    move-result p1

    const/4 v2, 0x2

    if-nez p1, :cond_25

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->invalidate()V

    :cond_25
    const/4 v2, 0x3

    return-void
.end method
