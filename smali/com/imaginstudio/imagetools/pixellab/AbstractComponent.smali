###### Class com.imaginstudio.imagetools.pixellab.AbstractComponent (com.imaginstudio.imagetools.pixellab.AbstractComponent)
.class public abstract Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;
.super Landroid/view/View;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;,
        Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;
    }
.end annotation


# static fields
.field static final snapNear:[I


# instance fields
.field protected resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

.field protected rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x5

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->snapNear:[I

    return-void

    nop

    :array_a
    .array-data 4
        0x0
        0x5a
        0xb4
        -0xb4
        -0x5a
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public abstract OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z
.end method

.method public clearListeners()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x0

    const/4 v1, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    const/4 v1, 0x6

    return-void
.end method

.method public setResizeListener(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    return-void
.end method

.method public setRotationListener(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    return-void
.end method

.method protected snapAngle(I)I
    .registers 9

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->snapNear:[I

    array-length v1, v0

    const/4 v2, 0x6

    const/4 v2, 0x0

    :goto_5
    const/4 v6, 0x1

    if-ge v2, v1, :cond_1a

    const/4 v6, 0x6

    aget v3, v0, v2

    sub-int v4, p1, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/4 v5, 0x3

    const/4 v6, 0x6

    if-gt v4, v5, :cond_16

    return v3

    :cond_16
    add-int/lit8 v2, v2, 0x1

    const/4 v6, 0x3

    goto :goto_5

    :cond_1a
    const/4 v6, 0x3

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.AbstractComponent.OnHandleResize (com.imaginstudio.imagetools.pixellab.AbstractComponent$OnHandleResize)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnHandleResize"
.end annotation


# virtual methods
.method public abstract resized()V
.end method

###### Class com.imaginstudio.imagetools.pixellab.AbstractComponent.OnHandleRotate (com.imaginstudio.imagetools.pixellab.AbstractComponent$OnHandleRotate)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnHandleRotate"
.end annotation


# virtual methods
.method public abstract rotated(I)V
.end method
