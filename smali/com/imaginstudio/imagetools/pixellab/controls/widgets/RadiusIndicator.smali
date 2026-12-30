###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.RadiusIndicator (com.imaginstudio.imagetools.pixellab.controls.widgets.RadiusIndicator)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;
.super Landroid/view/View;


# instance fields
.field bounds:Landroid/graphics/Rect;

.field pnt:Landroid/graphics/Paint;

.field radius:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 p1, 0x40a00000    # 5.0f

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->radius:F

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->bounds:Landroid/graphics/Rect;

    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->pnt:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->pnt:Landroid/graphics/Paint;

    const/16 v1, 0xff

    const/16 v2, 0xe6

    invoke-static {v2, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator$1;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;)V

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->bounds:Landroid/graphics/Rect;

    if-nez v0, :cond_b

    const/4 v4, 0x0

    return-void

    :cond_b
    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->getWidth()I

    move-result v0

    const/4 v4, 0x2

    int-to-float v0, v0

    const/4 v4, 0x0

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v4, 0x6

    mul-float v0, v0, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->getHeight()I

    move-result v2

    const/4 v4, 0x1

    int-to-float v2, v2

    const/4 v4, 0x5

    mul-float v2, v2, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->radius:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->pnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    new-instance p3, Landroid/graphics/Rect;

    const/4 v0, 0x3

    const/4 p4, 0x0

    invoke-direct {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v0, 0x5

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->bounds:Landroid/graphics/Rect;

    return-void
.end method

.method public setBlur(I)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->pnt:Landroid/graphics/Paint;

    if-eqz p1, :cond_e

    new-instance v1, Landroid/graphics/BlurMaskFilter;

    const/4 v3, 0x4

    int-to-float p1, p1

    sget-object v2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v1, p1, v2}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    :goto_f
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 v3, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->invalidate()V

    return-void
.end method

.method setRadius(F)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->radius:F

    const/4 v0, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.RadiusIndicator.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.RadiusIndicator$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/RadiusIndicator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 p1, 0x1

    return p1
.end method
