###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId (com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;
    }
.end annotation


# instance fields
.field changeListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;

.field currentShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

.field indicatorArea:Landroid/graphics/RectF;

.field indicatorPath:Landroid/graphics/Path;

.field pnt2:Landroid/graphics/Paint;

.field pnt3:Landroid/graphics/Paint;

.field pnt4:Landroid/graphics/Paint;

.field shapeArea:Landroid/graphics/RectF;

.field shapeArea1:Landroid/graphics/RectF;

.field shapeAreaPadding:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
    .registers 6

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->dpToPixels(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeAreaPadding:F

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea1:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorArea:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt2:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt3:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt3:Landroid/graphics/Paint;

    const-string v2, "#575757"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt4:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt4:Landroid/graphics/Paint;

    const-string v2, "#4a8eab"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt4:Landroid/graphics/Paint;

    const/16 v2, 0xbe

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    invoke-direct {v0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;Z)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->currentShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->setClickable(Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0701bc

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;

    invoke-direct {p2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;Landroid/content/Context;)V

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method dist(FFFF)F
    .registers 6

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    sub-float/2addr p1, p3

    mul-float p1, p1, p1

    const/4 v0, 0x0

    sub-float/2addr p2, p4

    mul-float p2, p2, p2

    add-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method dpToPixels(I)F
    .registers 5

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x6

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 5

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt2:Landroid/graphics/Paint;

    const/4 v2, 0x4

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_d
    const/4 v2, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_24

    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x4

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_24

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt3:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_24
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->currentShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea1:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->getPath(Landroid/graphics/RectF;)Landroid/graphics/Path;

    move-result-object v0

    const/4 v2, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt4:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 13

    const/4 v7, 0x3

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->getHeight()I

    move-result p2

    const/4 v7, 0x7

    int-to-float p2, p2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->getHeight()I

    move-result p3

    int-to-float p3, p3

    const/4 p4, 0x0

    invoke-virtual {p1, p4, p4, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeAreaPadding:F

    const/4 v7, 0x1

    invoke-virtual {p1, p2, p2}, Landroid/graphics/RectF;->inset(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->pnt2:Landroid/graphics/Paint;

    const/4 v7, 0x6

    new-instance p2, Landroid/graphics/RadialGradient;

    const/4 v7, 0x6

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    const/4 v7, 0x3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v7, 0x4

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/4 v7, 0x7

    invoke-virtual {p0, p3, v0, p4, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->dist(FFFF)F

    move-result v3

    const/4 v7, 0x7

    const-string p3, "#f0f0f0"

    const/4 v7, 0x1

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    const-string p3, "#d2d2d2"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const/4 v7, 0x1

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object v0, p2

    const/4 v7, 0x3

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v7, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea1:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    const/4 v7, 0x6

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea1:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeAreaPadding:F

    const/high16 p3, 0x40400000    # 3.0f

    const/4 v7, 0x7

    mul-float v0, p2, p3

    const/high16 v1, 0x40000000    # 2.0f

    const/4 v7, 0x3

    mul-float p2, p2, v1

    invoke-virtual {p1, v0, p2}, Landroid/graphics/RectF;->inset(FF)V

    const/4 v7, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->shapeArea:Landroid/graphics/RectF;

    const/4 v7, 0x0

    iget p2, p2, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->getWidth()I

    move-result v0

    const/4 v7, 0x6

    int-to-float v0, v0

    const/4 v7, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->getHeight()I

    move-result v2

    const/4 v7, 0x1

    int-to-float v2, v2

    const/4 v7, 0x5

    invoke-virtual {p1, p2, p4, v0, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/4 v7, 0x2

    const/high16 p2, 0x40a00000    # 5.0f

    div-float/2addr p1, p2

    mul-float p1, p1, p3

    const/high16 p2, 0x40800000    # 4.0f

    const/4 v7, 0x5

    div-float p2, p1, p2

    mul-float p2, p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    invoke-virtual {p3, p4, p4}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    invoke-virtual {p3, p1, p4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    div-float/2addr p1, v1

    invoke-virtual {p3, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v7, 0x2

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorPath:Landroid/graphics/Path;

    const/4 v7, 0x7

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorArea:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    const/4 v7, 0x4

    sub-float/2addr p4, p1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->indicatorArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    div-float/2addr p2, v1

    const/4 v7, 0x7

    sub-float/2addr p1, p2

    const/4 v7, 0x7

    invoke-virtual {p3, p4, p1}, Landroid/graphics/Path;->offset(FF)V

    return-void
.end method

.method public setChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;)V
    .registers 3

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->changeListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;

    return-void
.end method

.method public setCurrShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->currentShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v1, 0x3

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->invalidate()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->val$context:Landroid/content/Context;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;

    const/4 v2, 0x7

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;)V

    invoke-direct {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;)V

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->show()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId.AnonymousClass1.C00111 (com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId$1$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onShapePicked(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;

    const/4 v1, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->currentShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    const/4 v1, 0x4

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->changeListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->changeListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;

    const/4 v1, 0x7

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;->onShapeChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    :cond_20
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;

    const/4 v1, 0x4

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->invalidate()V

    const/4 v1, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId.shapeChangeEvent (com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId$shapeChangeEvent)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "shapeChangeEvent"
.end annotation


# virtual methods
.method public abstract onShapeChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
.end method
