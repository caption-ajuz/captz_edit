###### Class com.imaginstudio.imagetools.pixellab.textContainer (com.imaginstudio.imagetools.pixellab.textContainer)
.class public Lcom/imaginstudio/imagetools/pixellab/textContainer;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;,
        Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;,
        Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;
    }
.end annotation


# static fields
.field public static final AB:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

.field static final abLength:I

.field static rnd:Ljava/security/SecureRandom;


# instance fields
.field public curr_id:I

.field public curr_id_shape:I

.field lastInserted:I

.field lastInserted_shape:I

.field layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

.field mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

.field public shapes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;",
            ">;"
        }
    .end annotation
.end field

.field public texts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;",
            ">;"
        }
    .end annotation
.end field

.field touchDownId:I

.field public willResize:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->rnd:Ljava/security/SecureRandom;

    const/16 v0, 0x3e

    sput v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->abLength:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 p1, -0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setClipChildren(Z)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setLayerType(ILandroid/graphics/Paint;)V

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setDrawingCacheEnabled(Z)V

    return-void
.end method

.method private clickedNothing()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    const/4 v1, 0x4

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    return-void
.end method

.method private getCurrentOrFirstShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v2, 0x6

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v2, 0x5

    if-lez v0, :cond_2c

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1d

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v2, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x3

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    goto :goto_29

    :cond_1d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v1, 0x2

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_29
    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    goto :goto_2e

    :cond_2c
    const/4 v2, 0x5

    const/4 v0, 0x0

    :goto_2e
    return-object v0
.end method

.method private getCurrentOrFirstText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    const/4 v2, 0x7

    if-lez v0, :cond_2f

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x2

    const/4 v1, -0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_1e

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v2, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x4

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x2

    goto :goto_2a

    :cond_1e
    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_2a
    const/4 v2, 0x0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v2, 0x4

    goto :goto_31

    :cond_2f
    const/4 v2, 0x3

    const/4 v0, 0x0

    :goto_31
    return-object v0
.end method

.method private getObjectsBoundingBox(Ljava/util/ArrayList;)Landroid/graphics/RectF;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v8, 0x5

    const/high16 v1, -0x31000000

    const/high16 v2, 0x4f000000

    const/high16 v1, 0x4f000000

    const/high16 v3, -0x31000000

    const/4 v8, 0x5

    const/high16 v4, -0x31000000

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v8, 0x5

    if-eqz v5, :cond_8e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x4

    check-cast v5, Ljava/lang/Integer;

    const/4 v8, 0x1

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v8, 0x2

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x6

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v6, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const/4 v8, 0x0

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_16

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v6

    cmpg-float v6, v6, v2

    if-gez v6, :cond_52

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v2

    :cond_52
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v6

    cmpg-float v6, v6, v1

    const/4 v8, 0x5

    if-gez v6, :cond_5f

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v1

    :cond_5f
    const/4 v8, 0x5

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v6

    const/4 v8, 0x7

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    add-float/2addr v6, v7

    const/4 v8, 0x5

    cmpl-float v6, v6, v3

    const/4 v8, 0x5

    if-lez v6, :cond_77

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v3

    const/4 v8, 0x1

    iget v6, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    const/4 v8, 0x6

    add-float/2addr v3, v6

    :cond_77
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v6

    const/4 v8, 0x3

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v6, v7

    const/4 v8, 0x2

    cmpl-float v6, v6, v4

    const/4 v8, 0x2

    if-lez v6, :cond_16

    const/4 v8, 0x6

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v4

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v4, v5

    goto :goto_16

    :cond_8e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v8, 0x1

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_99
    :goto_99
    const/4 v8, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v8, 0x2

    if-eqz v5, :cond_113

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x3

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v8, 0x4

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v6, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    const/4 v8, 0x3

    if-eqz v6, :cond_99

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v6

    const/4 v8, 0x4

    cmpg-float v6, v6, v2

    const/4 v8, 0x1

    if-gez v6, :cond_d6

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v2

    :cond_d6
    const/4 v8, 0x6

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v6

    const/4 v8, 0x3

    cmpg-float v6, v6, v1

    if-gez v6, :cond_e4

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v1

    :cond_e4
    const/4 v8, 0x1

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v6

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    const/4 v8, 0x7

    int-to-float v7, v7

    const/4 v8, 0x2

    add-float/2addr v6, v7

    cmpl-float v6, v6, v3

    if-lez v6, :cond_fc

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v3

    const/4 v8, 0x6

    iget v6, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v6, v6

    add-float/2addr v3, v6

    :cond_fc
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v6

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v7, v7

    add-float/2addr v6, v7

    cmpl-float v6, v6, v4

    if-lez v6, :cond_99

    const/4 v8, 0x4

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v4

    const/4 v8, 0x7

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    goto :goto_99

    :cond_113
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1, v2, v1, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static getRandomString(I)Ljava/lang/String;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p0, :cond_22

    const/4 v4, 0x2

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->rnd:Ljava/security/SecureRandom;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->abLength:I

    invoke-virtual {v2, v3}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v2

    const/4 v4, 0x6

    const-string v3, "KLsBt35v1RN9Jmj4ryQITX6osPgO27qZCWfcdapAHhu0kVeUiGlEzSxnDbwMYF"

    const-string v3, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/4 v4, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v4, 0x2

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private msg(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x5

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private passEventTo(Landroid/view/MotionEvent;I)V
    .registers 6

    if-ltz p2, :cond_1c

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v0

    if-ge p2, v0, :cond_1c

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x6

    invoke-direct {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;-><init>(Landroid/view/MotionEvent;Landroid/view/View;)V

    const/4 v2, 0x3

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z

    :cond_1c
    return-void
.end method

.method private passEventToAll(Landroid/view/MotionEvent;)I
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;-><init>()V

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_c
    if-ltz v1, :cond_27

    const/4 v3, 0x5

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->updateWith(Landroid/view/MotionEvent;Landroid/view/View;)V

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x7

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_24

    return v1

    :cond_24
    add-int/lit8 v1, v1, -0x1

    goto :goto_c

    :cond_27
    const/4 v3, 0x2

    const/4 p1, -0x1

    return p1
.end method

.method private removeCurrent()V
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeText(IZ)V

    return-void
.end method

.method private removeCurrentShape()V
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeShape(IZ)V

    return-void
.end method

.method private removeShape(IZ)V
    .registers 9

    const/4 v0, -0x1

    if-eq p1, v0, :cond_49

    const/4 v5, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_25

    const/4 v5, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    const/4 v5, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-interface {v3, v2, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeDelete(Landroid/os/Bundle;ILjava/lang/String;)V

    :cond_25
    const/4 v5, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x7

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;Z)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v5, 0x6

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v5, 0x6

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v5, 0x1

    if-ne p1, p2, :cond_49

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    :cond_49
    const/4 v5, 0x2

    return-void
.end method

.method private removeText(IZ)V
    .registers 9

    const/4 v0, -0x1

    if-eq p1, v0, :cond_46

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_24

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x7

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-interface {v3, v2, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextDelete(Landroid/os/Bundle;ILjava/lang/String;)V

    :cond_24
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x5

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;Z)V

    const/4 v5, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v5, 0x4

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-ne p1, p2, :cond_46

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    :cond_46
    return-void
.end method


# virtual methods
.method public addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;
    .registers 18

    move-object v0, p0

    move-object v0, p0

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v1, 0x3

    const/4 v1, 0x5

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object v2, v9

    move v4, p1

    move-object v5, p2

    move/from16 v6, p6

    move/from16 v6, p6

    move/from16 v7, p7

    move-object v8, v1

    invoke-direct/range {v2 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;FFLjava/lang/String;)V

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput v2, v9, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    const/4 v2, -0x6

    const/4 v2, -0x1

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    invoke-virtual {v9, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    if-eqz p3, :cond_50

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object v2

    iget v3, v2, Landroid/graphics/PointF;->x:F

    invoke-virtual {v9, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v9, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto :goto_5a

    :cond_50
    move v2, p4

    move v2, p4

    invoke-virtual {v9, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    move v2, p5

    move v2, p5

    invoke-virtual {v9, p5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    :goto_5a
    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x4

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v9, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v2, :cond_6b

    invoke-interface {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeCreate(Ljava/lang/String;)V

    :cond_6b
    return-object v1
.end method

.method public addNewText(I)Ljava/lang/String;
    .registers 6

    const/4 v3, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v0, 0x5

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput p1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v3, 0x4

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    invoke-virtual {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object p1

    const/4 v3, 0x6

    iget v2, p1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz p1, :cond_4e

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextCreate(Ljava/lang/String;)V

    :cond_4e
    return-object v0
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 5

    const/4 v0, 0x4

    invoke-super {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz p1, :cond_b

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectCountChanged()V

    :cond_b
    return-void
.end method

.method public bundleObjects(Landroid/os/Bundle;)V
    .registers 10

    const/4 v7, 0x4

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x7

    const/4 v2, 0x0

    :goto_d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_b0

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v7, 0x5

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v7, 0x5

    if-eqz v3, :cond_62

    const/4 v7, 0x0

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v7, 0x3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v7, 0x6

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "extt"

    const-string v5, "text"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x5

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x7

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v3

    const/4 v7, 0x4

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x0

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x7

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_ab

    :cond_62
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const/4 v7, 0x5

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v7, 0x3

    if-eqz v3, :cond_ab

    const/4 v7, 0x4

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v7, 0x1

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x7

    const-string v5, "shape"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x5

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x6

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_ab
    :goto_ab
    const/4 v7, 0x6

    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_d

    :cond_b0
    const/4 v7, 0x1

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_bf

    const/4 v7, 0x0

    const/4 v2, 0x1

    const/4 v7, 0x5

    const-string v3, "objectsSkipEmpty"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_bf
    const-string v2, "bcdmlontseeBu"

    const-string v2, "objectsBundle"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v7, 0x0

    const-string v0, "objectsIds"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public computeObjectsCenter(Ljava/util/ArrayList;)Landroid/graphics/PointF;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/PointF;"
        }
    .end annotation

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v8, 0x6

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v8, 0x7

    const/4 v1, 0x0

    const/4 v8, 0x7

    const/4 v2, 0x0

    const/4 v2, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_91

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const/4 v8, 0x1

    check-cast v4, Ljava/util/Map$Entry;

    const/4 v8, 0x6

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    const/4 v8, 0x7

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v8, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    const/4 v8, 0x4

    if-eqz v5, :cond_12

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v8, 0x0

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotX()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v6

    const/4 v8, 0x5

    add-float/2addr v5, v6

    add-float/2addr v1, v5

    const/4 v8, 0x6

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x5

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotY()F

    move-result v5

    const/4 v8, 0x5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v8, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v8, 0x6

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v4

    add-float/2addr v5, v4

    add-float/2addr v2, v5

    const/4 v8, 0x4

    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x7

    goto :goto_12

    :cond_91
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v8, 0x1

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9c
    :goto_9c
    const/4 v8, 0x7

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v8, 0x1

    if-eqz v4, :cond_11c

    const/4 v8, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const/4 v8, 0x4

    check-cast v4, Ljava/util/Map$Entry;

    const/4 v8, 0x0

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v8, 0x3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    const/4 v8, 0x0

    if-eqz v5, :cond_9c

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotX()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v6

    const/4 v8, 0x5

    add-float/2addr v5, v6

    add-float/2addr v1, v5

    const/4 v8, 0x0

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v8, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v8, 0x3

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotY()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v8, 0x3

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v4

    const/4 v8, 0x3

    add-float/2addr v5, v4

    add-float/2addr v2, v5

    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x0

    goto :goto_9c

    :cond_11c
    int-to-float p1, v3

    div-float/2addr v1, p1

    div-float/2addr v2, p1

    const/4 v8, 0x6

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v8, 0x4

    return-object p1
.end method

.method public copyCurrentShape()V
    .registers 8

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v1, 0x5

    const/4 v1, 0x1

    const/4 v6, 0x3

    add-int/2addr v0, v1

    const/4 v6, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v0, 0x5

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v6, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v6, 0x6

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x4

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v6, 0x7

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v2, v3, v4, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    const/4 v6, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v6, 0x7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v6, 0x1

    iput v1, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    const/4 v1, -0x3

    const/4 v1, -0x1

    const/4 v6, 0x4

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    const/4 v6, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object v1

    iget v3, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    const/4 v6, 0x2

    iget v1, v1, Landroid/graphics/PointF;->y:F

    const/4 v6, 0x6

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_6a

    invoke-interface {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeCreate(Ljava/lang/String;)V

    :cond_6a
    const/4 v6, 0x0

    return-void
.end method

.method public copyCurrentText()V
    .registers 8

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v0, 0x5

    const/4 v6, 0x0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v6, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v6, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v4

    const/4 v6, 0x7

    invoke-direct {v2, v3, v4, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v6, 0x4

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput v1, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    const/4 v1, -0x1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    const/4 v6, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object v1

    const/4 v6, 0x2

    iget v3, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    const/4 v6, 0x0

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_64

    invoke-interface {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextCreate(Ljava/lang/String;)V

    :cond_64
    return-void
.end method

.method public editCurrShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZII)V
    .registers 14

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-nez v0, :cond_8

    const/4 v7, 0x5

    return-void

    :cond_8
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_46

    const/4 v0, 0x1

    const/4 v7, 0x6

    if-eqz p3, :cond_13

    const/4 v7, 0x5

    goto :goto_15

    :cond_13
    const/4 p4, 0x1

    const/4 p5, 0x1

    :goto_15
    const/4 v7, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v7, 0x6

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v7, 0x1

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resetCropPortion()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v7, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v7, 0x2

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    move-object v1, v0

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    int-to-float v5, p4

    const/4 v7, 0x1

    int-to-float v6, p5

    move v2, p1

    move-object v3, p2

    move-object v3, p2

    const/4 v7, 0x3

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->editSrc(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFF)V

    :cond_46
    return-void
.end method

.method public editCurrentText(Ljava/lang/String;)V
    .registers 5

    const/4 v2, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_34

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v2, 0x5

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x3

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x7

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v2, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x3

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;Z)V

    :cond_34
    const/4 v2, 0x6

    return-void
.end method

.method public getCurrentSelectedType()Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x2

    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object v0

    :cond_9
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v1, :cond_10

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object v0

    :cond_10
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 4

    const/4 v2, 0x7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x3

    const/4 v1, -0x1

    if-eq v0, v1, :cond_16

    const/4 v2, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    goto :goto_18

    :cond_16
    const/4 v2, 0x1

    const/4 v0, 0x0

    :goto_18
    return-object v0
.end method

.method public getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v2, 0x3

    const/4 v1, -0x1

    if-eq v0, v1, :cond_14

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x5

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return-object v0
.end method

.method getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;
    .registers 6

    const/4 v3, 0x4

    new-instance v0, Landroid/graphics/PointF;

    const/4 v3, 0x4

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPivotX()F

    move-result v2

    const/4 v3, 0x3

    add-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getPivotY()F

    move-result p1

    const/4 v3, 0x0

    add-float/2addr v2, p1

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x0

    return-object v0
.end method

.method public getObjectByRef(Ljava/lang/String;)Landroid/view/View;
    .registers 4

    const/4 v1, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    const/4 v1, 0x6

    if-eqz v0, :cond_9

    goto :goto_e

    :cond_9
    const/4 v1, 0x4

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    :goto_e
    const/4 v1, 0x6

    return-object v0
.end method

.method public getSelectedComponent()Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v2, 0x0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_13

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    goto :goto_18

    :cond_13
    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    :goto_18
    const/4 v2, 0x4

    return-object v0
.end method

.method public getSelectedReference()Ljava/lang/String;
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x6

    const/4 v1, -0x1

    const/4 v2, 0x4

    if-eq v0, v1, :cond_19

    const/4 v2, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v2, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    return-object v0

    :cond_19
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v1, :cond_2c

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    return-object v0

    :cond_2c
    const-string v0, "0"

    const/4 v2, 0x7

    return-object v0
.end method

.method public getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 7

    const/4 v4, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x6

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-static {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->compareStrings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    const/4 v4, 0x3

    if-eqz v2, :cond_b

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x2

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-object p1

    :cond_47
    const/4 v4, 0x7

    const/4 p1, 0x0

    return-object p1
.end method

.method public getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    const/4 v4, 0x6

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v4, 0x7

    if-eqz v1, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    const/4 v4, 0x2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->compareStrings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x1

    return-object p1

    :cond_47
    const/4 p1, 0x0

    return-object p1
.end method

.method hideAllBut(Ljava/util/ArrayList;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    const/4 v3, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x3

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x3

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v3, 0x4

    if-eqz p1, :cond_3d

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    :cond_3d
    if-eqz p2, :cond_44

    const/4 v3, 0x2

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hideTemp()V

    goto :goto_c

    :cond_44
    const/4 v3, 0x6

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unhideTemp()V

    goto :goto_c

    :cond_49
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_53
    :goto_53
    const/4 v3, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_90

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    const/4 v3, 0x5

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v3, 0x5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v3, 0x0

    if-eqz p1, :cond_85

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x4

    if-nez v2, :cond_53

    :cond_85
    const/4 v3, 0x7

    if-eqz p2, :cond_8c

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hideTemp()V

    goto :goto_53

    :cond_8c
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->unhideTemp()V

    goto :goto_53

    :cond_90
    return-void
.end method

.method public hideLockObjects(Ljava/util/ArrayList;Z)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v3, 0x2

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v3, 0x7

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    const/4 v3, 0x3

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x2

    if-eqz v1, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    const/4 v3, 0x7

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x4

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x3

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v3, 0x5

    if-eqz p2, :cond_49

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isHidden()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setHidden(Z)V

    goto :goto_c

    :cond_49
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isLocked()Z

    move-result v2

    const/4 v3, 0x3

    xor-int/lit8 v2, v2, 0x1

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setLocked(Z)V

    goto :goto_c

    :cond_55
    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_60
    :goto_60
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_a8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x7

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v3, 0x2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x5

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    const/4 v3, 0x4

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_60

    const/4 v3, 0x3

    if-eqz p2, :cond_9e

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isHidden()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    const/4 v3, 0x2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setHidden(Z)V

    goto :goto_60

    :cond_9e
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isLocked()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLocked(Z)V

    goto :goto_60

    :cond_a8
    return-void
.end method

.method public mergeObjects(Ljava/util/ArrayList;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v0, 0x0

    :try_start_2
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float v3, v3, v2

    float-to-int v3, v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    const/4 v4, 0x6

    const/4 v4, 0x4

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setVisibility(I)V

    const/4 v4, 0x6

    const/4 v4, 0x1

    invoke-virtual {p0, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setRenderMode(ZF)V

    invoke-virtual {p0, p1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideAllBut(Ljava/util/ArrayList;Z)V

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->draw(Landroid/graphics/Canvas;)V

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getAutoCropBound(Landroid/graphics/Bitmap;)Landroid/graphics/Rect;

    move-result-object v3

    iget v5, v3, Landroid/graphics/Rect;->right:I

    const/4 v6, -0x1

    const/4 v6, -0x1

    if-eq v5, v6, :cond_91

    iget v5, v3, Landroid/graphics/Rect;->left:I

    if-eq v5, v6, :cond_91

    iget v5, v3, Landroid/graphics/Rect;->top:I

    if-eq v5, v6, :cond_91

    iget v5, v3, Landroid/graphics/Rect;->bottom:I

    if-eq v5, v6, :cond_91

    invoke-static {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->autoCropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v5, "drawingMerged"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->generateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-static {v1, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->saveFile(Landroid/graphics/Bitmap;Ljava/io/File;I)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectsByReferences(Ljava/util/ArrayList;)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setRenderMode(ZF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->unHideAll()V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setVisibility(I)V

    iget p1, v3, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    div-float v10, p1, v2

    iget p1, v3, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    div-float v11, p1, v2

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    div-float v12, p1, v2

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    div-float v13, p1, v2

    sget v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_DRAWING:I

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v8, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    const/4 v9, 0x7

    const/4 v9, 0x0

    move-object v6, p0

    invoke-virtual/range {v6 .. v13}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;

    goto :goto_a5

    :cond_91
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1
    :try_end_97
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_97} :catch_97

    :catch_97
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f0c00d4

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_a5
    return-void
.end method

.method public moveCurrShapeToBack()V
    .registers 7

    const/4 v5, 0x1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3e

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    const/4 v5, 0x0

    if-eqz v2, :cond_24

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    invoke-interface {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    :cond_24
    const/4 v5, 0x1

    if-lez v1, :cond_34

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->detachViewFromParent(I)V

    const/4 v5, 0x6

    const/4 v1, 0x0

    const/4 v5, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz v0, :cond_3b

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    :cond_3b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    :cond_3e
    return-void
.end method

.method public moveCurrShapeToFront()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v4, 0x6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x4

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x1

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_20

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const/4 v4, 0x7

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v3

    const/4 v4, 0x2

    invoke-interface {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    :cond_20
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bringToFront()V

    const/4 v4, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz v0, :cond_2b

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    :cond_2b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    return-void
.end method

.method public moveCurrTextToBack()V
    .registers 7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v5, 0x7

    const/4 v1, -0x1

    const/4 v5, 0x0

    if-eq v0, v1, :cond_46

    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v5, 0x1

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v5, 0x4

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v5, 0x3

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v2, :cond_2a

    const/4 v5, 0x1

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    invoke-interface {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    :cond_2a
    const/4 v5, 0x6

    if-lez v1, :cond_39

    const/4 v5, 0x6

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->detachViewFromParent(I)V

    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_39
    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    const/4 v5, 0x5

    if-eqz v0, :cond_42

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    :cond_42
    const/4 v5, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    :cond_46
    const/4 v5, 0x0

    return-void
.end method

.method public moveCurrTextToFront()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_1c

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    :cond_1c
    const/4 v4, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bringToFront()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    const/4 v4, 0x4

    if-eqz v0, :cond_28

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    :cond_28
    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    return-void
.end method

.method public onEvent_SelectShape(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->objectTouch()V

    :cond_7
    const/4 v0, -0x1

    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    const/4 v1, 0x6

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    return-void
.end method

.method public onEvent_SelectText(I)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->objectTouch()V

    :cond_7
    const/4 v1, 0x4

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    const/4 v1, 0x7

    return-void
.end method

.method public onEvent_ShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public onEvent_TextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public onEvent_doubleTapText()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_8

    const/4 v1, 0x4

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextDoubleTap()V

    :cond_8
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 9

    const/4 v3, 0x3

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    if-ne p1, p3, :cond_8

    if-eq p2, p4, :cond_80

    :cond_8
    const/4 v3, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->willResize:Z

    const/4 v3, 0x6

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v3, 0x7

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v3, 0x5

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1a
    const/4 v3, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    const/4 v3, 0x2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x6

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x6

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x2

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rearrange(IIII)V

    goto :goto_1a

    :cond_47
    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v3, 0x7

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_53
    const/4 v3, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x6

    if-eqz v1, :cond_7d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v3, 0x4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rearrange(IIII)V

    goto :goto_53

    :cond_7d
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->willResize:Z

    :cond_80
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_e

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->passEventToAll(Landroid/view/MotionEvent;)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    goto :goto_36

    :cond_e
    const/4 v3, 0x2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v3, 0x5

    if-eq v0, v1, :cond_27

    const/4 v3, 0x5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x2

    if-ne v0, v2, :cond_21

    const/4 v3, 0x7

    goto :goto_27

    :cond_21
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->passEventTo(Landroid/view/MotionEvent;I)V

    goto :goto_36

    :cond_27
    :goto_27
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_31

    const/4 v3, 0x3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->clickedNothing()V

    goto :goto_34

    :cond_31
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->passEventTo(Landroid/view/MotionEvent;I)V

    :goto_34
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    :goto_36
    const/4 v3, 0x1

    return v1
.end method

.method public positionObjects(Ljava/util/ArrayList;FF)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;FF)V"
        }
    .end annotation

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v3, 0x6

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x2

    if-eqz v1, :cond_4d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x5

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x4

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v2

    add-float/2addr v2, p2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    const/4 v3, 0x3

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    const/4 v3, 0x1

    add-float/2addr v2, p3

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto :goto_c

    :cond_4d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v3, 0x0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v3, 0x2

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_59
    :goto_59
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_99

    const/4 v3, 0x0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x2

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x5

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v2

    add-float/2addr v2, p2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v2

    const/4 v3, 0x7

    add-float/2addr v2, p3

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    goto :goto_59

    :cond_99
    return-void
.end method

.method public recreateObjects(Landroid/os/Bundle;Ljava/util/ArrayList;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_98

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v7, 0x5

    check-cast v1, Ljava/lang/String;

    const/4 v7, 0x4

    const-string v2, "shape"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v7, 0x4

    const/4 v3, 0x5

    const/4 v4, 0x0

    const/4 v7, 0x0

    if-eqz v2, :cond_57

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v7, 0x7

    add-int/lit8 v2, v2, 0x1

    const/4 v7, 0x5

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    const/4 v7, 0x3

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    invoke-direct {v2, v5, v6, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    const/4 v7, 0x7

    goto :goto_6

    :cond_57
    const-string v2, "text"

    const/4 v7, 0x3

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v7, 0x1

    if-eqz v2, :cond_6

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v7, 0x1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x2

    invoke-direct {v2, v5, v6, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x5

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v7, 0x2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    const/4 v7, 0x7

    invoke-virtual {p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    goto/16 :goto_6

    :cond_98
    return-void
.end method

.method public redrawAll()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v3, 0x5

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    const/4 v3, 0x4

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    const/4 v3, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x4

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->postInvalidate()V

    goto :goto_b

    :cond_34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3e
    const/4 v3, 0x0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v3, 0x4

    if-eqz v1, :cond_68

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x7

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->postInvalidate()V

    const/4 v3, 0x0

    goto :goto_3e

    :cond_68
    return-void
.end method

.method public relativePosObjects(Ljava/util/ArrayList;Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getObjectsBoundingBox(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v4, 0x2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result p2

    const/4 v4, 0x7

    aget p2, v1, p2

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v4, 0x2

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v4, 0x0

    const/4 v3, 0x0

    packed-switch p2, :pswitch_data_10e

    const/4 v4, 0x5

    const/4 p2, 0x0

    :goto_1a
    const/4 v0, 0x0

    goto :goto_64

    :pswitch_1c
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result p2

    const/4 v4, 0x1

    int-to-float p2, p2

    mul-float p2, p2, v1

    const/4 v4, 0x2

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    const/4 v4, 0x4

    goto :goto_4c

    :pswitch_2d
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p2

    const/4 v4, 0x1

    int-to-float p2, p2

    const/4 v4, 0x6

    mul-float p2, p2, v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    const/4 v4, 0x4

    goto :goto_5d

    :pswitch_3e
    iget p2, v0, Landroid/graphics/RectF;->top:F

    mul-float p2, p2, v2

    goto :goto_4e

    :pswitch_43
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result p2

    int-to-float p2, p2

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    :goto_4c
    const/4 v4, 0x1

    sub-float/2addr p2, v0

    :goto_4e
    move v0, p2

    const/4 p2, 0x1

    const/4 p2, 0x0

    goto :goto_64

    :pswitch_52
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v4, 0x4

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p2

    const/4 v4, 0x0

    int-to-float p2, p2

    iget v0, v0, Landroid/graphics/RectF;->right:F

    :goto_5d
    sub-float/2addr p2, v0

    goto :goto_1a

    :pswitch_5f
    iget p2, v0, Landroid/graphics/RectF;->left:F

    mul-float p2, p2, v2

    goto :goto_1a

    :goto_64
    const/4 v4, 0x2

    cmpl-float v1, p2, v3

    const/4 v4, 0x6

    if-nez v1, :cond_6f

    cmpl-float v1, v0, v3

    const/4 v4, 0x2

    if-eqz v1, :cond_10d

    :cond_6f
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    const/4 v4, 0x0

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7a
    :goto_7a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v4, 0x4

    if-eqz v2, :cond_be

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x6

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v4, 0x3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v4, 0x0

    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_7a

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v3

    const/4 v4, 0x4

    add-float/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    const/4 v4, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v3

    const/4 v4, 0x5

    add-float/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    const/4 v4, 0x2

    goto :goto_7a

    :cond_be
    const/4 v4, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v4, 0x0

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_ca
    :goto_ca
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x3

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x0

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v4, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x3

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x0

    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_ca

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v3

    add-float/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    const/4 v4, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v3

    const/4 v4, 0x2

    add-float/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    const/4 v4, 0x1

    goto :goto_ca

    :cond_10d
    return-void

    :pswitch_data_10e
    .packed-switch 0x1
        :pswitch_5f
        :pswitch_52
        :pswitch_43
        :pswitch_3e
        :pswitch_2d
        :pswitch_1c
    .end packed-switch
.end method

.method public removeCurrentObject()V
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    const/4 v2, 0x7

    if-eq v0, v1, :cond_a

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeCurrent()V

    goto :goto_11

    :cond_a
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v1, :cond_11

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeCurrentShape()V

    :cond_11
    :goto_11
    return-void
.end method

.method public removeObjectByReference(Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/lang/String;Z)V
    .registers 9

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p1, v0, :cond_8

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p1, v0, :cond_47

    :cond_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v4, 0x5

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13
    const/4 v4, 0x2

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_47

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x0

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x1

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-direct {p0, v1, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeText(IZ)V

    return-void

    :cond_47
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p1, v0, :cond_50

    const/4 v4, 0x0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p1, v0, :cond_89

    :cond_50
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5a
    const/4 v4, 0x7

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_89

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-direct {p0, v0, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeShape(IZ)V

    :cond_89
    const/4 v4, 0x0

    return-void
.end method

.method public removeObjectsByReferences(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_24

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v3, 0x7

    if-lez v0, :cond_24

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d
    const/4 v3, 0x7

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v3, 0x1

    if-eqz v0, :cond_24

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectByReference(Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/lang/String;Z)V

    goto :goto_d

    :cond_24
    const/4 v3, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz p1, :cond_2c

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectCountChanged()V

    :cond_2c
    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .registers 3

    const/4 v0, 0x2

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    const/4 v0, 0x0

    if-eqz p1, :cond_d

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectCountChanged()V

    :cond_d
    const/4 v0, 0x4

    return-void
.end method

.method public removeView(Landroid/view/View;Z)V
    .registers 4

    const/4 v0, 0x5

    if-eqz p2, :cond_7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;)V

    goto :goto_b

    :cond_7
    const/4 v0, 0x2

    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    :goto_b
    return-void
.end method

.method public resetAll()V
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeAllViews()V

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, -0x3

    const/4 v0, -0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v1, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    return-void
.end method

.method public rotateObjects(Ljava/util/ArrayList;I)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    const/4 v11, 0x7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->computeObjectsCenter(Ljava/util/ArrayList;)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v11, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    const/4 v11, 0x7

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v11, 0x0

    if-eqz v2, :cond_ae

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v11, 0x5

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const/4 v11, 0x2

    check-cast v2, Ljava/lang/Integer;

    const/4 v11, 0x5

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v11, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v11, 0x5

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    iget v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    add-int/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(I)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    int-to-double v4, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    iget v6, v3, Landroid/graphics/PointF;->y:F

    iget v7, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    iget v8, v3, Landroid/graphics/PointF;->x:F

    const/4 v11, 0x3

    iget v9, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    const/4 v11, 0x5

    add-double/2addr v4, v6

    const/4 v11, 0x1

    double-to-float v4, v4

    const/4 v11, 0x4

    invoke-static {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v3

    iget v5, v0, Landroid/graphics/PointF;->x:F

    const/4 v11, 0x5

    float-to-double v5, v5

    float-to-double v7, v3

    const/4 v11, 0x0

    float-to-double v3, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v11, 0x0

    mul-double v9, v9, v7

    const/4 v11, 0x6

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v9

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotX()F

    move-result v9

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v9

    double-to-float v5, v5

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    iget v5, v0, Landroid/graphics/PointF;->y:F

    float-to-double v5, v5

    const/4 v11, 0x2

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    const/4 v11, 0x1

    mul-double v7, v7, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotY()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v3

    double-to-float v3, v5

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto/16 :goto_11

    :cond_ae
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b8
    :goto_b8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_154

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    const/4 v11, 0x7

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const/4 v11, 0x2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v11, 0x3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b8

    iget v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    add-int/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotateText(I)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    const/4 v11, 0x6

    int-to-double v4, p2

    const/4 v11, 0x1

    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    iget v6, v3, Landroid/graphics/PointF;->y:F

    const/4 v11, 0x7

    iget v7, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    const/4 v11, 0x5

    iget v8, v3, Landroid/graphics/PointF;->x:F

    const/4 v11, 0x7

    iget v9, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    add-double/2addr v4, v6

    double-to-float v4, v4

    invoke-static {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v3

    const/4 v11, 0x0

    iget v5, v0, Landroid/graphics/PointF;->x:F

    const/4 v11, 0x7

    float-to-double v5, v5

    float-to-double v7, v3

    const/4 v11, 0x5

    float-to-double v3, v4

    const/4 v11, 0x1

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v9, v9, v7

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v9

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotX()F

    move-result v9

    float-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v9

    double-to-float v5, v5

    const/4 v11, 0x3

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    iget v5, v0, Landroid/graphics/PointF;->y:F

    float-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v3

    invoke-static {v5, v6}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v5, v7

    const/4 v11, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotY()F

    move-result v3

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v5, v3

    double-to-float v3, v5

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    const/4 v11, 0x7

    goto/16 :goto_b8

    :cond_154
    const/4 v11, 0x0

    return-void
.end method

.method public scaleObjects(Ljava/util/ArrayList;F)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;F)V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->computeObjectsCenter(Ljava/util/ArrayList;)Landroid/graphics/PointF;

    move-result-object v0

    const/4 v6, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    const/4 v6, 0x2

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v6, 0x3

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    const/4 v6, 0x3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v6, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v6, 0x7

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v5, v0, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x0

    sub-float/2addr v4, v5

    mul-float v4, v4, p2

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget v5, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v5

    mul-float v3, v3, p2

    iget v5, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v5, v4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotX()F

    move-result v4

    sub-float/2addr v5, v4

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    const/4 v6, 0x5

    iget v4, v0, Landroid/graphics/PointF;->y:F

    const/4 v6, 0x4

    add-float/2addr v4, v3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotY()F

    move-result v3

    sub-float/2addr v4, v3

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    invoke-virtual {v2, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->relativeScale(F)V

    goto :goto_f

    :cond_6d
    const/4 v6, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    const/4 v6, 0x1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_79
    :goto_79
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_da

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    const/4 v6, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v6, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v6, 0x5

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    const/4 v6, 0x4

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    const/4 v6, 0x4

    if-eqz v3, :cond_79

    const/4 v6, 0x5

    invoke-virtual {v2, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->relativeScale(F)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    const/4 v6, 0x7

    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v5, v0, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x0

    sub-float/2addr v4, v5

    mul-float v4, v4, p2

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget v5, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v5

    const/4 v6, 0x1

    mul-float v3, v3, p2

    iget v5, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v5, v4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotX()F

    move-result v4

    const/4 v6, 0x0

    sub-float/2addr v5, v4

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    iget v4, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr v4, v3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotY()F

    move-result v3

    sub-float/2addr v4, v3

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    const/4 v6, 0x1

    goto :goto_79

    :cond_da
    return-void
.end method

.method public selectByReference(Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    const/4 v6, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v6, 0x2

    const/4 v2, -0x1

    const/4 v6, 0x5

    if-eqz v1, :cond_4a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v6, 0x3

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v6, 0x1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v6, 0x6

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    goto :goto_4c

    :cond_4a
    const/4 v6, 0x7

    const/4 v0, -0x1

    :goto_4c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    const/4 v6, 0x7

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_57
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_94

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    const/4 v6, 0x7

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v6, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const/4 v6, 0x1

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_57

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v6, 0x7

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v6, 0x7

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    :cond_94
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    const/4 v6, 0x1

    return-void
.end method

.method public selectShapeId(I)V
    .registers 10

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v7, 0x7

    const/4 v2, -0x1

    if-ne p1, v2, :cond_50

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    const/4 v7, 0x2

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_11
    :goto_11
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bf

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    const/4 v7, 0x6

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v7, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v7, 0x3

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v5

    const/4 v7, 0x6

    if-eqz v5, :cond_11

    const/4 v7, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x3

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->toggleSelect(Z)V

    goto :goto_11

    :cond_50
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5a
    :goto_5a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_bf

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x4

    check-cast v4, Ljava/util/Map$Entry;

    const/4 v7, 0x3

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x0

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v7, 0x1

    if-eq v4, p1, :cond_9a

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x1

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_5a

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v7, 0x7

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->toggleSelect(Z)V

    goto :goto_5a

    :cond_9a
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x4

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v5

    const/4 v7, 0x3

    if-nez v5, :cond_5a

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v7, 0x0

    invoke-virtual {v4, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->toggleSelect(Z)V

    goto :goto_5a

    :cond_bf
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v7, 0x2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x5

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    const/4 v7, 0x2

    if-eqz v3, :cond_d2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v7, 0x4

    goto :goto_d5

    :cond_d2
    const/4 v7, 0x1

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    :goto_d5
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz p1, :cond_100

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-ne p1, v2, :cond_e0

    const/4 v7, 0x4

    const/4 p1, 0x0

    goto :goto_f1

    :cond_e0
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v7, 0x4

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result p1

    :goto_f1
    const/4 v7, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v7, 0x5

    if-eq v4, v2, :cond_fb

    const/4 v7, 0x3

    goto :goto_fd

    :cond_fb
    const/4 v7, 0x3

    const/4 v0, 0x0

    :goto_fd
    invoke-interface {v3, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeSelectionChanged(ZI)V

    :cond_100
    return-void
.end method

.method public selectTextId(I)V
    .registers 10

    const/4 v7, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v7, 0x6

    const/4 v2, -0x1

    if-ne p1, v2, :cond_51

    const/4 v7, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_12
    :goto_12
    const/4 v7, 0x5

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v7, 0x1

    if-eqz v4, :cond_c4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x5

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v7, 0x5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x3

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_12

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x5

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x5

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->toggleSelect(Z)V

    goto :goto_12

    :cond_51
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v7, 0x5

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    const/4 v7, 0x5

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5d
    :goto_5d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c4

    const/4 v7, 0x0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    const/4 v7, 0x6

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v7, 0x2

    if-eq v4, p1, :cond_9d

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v5

    const/4 v7, 0x7

    if-eqz v5, :cond_5d

    const/4 v7, 0x4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->toggleSelect(Z)V

    const/4 v7, 0x7

    goto :goto_5d

    :cond_9d
    const/4 v7, 0x7

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v7, 0x3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    const/4 v7, 0x1

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v5

    const/4 v7, 0x7

    if-nez v5, :cond_5d

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->toggleSelect(Z)V

    const/4 v7, 0x6

    goto :goto_5d

    :cond_c4
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    goto :goto_d5

    :cond_d3
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    :goto_d5
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz p1, :cond_e3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-eq v3, v2, :cond_de

    goto :goto_e0

    :cond_de
    const/4 v7, 0x1

    const/4 v0, 0x0

    :goto_e0
    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextSelectionChanged(Z)V

    :cond_e3
    return-void
.end method

.method public setLayersListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    return-void
.end method

.method public setObjectIdInLayout(Ljava/lang/String;Landroid/view/View;IZ)V
    .registers 7

    if-ltz p3, :cond_30

    const/4 v1, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v0

    const/4 v1, 0x6

    if-lt p3, v0, :cond_b

    goto :goto_30

    :cond_b
    const/4 v1, 0x0

    if-eqz p4, :cond_19

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result p4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_19

    invoke-interface {v0, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    :cond_19
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->detachViewFromParent(Landroid/view/View;)V

    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const/4 v1, 0x4

    invoke-virtual {p0, p2, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    const/4 v1, 0x1

    if-eqz p1, :cond_30

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    :cond_30
    :goto_30
    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v3, 0x7

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    const/4 v3, 0x5

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x7

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setRenderMode(ZF)V

    const/4 v3, 0x0

    goto :goto_b

    :cond_35
    const/4 v3, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v3, 0x2

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_41
    const/4 v3, 0x3

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x4

    check-cast v1, Ljava/util/Map$Entry;

    const/4 v3, 0x2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v3, 0x1

    invoke-virtual {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setRenderMode(ZF)V

    goto :goto_41

    :cond_6b
    return-void
.end method

.method public setSelectionListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;)V
    .registers 3

    const/4 v0, 0x3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    return-void
.end method

.method unHideAll()V
    .registers 4

    const/4 v2, 0x2

    const/4 v0, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideAllBut(Ljava/util/ArrayList;Z)V

    return-void
.end method

.method public undoCreateShape(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    const/4 v4, 0x3

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_69

    const/4 v4, 0x0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x0

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v4, 0x5

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    const/4 v4, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const/4 v4, 0x5

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;)V

    const/4 v4, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v4, 0x6

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-ne v1, p1, :cond_69

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    :cond_69
    return-void
.end method

.method public undoCreateText(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6c

    const/4 v4, 0x2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x0

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v4, 0x5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const/4 v4, 0x4

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x0

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    const/4 v4, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    const/4 v4, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v4, 0x7

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v4, 0x2

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-ne v1, p1, :cond_6c

    const/4 v4, 0x4

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    :cond_6c
    return-void
.end method

.method public undoDeleteShape(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 8

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v3, 0x3

    add-int/lit8 v0, v0, 0x1

    const/4 v3, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v3, 0x7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x5

    invoke-direct {v0, v1, p1, v2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v3, 0x0

    invoke-interface {p1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    const/4 v3, 0x0

    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    if-eq p2, p1, :cond_38

    invoke-virtual {p0, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    goto :goto_3c

    :cond_38
    const/4 v3, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    :goto_3c
    return-void
.end method

.method public undoDeleteText(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 8

    const/4 v3, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v3, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2, p3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v3, 0x6

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const/4 v3, 0x0

    invoke-interface {p1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v3, 0x0

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    const/4 v3, 0x5

    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    const/4 p1, -0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    const/4 v3, 0x4

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v3, 0x5

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    if-eq p2, p1, :cond_39

    invoke-virtual {p0, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    goto :goto_3d

    :cond_39
    const/4 v3, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    :goto_3d
    return-void
.end method

.method public undoObjectZChange(Ljava/lang/String;I)V
    .registers 6

    const/4 v2, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getObjectByRef(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x7

    if-eqz v0, :cond_f

    const/4 v1, -0x1

    if-le p2, v1, :cond_f

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setObjectIdInLayout(Ljava/lang/String;Landroid/view/View;IZ)V

    :cond_f
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textContainer.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.textContainer$1)
.class synthetic Lcom/imaginstudio/imagetools/pixellab/textContainer$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/textContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->values()[Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    :try_start_9
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->left:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_14

    :catch_14
    :try_start_14
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->right:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->bottom:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2a
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->top:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_35
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_35} :catch_35

    :catch_35
    :try_start_35
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->center_hor:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_40
    .catch Ljava/lang/NoSuchFieldError; {:try_start_35 .. :try_end_40} :catch_40

    :catch_40
    :try_start_40
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->center_ver:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_4b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_40 .. :try_end_4b} :catch_4b

    :catch_4b
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.textContainer.OnLayersListener (com.imaginstudio.imagetools.pixellab.textContainer$OnLayersListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/textContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnLayersListener"
.end annotation


# virtual methods
.method public abstract objectCountChanged()V
.end method

.method public abstract objectZChange()V
.end method

###### Class com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener (com.imaginstudio.imagetools.pixellab.textContainer$OnSelectionChangedListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/textContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSelectionChangedListener"
.end annotation


# virtual methods
.method public abstract objectTouch()V
.end method

.method public abstract onObjectZChanged(Ljava/lang/String;I)V
.end method

.method public abstract onShapeCreate(Ljava/lang/String;)V
.end method

.method public abstract onShapeDelete(Landroid/os/Bundle;ILjava/lang/String;)V
.end method

.method public abstract onShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
.end method

.method public abstract onShapeSelectionChanged(ZI)V
.end method

.method public abstract onTextCreate(Ljava/lang/String;)V
.end method

.method public abstract onTextDelete(Landroid/os/Bundle;ILjava/lang/String;)V
.end method

.method public abstract onTextDoubleTap()V
.end method

.method public abstract onTextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
.end method

.method public abstract onTextSelectionChanged(Z)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.textContainer.floatObject (com.imaginstudio.imagetools.pixellab.textContainer$floatObject)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/textContainer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "floatObject"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

.field public static final enum bottom:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

.field public static final enum center_hor:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

.field public static final enum center_ver:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

.field public static final enum left:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

.field public static final enum right:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

.field public static final enum top:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const/4 v1, 0x0

    const-string v2, "left"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->left:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const/4 v2, 0x1

    const-string v3, "right"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->right:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const/4 v3, 0x2

    const-string v4, "bottom"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->bottom:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const/4 v4, 0x3

    const-string v5, "top"

    invoke-direct {v0, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->top:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const/4 v5, 0x4

    const-string v6, "center_hor"

    invoke-direct {v0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->center_hor:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const/4 v6, 0x5

    const-string v7, "center_ver"

    invoke-direct {v0, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->center_ver:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const/4 v0, 0x6

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->left:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    aput-object v7, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->right:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->bottom:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    aput-object v1, v0, v3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->top:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    aput-object v1, v0, v4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->center_hor:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    aput-object v1, v0, v5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->center_ver:Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    aput-object v1, v0, v6

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x2

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;
    .registers 2

    const/4 v1, 0x0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;

    return-object v0
.end method
