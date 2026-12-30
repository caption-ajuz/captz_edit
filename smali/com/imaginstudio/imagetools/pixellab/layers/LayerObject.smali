###### Class com.imaginstudio.imagetools.pixellab.layers.LayerObject (com.imaginstudio.imagetools.pixellab.layers.LayerObject)
.class public Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;
.super Landroid/view/View;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;,
        Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
    }
.end annotation


# static fields
.field static final autoScrollVelocity:F


# instance fields
.field bmpBorderPaint:Landroid/graphics/Paint;

.field bmpPaint:Landroid/graphics/Paint;

.field bounds:Landroid/graphics/RectF;

.field buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

.field buttonsArea:Landroid/graphics/RectF;

.field buttonsColorFilter:Landroid/graphics/ColorFilter;

.field checkMarkBounds:Landroid/graphics/RectF;

.field checkMarkPath:Landroid/graphics/Path;

.field checked:Z

.field checkers:Landroid/graphics/drawable/Drawable;

.field contentArea:Landroid/graphics/RectF;

.field dY:F

.field deleteButton:Landroid/graphics/RectF;

.field deleteDrawable:Landroid/graphics/drawable/Drawable;

.field dragArea:Landroid/graphics/RectF;

.field private dragCirclesRadii:F

.field drawableBounds:Landroid/graphics/RectF;

.field editButton:Landroid/graphics/RectF;

.field editDrawable:Landroid/graphics/drawable/Drawable;

.field hideButton:Landroid/graphics/RectF;

.field hideDrawable:Landroid/graphics/drawable/Drawable;

.field layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

.field lockButton:Landroid/graphics/RectF;

.field lockDrawable:Landroid/graphics/drawable/Drawable;

.field padding:I

.field paddingBg:I

.field pntBg:Landroid/graphics/Paint;

.field pntButtonsBg:Landroid/graphics/Paint;

.field pntDrag:Landroid/graphics/Paint;

.field pntSelectBg:Landroid/graphics/Paint;

.field pntSelectBorder:Landroid/graphics/Paint;

.field pntSelectCheck:Landroid/graphics/Paint;

.field pntSeparator:Landroid/graphics/Paint;

.field previousY:F

.field public reference:Ljava/lang/String;

.field referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

.field scrollAnimation:Landroid/animation/AnimatorSet;

.field selectButton:Landroid/graphics/RectF;

.field selectButtonCenter:Landroid/graphics/PointF;

.field selectButtonRadius:F

.field selectionMode:Z

.field textView:Landroid/widget/TextView;

.field textViewNeedsRedraw:Z

.field touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x96

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    int-to-float v0, v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->autoScrollVelocity:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Z)V
    .registers 10

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 p1, 0x3

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->padding:I

    const/4 v1, 0x4

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->paddingBg:I

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntBg:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBg:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const-string v2, "#68768a"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const-string v2, "#e37b7b"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    new-instance v1, Landroid/graphics/RectF;

    const/16 v2, 0x1e

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    sget-object p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p4

    if-eqz p4, :cond_cf

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p3, v1, :cond_c0

    invoke-virtual {p4, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setLayersListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;)V

    goto :goto_cf

    :cond_c0
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p3, v1, :cond_cf

    invoke-virtual {p4, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLayersListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;)V

    :cond_cf
    :goto_cf
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    const/16 p3, 0xe6

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    const-string p3, "#aa000000"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f070090

    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f07014a

    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f070149

    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f07014d

    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f07014e

    invoke-static {p2, p3}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntBg:Landroid/graphics/Paint;

    const-string p3, "#f4f4f4"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    const-string p3, "#cfcfcf"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    const-string p3, "#918d91"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    const-string p3, "#d1d1d1"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    const-string p3, "#6d6d6d"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBg:Landroid/graphics/Paint;

    const-string p3, "#dddddd"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    const-string p3, "#2d939c"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private clickAll()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_10

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v2, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->selectMe()V

    goto :goto_1c

    :cond_10
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x5

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->selectMe()V

    :cond_1c
    :goto_1c
    return-void
.end method

.method private clickDelete()V
    .registers 6

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    const/4 v4, 0x4

    if-eqz v0, :cond_12

    const/4 v4, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectByReference(Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/lang/String;Z)V

    :cond_12
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    invoke-interface {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;->deleteMyView(Landroid/view/View;)V

    return-void
.end method

.method private clickEdit()V
    .registers 6

    const/4 v4, 0x3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickAll()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    if-eqz v0, :cond_2f

    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_30

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getLocationInWindow([I)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    const/4 v4, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    invoke-virtual {v2, v1}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    const/4 v4, 0x2

    const/4 v2, 0x0

    aget v2, v0, v2

    const/4 v3, 0x0

    const/4 v3, 0x1

    aget v0, v0, v3

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Rect;->offset(II)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    const/4 v4, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-interface {v0, p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;->clickedEditButton(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V

    :cond_2f
    return-void

    :array_30
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method private clickHide()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_13

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isHidden()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setHidden(Z)V

    goto :goto_28

    :cond_13
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x4

    if-ne v0, v1, :cond_28

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v2, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isHidden()Z

    move-result v1

    const/4 v2, 0x7

    xor-int/lit8 v1, v1, 0x1

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setHidden(Z)V

    :cond_28
    :goto_28
    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    const/4 v2, 0x4

    return-void
.end method

.method private clickLock()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x5

    if-ne v0, v1, :cond_16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isLocked()Z

    move-result v1

    const/4 v2, 0x6

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLocked(Z)V

    goto :goto_28

    :cond_16
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_28

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isLocked()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setLocked(Z)V

    :cond_28
    :goto_28
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    return-void
.end method

.method private clickSelect()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    const/4 v1, 0x4

    return-void
.end method

.method private drawDragArea(Landroid/graphics/Canvas;)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    add-float/2addr v0, v1

    const/4 v1, 0x0

    :goto_8
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    const/4 v6, 0x0

    cmpg-float v2, v0, v2

    const/4 v6, 0x6

    if-gez v2, :cond_5a

    const/4 v6, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    const/4 v6, 0x7

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x3e800000    # 0.25f

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    const/4 v6, 0x4

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float v4, v4, v3

    add-float/2addr v2, v4

    const/4 v6, 0x1

    const/high16 v3, 0x3fc00000    # 1.5f

    if-eqz v1, :cond_32

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    const/4 v6, 0x7

    div-float/2addr v4, v3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_32
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    const/4 v6, 0x4

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/4 v6, 0x4

    const/high16 v4, 0x3f400000    # 0.75f

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    const/4 v6, 0x4

    mul-float v5, v5, v4

    const/4 v6, 0x2

    add-float/2addr v2, v5

    if-eqz v1, :cond_50

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    div-float/2addr v4, v3

    const/4 v6, 0x0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_50
    const/high16 v2, 0x40000000    # 2.0f

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    mul-float v3, v3, v2

    add-float/2addr v0, v3

    xor-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_5a
    return-void
.end method

.method private drawSeparator(Landroid/graphics/Canvas;)V
    .registers 12

    const/4 v9, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/4 v9, 0x7

    const/4 v7, 0x0

    mul-float v1, v1, v7

    const/4 v9, 0x4

    add-float v3, v0, v1

    const/4 v9, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->left:F

    const/4 v9, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    const/4 v9, 0x0

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/4 v9, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/4 v9, 0x3

    const/high16 v8, 0x3f800000    # 1.0f

    mul-float v1, v1, v8

    add-float v5, v0, v1

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    move-object v1, p1

    const/4 v9, 0x1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    if-nez v0, :cond_8b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/4 v9, 0x0

    mul-float v1, v1, v7

    const/4 v9, 0x6

    add-float v3, v0, v1

    const/4 v9, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    const/4 v9, 0x0

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    const/4 v9, 0x4

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/4 v9, 0x4

    mul-float v1, v1, v8

    add-float v5, v0, v1

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    const/4 v9, 0x7

    iget v4, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    const/4 v9, 0x5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_8b
    return-void
.end method

.method public static pxToDp(F)I
    .registers 3

    const/4 v1, 0x0

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/4 v1, 0x4

    div-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private requestNoIntercept()V
    .registers 4

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v2, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    const/4 v2, 0x6

    if-eqz v0, :cond_15

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    const/4 v1, 0x3

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    :cond_15
    return-void
.end method


# virtual methods
.method cancelAnimation()V
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_8
    return-void
.end method

.method drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V
    .registers 4

    if-eqz p1, :cond_6

    const/4 v0, 0x6

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_6
    return-void
.end method

.method drawShapeBmp(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .registers 11

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/4 v6, 0x1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v0, p0

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->fitRect(IILandroid/graphics/RectF;ZZ)Landroid/graphics/RectF;

    move-result-object p3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v0

    if-eqz v0, :cond_45

    const/4 v6, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkers:Landroid/graphics/drawable/Drawable;

    iget v1, p3, Landroid/graphics/RectF;->left:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    const/4 v6, 0x5

    double-to-int v1, v1

    iget v2, p3, Landroid/graphics/RectF;->top:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget v3, p3, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    const/4 v6, 0x7

    double-to-int v3, v3

    iget v4, p3, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_45
    const/4 v6, 0x0

    const/4 v0, 0x0

    const/4 v6, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v6, 0x1

    return-void
.end method

.method durationFromDistance(I)J
    .registers 9

    const/4 v6, 0x6

    const/4 v0, 0x2

    if-ge p1, v0, :cond_8

    const-wide/16 v0, 0x0

    const/4 v6, 0x7

    return-wide v0

    :cond_8
    const-wide/16 v0, 0xc8

    const-wide/16 v0, 0xc8

    int-to-float p1, p1

    const/4 v6, 0x7

    sget v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->autoScrollVelocity:F

    div-float/2addr p1, v2

    const/4 v6, 0x1

    float-to-long v2, p1

    const-wide/16 v4, 0x3e8

    mul-long v2, v2, v4

    const/4 v6, 0x7

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method fitRect(IILandroid/graphics/RectF;ZZ)Landroid/graphics/RectF;
    .registers 9

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v2, 0x6

    int-to-float p1, p1

    const/4 v2, 0x1

    div-float/2addr v0, p1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    const/4 v2, 0x3

    int-to-float p2, p2

    div-float/2addr v1, p2

    const/4 v2, 0x4

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v2, 0x7

    new-instance v1, Landroid/graphics/RectF;

    mul-float p1, p1, v0

    mul-float p2, p2, v0

    const/4 v0, 0x0

    invoke-direct {v1, v0, v0, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz p4, :cond_2b

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    const/4 v2, 0x4

    goto :goto_31

    :cond_2b
    const/4 v2, 0x1

    iget p1, p3, Landroid/graphics/RectF;->left:F

    const/4 v2, 0x1

    iget p2, v1, Landroid/graphics/RectF;->left:F

    :goto_31
    sub-float/2addr p1, p2

    if-eqz p5, :cond_3f

    const/4 v2, 0x6

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    const/4 v2, 0x7

    goto :goto_44

    :cond_3f
    iget p2, p3, Landroid/graphics/RectF;->top:F

    const/4 v2, 0x1

    iget p3, v1, Landroid/graphics/RectF;->top:F

    :goto_44
    sub-float/2addr p2, p3

    const/4 v2, 0x3

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v2, 0x6

    return-object v1
.end method

.method public imageChanged(Z)V
    .registers 3

    const/4 v0, 0x5

    if-nez p1, :cond_7

    const/4 v0, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->postInvalidate()V

    :cond_7
    return-void
.end method

.method initTextView()V
    .registers 6

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    if-nez v0, :cond_9

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    if-nez v0, :cond_6d

    :cond_9
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    const/4 v4, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v1, :cond_22

    const/4 v4, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x7

    goto :goto_25

    :cond_22
    const/4 v4, 0x3

    const-string v1, "empty"

    :goto_25
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_37

    const/4 v4, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_37
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    const/4 v4, 0x7

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    const/4 v4, 0x3

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    const/4 v4, 0x3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/4 v4, 0x0

    float-to-int v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    const/4 v4, 0x3

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    float-to-int v2, v2

    const/4 v4, 0x7

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/widget/TextView;->layout(IIII)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, v3, v3}, Landroid/widget/TextView;->measure(II)V

    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    :cond_6d
    const/4 v4, 0x5

    return-void
.end method

.method initializeRect()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    const/4 v1, 0x4

    if-nez v0, :cond_c

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    :cond_c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    if-nez v0, :cond_18

    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x3

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    :cond_18
    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    const/4 v1, 0x5

    if-nez v0, :cond_26

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    :cond_26
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    if-nez v0, :cond_33

    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    const/4 v1, 0x1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    :cond_33
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    const/4 v1, 0x5

    if-nez v0, :cond_41

    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x1

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    const/4 v1, 0x6

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    :cond_41
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    if-nez v0, :cond_4c

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    :cond_4c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    if-nez v0, :cond_58

    const/4 v1, 0x2

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    :cond_58
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    const/4 v1, 0x5

    if-nez v0, :cond_64

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    :cond_64
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    const/4 v1, 0x2

    if-nez v0, :cond_71

    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    :cond_71
    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    if-nez v0, :cond_7e

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    const/4 v1, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    :cond_7e
    const/4 v1, 0x1

    return-void
.end method

.method public isChecked()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    return v0
.end method

.method isObjectHidden()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isHidden()Z

    move-result v0

    return v0

    :cond_d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x3

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v2, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isHidden()Z

    move-result v0

    const/4 v2, 0x2

    return v0

    :cond_1d
    const/4 v2, 0x5

    const/4 v0, 0x0

    const/4 v2, 0x0

    return v0
.end method

.method isObjectLocked()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_e

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isLocked()Z

    move-result v0

    return v0

    :cond_e
    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isLocked()Z

    move-result v0

    return v0

    :cond_1c
    const/4 v0, 0x0

    const/4 v2, 0x5

    return v0
.end method

.method isObjectSelected()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v0

    return v0

    :cond_d
    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_1b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v0

    return v0

    :cond_1b
    const/4 v0, 0x0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 8

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_9

    return-void

    :cond_9
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isObjectSelected()Z

    move-result v0

    const/4 v5, 0x1

    if-eqz v0, :cond_19

    const-string v0, "#2196f3"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    :cond_19
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v5, 0x5

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDragArea(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    if-nez v0, :cond_b0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_5e

    const/4 v1, 0x2

    const/4 v1, 0x2

    const/4 v5, 0x6

    if-eq v0, v1, :cond_55

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4c

    const/4 v5, 0x7

    const/4 v1, 0x4

    const/4 v5, 0x5

    if-eq v0, v1, :cond_43

    goto :goto_66

    :cond_43
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    const/4 v5, 0x5

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_66

    :cond_4c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    const/4 v5, 0x2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_66

    :cond_55
    const/4 v5, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_66

    :cond_5e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_66
    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isObjectHidden()Z

    move-result v0

    const/4 v5, 0x5

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_88

    :cond_80
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :goto_88
    const/4 v5, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isObjectLocked()Z

    move-result v0

    if-eqz v0, :cond_9a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

    const/4 v5, 0x6

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    const/4 v5, 0x3

    goto :goto_a3

    :cond_9a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    const/4 v5, 0x2

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :goto_a3
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v5, 0x4

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    const/4 v5, 0x4

    goto :goto_e9

    :cond_b0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v5, 0x2

    const v1, 0x3e4ccccd    # 0.2f

    mul-float v0, v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne v1, v2, :cond_d3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonCenter:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonRadius:F

    const/4 v5, 0x0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_d3
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    const/4 v5, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v5, 0x7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    const/4 v5, 0x3

    if-eqz v0, :cond_e9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_e9
    :goto_e9
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawSeparator(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v5, 0x5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_109

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v5, 0x3

    if-eqz v0, :cond_13a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    const/4 v5, 0x3

    invoke-virtual {p0, p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawShapeBmp(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    goto :goto_13a

    :cond_109
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_13a

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->initTextView()V

    const/4 v5, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    const/4 v5, 0x3

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v5, 0x2

    sub-float/2addr v2, v0

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_13a
    :goto_13a
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 9

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->initializeRect()V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    const/4 v3, 0x5

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->paddingBg:I

    int-to-float p3, p3

    const/4 v3, 0x0

    sub-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    const/4 v3, 0x6

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    const/4 v3, 0x6

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const/4 v3, 0x5

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    sub-float/2addr p3, p4

    add-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->left:F

    const/4 v3, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    const/4 v3, 0x7

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iput p2, p1, Landroid/graphics/RectF;->right:F

    const/4 v3, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    const/4 v3, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    const/4 v3, 0x6

    const p3, 0x3df5c28f    # 0.12f

    mul-float p2, p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->left:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    const/4 v3, 0x5

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    const/4 v3, 0x6

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    const/4 v3, 0x4

    iget p2, p2, Landroid/graphics/RectF;->left:F

    const/4 v3, 0x0

    iput p2, p1, Landroid/graphics/RectF;->right:F

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    const/4 v3, 0x2

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    const/4 v3, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    const/4 v3, 0x3

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p2

    const/4 v3, 0x5

    const/high16 p3, 0x3f000000    # 0.5f

    mul-float p2, p2, p3

    const/4 v3, 0x6

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    const/4 v3, 0x1

    iget p4, p4, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, p4

    iput p2, p1, Landroid/graphics/RectF;->right:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    const/4 v3, 0x5

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p2

    const/4 v3, 0x3

    mul-float p2, p2, p3

    const/4 v3, 0x7

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x7

    add-float/2addr p2, p4

    const/4 v3, 0x4

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    const/4 v3, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->right:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result p4

    const/4 v3, 0x5

    mul-float p4, p4, p3

    sub-float/2addr p2, p4

    const/4 v3, 0x3

    iput p2, p1, Landroid/graphics/RectF;->left:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    const/4 v3, 0x7

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    const/4 v3, 0x1

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    const/4 v3, 0x2

    mul-float p4, p4, p3

    sub-float/2addr p2, p4

    const/4 v3, 0x6

    iput p2, p1, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const p4, 0x3eb33333    # 0.35f

    mul-float p3, p3, p4

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    const/4 v3, 0x6

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    const/4 v3, 0x5

    mul-float v0, v0, p4

    add-float/2addr p3, v0

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    const/4 v3, 0x0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v3, 0x7

    const v1, 0x3f266666    # 0.65f

    const/4 v3, 0x2

    mul-float v0, v0, v1

    const/4 v3, 0x5

    add-float/2addr p4, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    const/4 v3, 0x2

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    const/4 v3, 0x7

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/4 v3, 0x5

    mul-float v2, v2, v1

    const/4 v3, 0x3

    add-float/2addr v0, v2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    new-instance p1, Landroid/graphics/PointF;

    const/4 v3, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    const/4 v3, 0x2

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    const/4 v3, 0x1

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonCenter:Landroid/graphics/PointF;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const p2, 0x3f8ccccd    # 1.1f

    mul-float p1, p1, p2

    const/4 v3, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonRadius:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    const/4 v3, 0x0

    iget p2, p2, Landroid/graphics/RectF;->right:F

    const/4 v3, 0x3

    iput p2, p1, Landroid/graphics/RectF;->left:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    const/4 v3, 0x7

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    const/4 v3, 0x2

    iget p2, p2, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x4

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    const/4 v3, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    const/4 v3, 0x7

    iget p2, p2, Landroid/graphics/RectF;->left:F

    const/4 v3, 0x0

    iput p2, p1, Landroid/graphics/RectF;->right:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    const/4 v3, 0x7

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    iput p2, p1, Landroid/graphics/RectF;->top:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    const/4 v3, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    const/4 v3, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v3, 0x3

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->padding:I

    int-to-float p3, p2

    int-to-float p2, p2

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RectF;->inset(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    const/4 v3, 0x3

    const/high16 p2, 0x41900000    # 18.0f

    div-float/2addr p1, p2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    const/4 v3, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    const/4 v3, 0x7

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const/4 v3, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    const/4 v3, 0x6

    const/4 p2, 0x2

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    const/4 v3, 0x4

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    const/4 v3, 0x5

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RectF;->inset(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const/4 v3, 0x2

    const p4, 0x3e0b4396    # 0.136f

    mul-float p3, p3, p4

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    const/4 v3, 0x3

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    const v0, 0x3ed78d50    # 0.421f

    const/4 v3, 0x3

    mul-float p4, p4, v0

    add-float/2addr p3, p4

    const/4 v3, 0x3

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    const/4 v3, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const p4, 0x3ed47ae1    # 0.415f

    const/4 v3, 0x5

    mul-float p3, p3, p4

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    const/4 v3, 0x3

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    const/4 v3, 0x3

    const v0, 0x3f31a9fc    # 0.694f

    mul-float p4, p4, v0

    add-float/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    const/4 v3, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const p4, 0x3f58d4fe    # 0.847f

    const/4 v3, 0x4

    mul-float p3, p3, p4

    const/4 v3, 0x6

    add-float/2addr p2, p3

    const/4 v3, 0x1

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x0

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    const v0, 0x3e86a7f0    # 0.263f

    const/4 v3, 0x6

    mul-float p4, p4, v0

    add-float/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    const/4 v3, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    const/4 v3, 0x7

    const/4 p2, 0x5

    const/4 v3, 0x5

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    const/4 v3, 0x3

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RectF;->inset(FF)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_bd

    const/4 v6, 0x7

    if-eq v1, v3, :cond_39

    const/4 v4, 0x2

    if-eq v1, v4, :cond_19

    const/4 v6, 0x5

    const/4 v0, 0x3

    if-eq v1, v0, :cond_39

    goto/16 :goto_102

    :cond_19
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x6

    if-ne p1, v1, :cond_102

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->requestNoIntercept()V

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->previousY:F

    sub-float p1, v0, p1

    const/4 v6, 0x5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dY:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result p1

    const/4 v6, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dY:F

    add-float/2addr p1, v1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setConfinedY(F)V

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->previousY:F

    goto/16 :goto_102

    :cond_39
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v6, 0x2

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v6, 0x6

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v6, 0x4

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v4, 0x12c

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v6, 0x1

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v6, 0x3

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x3

    if-ne v0, v1, :cond_6d

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->cancelAnimation()V

    const/4 v6, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    const/4 v6, 0x4

    if-eqz v0, :cond_6d

    invoke-interface {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;->dragLayerFinish(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;)V

    :cond_6d
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->updateTouchMode(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_b5

    const/4 v6, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_7e

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickDelete()V

    goto :goto_b5

    :cond_7e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_88

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickHide()V

    goto :goto_b5

    :cond_88
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x3

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x1

    if-ne p1, v0, :cond_94

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickLock()V

    goto :goto_b5

    :cond_94
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_9e

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickEdit()V

    goto :goto_b5

    :cond_9e
    const/4 v6, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x5

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_aa

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickSelect()V

    goto :goto_b5

    :cond_aa
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x1

    if-ne p1, v0, :cond_b5

    const/4 v6, 0x6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickAll()V

    :cond_b5
    :goto_b5
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_102

    :cond_bd
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->updateTouchMode(Landroid/view/MotionEvent;)Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v1, :cond_f1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bringToFront()V

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->previousY:F

    const/4 p1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dY:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const v0, 0x3f333333    # 0.7f

    const/4 v6, 0x2

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    const-wide/16 v0, 0xc8

    const/4 v6, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v6, 0x2

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_f1
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x0

    if-eq p1, v0, :cond_102

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x6

    if-eq p1, v0, :cond_102

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    :cond_102
    :goto_102
    return v3
.end method

.method public selectionChanged(Z)V
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->postInvalidate()V

    return-void
.end method

.method setConfinedY(F)V
    .registers 14

    const/4 v11, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->cancelAnimation()V

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v11, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v1, v2

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v3

    const/4 v11, 0x2

    add-int/2addr v2, v3

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sub-int/2addr v2, v3

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    sub-int/2addr v2, v3

    int-to-float v3, v1

    const/4 v11, 0x3

    const/4 v4, 0x2

    const-string v5, "Y"

    const-string v6, "scrollY"

    const/4 v7, 0x7

    const/4 v7, 0x1

    const/4 v8, 0x0

    cmpg-float v9, p1, v3

    if-gtz v9, :cond_9c

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    sget p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    sub-int/2addr v1, p1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v11, 0x5

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    sub-int/2addr v2, v8

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v11, 0x2

    new-array v3, v7, [I

    aput v8, v3, v8

    const/4 v11, 0x3

    invoke-static {v0, v6, v3}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const/4 v11, 0x4

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const/4 v11, 0x3

    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    const/4 v11, 0x0

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-array v2, v7, [F

    const/4 v11, 0x2

    int-to-float p1, p1

    aput p1, v2, v8

    invoke-static {p0, v5, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const/4 v11, 0x6

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v1

    const/4 v11, 0x6

    invoke-virtual {p1, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    const/4 v11, 0x2

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    const/4 v11, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    new-array v2, v4, [Landroid/animation/Animator;

    const/4 v11, 0x7

    aput-object v0, v2, v8

    aput-object p1, v2, v7

    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    const/4 v11, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    const/4 v11, 0x0

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    const/4 v11, 0x7

    goto/16 :goto_12d

    :cond_9c
    int-to-float v1, v2

    cmpl-float v3, p1, v1

    if-ltz v3, :cond_12a

    const/4 v11, 0x2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getHeight()I

    move-result p1

    const/4 v11, 0x4

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const/4 v11, 0x4

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    const/4 v11, 0x1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getHeight()I

    move-result v1

    const/4 v11, 0x7

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sub-int/2addr v1, v3

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    sub-int/2addr v1, v3

    sub-int v2, v1, v2

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    const/4 v11, 0x4

    sub-int v3, p1, v3

    const/4 v11, 0x0

    invoke-static {v8, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-array v9, v7, [I

    aput p1, v9, v8

    invoke-static {v0, v6, v9}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const/4 v11, 0x2

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v9

    const/4 v11, 0x3

    invoke-virtual {p1, v9, v10}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    const/4 v11, 0x3

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    const/4 v11, 0x3

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-array v0, v7, [F

    const/4 v11, 0x6

    int-to-float v1, v1

    aput v1, v0, v8

    invoke-static {p0, v5, v0}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v1

    const/4 v11, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/LinearInterpolator;

    const/4 v11, 0x6

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    new-array v2, v4, [Landroid/animation/Animator;

    aput-object p1, v2, v8

    aput-object v0, v2, v7

    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_12d

    :cond_12a
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    :goto_12d
    return-void
.end method

.method setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V
    .registers 7

    if-eqz p1, :cond_40

    if-nez p2, :cond_5

    goto :goto_40

    :cond_5
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    const/4 v3, 0x7

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    const/4 v3, 0x3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/4 v3, 0x3

    sub-float/2addr v1, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    const/4 v3, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    const/4 v3, 0x5

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    const/4 v3, 0x4

    sub-float/2addr p2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v1, p2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    float-to-int p2, p2

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    float-to-int v0, v0

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    float-to-int v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    float-to-int v2, v2

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_40
    :goto_40
    const/4 v3, 0x5

    return-void
.end method

.method public setLayerActionListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    return-void
.end method

.method public setSelectionMode(Z)V
    .registers 4

    const/4 v1, 0x1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    const/4 v1, 0x5

    return-void
.end method

.method public textChanged()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->postInvalidate()V

    return-void
.end method

.method updateTouchMode(Landroid/view/MotionEvent;)Z
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v4, 0x7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_d9

    const/4 v4, 0x2

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    const/4 v4, 0x4

    if-eqz v1, :cond_56

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_36

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v4, 0x4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    const/4 v4, 0x4

    if-eqz v1, :cond_36

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v4, 0x0

    goto/16 :goto_dd

    :cond_36
    const/4 v4, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v4, 0x6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v4, 0x6

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_4f

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto/16 :goto_dd

    :cond_4f
    const/4 v4, 0x3

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto/16 :goto_dd

    :cond_56
    const/4 v4, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_72

    const/4 v4, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v4, 0x3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    const/4 v4, 0x6

    if-eqz v1, :cond_72

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_dd

    :cond_72
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    const/4 v4, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_8a

    const/4 v4, 0x4

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v4, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_dd

    :cond_8a
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    const/4 v4, 0x7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_a2

    const/4 v4, 0x6

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_dd

    :cond_a2
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v4, 0x3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    const/4 v4, 0x5

    if-eqz v1, :cond_ba

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v4, 0x4

    goto :goto_dd

    :cond_ba
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    const/4 v4, 0x5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    const/4 v4, 0x4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/4 v4, 0x1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_d3

    const/4 v4, 0x3

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_dd

    :cond_d3
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v4, 0x1

    goto :goto_dd

    :cond_d9
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    :goto_dd
    const/4 v4, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne v0, p1, :cond_e5

    const/4 p1, 0x1

    const/4 v4, 0x2

    goto :goto_e7

    :cond_e5
    const/4 v4, 0x2

    const/4 p1, 0x0

    :goto_e7
    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.layers.LayerObject.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.layers.LayerObject$1)
.class synthetic Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->values()[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I

    :try_start_9
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_14

    :catch_14
    :try_start_14
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2a
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_35
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_35} :catch_35

    :catch_35
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.layers.LayerObject.OnLayerAction (com.imaginstudio.imagetools.pixellab.layers.LayerObject$OnLayerAction)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnLayerAction"
.end annotation


# virtual methods
.method public abstract clickedEditButton(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V
.end method

.method public abstract deleteMyView(Landroid/view/View;)V
.end method

.method public abstract dragLayerFinish(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.layers.LayerObject.TouchMode (com.imaginstudio.imagetools.pixellab.layers.LayerObject$TouchMode)
.class final enum Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "TouchMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;


# direct methods
.method static constructor <clinit>()V
    .registers 10

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v1, 0x0

    const-string v2, "none"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x1

    const-string v3, "drag"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v3, 0x2

    const-string v4, "click_all"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v4, 0x3

    const-string v5, "click_delete"

    invoke-direct {v0, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v5, 0x4

    const-string v6, "click_hide"

    invoke-direct {v0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v6, 0x5

    const-string v7, "click_edit"

    invoke-direct {v0, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v7, 0x6

    const-string v8, "click_lock"

    invoke-direct {v0, v8, v7}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v8, 0x7

    const-string v9, "click_select"

    invoke-direct {v0, v9, v8}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/16 v0, 0x8

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v9, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v9, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v1, v0, v3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v1, v0, v4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v1, v0, v5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v1, v0, v6

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v1, v0, v7

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    aput-object v1, v0, v8

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x2

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v1, 0x3

    return-object v0
.end method
