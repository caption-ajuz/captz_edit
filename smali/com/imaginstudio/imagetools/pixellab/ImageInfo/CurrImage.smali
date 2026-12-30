###### Class com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage (com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage)
.class public Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;
    }
.end annotation


# static fields
.field public static final TYPE_COLOR:I = 0x1

.field public static final TYPE_GRADIENT:I = 0x2

.field public static final TYPE_PHOTO:I = 0x4


# instance fields
.field private actualHeight:I

.field private actualWidth:I

.field private bitmapPortion:Landroid/graphics/RectF;

.field changeListener:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;

.field private circular:Z

.field private currColor:I

.field private currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field private flipH:Z

.field private flipV:Z

.field public forcedDims:Z

.field private height:I

.field private imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

.field private rotation:I

.field public shouldUnloadBitmap:Z

.field private type:I

.field private width:I


# direct methods
.method private constructor <init>()V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v2, 0x42be0000    # 95.0f

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v0, v3, v3, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    return-void
.end method

.method public constructor <init>(III)V
    .registers 9

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42be0000    # 95.0f

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {v2, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    return-void
.end method

.method private requestUnloadBitmap()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x1

    const/4 v1, 0x2

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    return-void
.end method

.method private setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v1, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->compare(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)Z

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_10

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    :cond_10
    return-void
.end method


# virtual methods
.method public copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v3, 0x5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v1

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v3, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v3, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    const/4 v3, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    const/4 v3, 0x1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v3, 0x7

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    const/4 v3, 0x3

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    const/4 v3, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    const/4 v3, 0x2

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    const/4 v3, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    return-object v0
.end method

.method public getActualHeight()I
    .registers 3

    const/4 v1, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    const/4 v1, 0x0

    return v0
.end method

.method public getActualWidth()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    return v0
.end method

.method public getBitmapPortion()Landroid/graphics/RectF;
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion(Z)Landroid/graphics/RectF;

    move-result-object v0

    const/4 v1, 0x1

    return-object v0
.end method

.method public getBitmapPortion(Z)Landroid/graphics/RectF;
    .registers 4

    if-eqz p1, :cond_a

    new-instance p1, Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-direct {p1, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    goto :goto_d

    :cond_a
    const/4 v1, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    :goto_d
    return-object p1
.end method

.method getCurrBitmapDimensions(Landroid/content/Context;)[I
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v0

    const/4 v2, 0x4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v2, 0x7

    if-ne v0, v1, :cond_1a

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object p1

    const/4 v2, 0x4

    return-object p1

    :cond_1a
    const/4 v2, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x5

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object p1
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_26} :catch_27

    return-object p1

    :catch_27
    const/4 v2, 0x0

    const/4 p1, 0x2

    new-array p1, p1, [I

    const/4 v0, 0x0

    const/4 v2, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    aput v1, p1, v0

    const/4 v0, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    aput v1, p1, v0

    const/4 v2, 0x0

    return-object p1
.end method

.method public getCurrColor()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    return v0
.end method

.method public getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 3

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v1, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    const/4 v1, 0x5

    return-object v0
.end method

.method public getHeight()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    return v0
.end method

.method public getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    return-object v0
.end method

.method public getRotation()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    return v0
.end method

.method public getType()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    return v0
.end method

.method public getWidth()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    return v0
.end method

.method public isCircular()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    return v0
.end method

.method public isFlipH()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    const/4 v1, 0x3

    return v0
.end method

.method public isFlipV()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    const/4 v1, 0x7

    return v0
.end method

.method public rotate90()V
    .registers 4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    const/4 v2, 0x0

    add-int/lit8 v0, v0, 0x5a

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    rem-int/lit16 v0, v0, 0x168

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    const/4 v2, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    const/4 v2, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    return-void
.end method

.method public setAsBitmap(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/RectF;I)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    const/4 p2, 0x4

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    invoke-virtual {p0, p3, p4, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V

    const/4 v1, 0x7

    return-void
.end method

.method public setAsBitmapAssets(Landroid/content/Context;Ljava/lang/String;)V
    .registers 7

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v1, 0x2

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setAssetsPath(Ljava/lang/String;Z)V

    const/4 v3, 0x5

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    const/4 p2, 0x4

    const/4 v3, 0x1

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    const/4 v3, 0x5

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-nez p2, :cond_26

    new-instance p2, Landroid/graphics/RectF;

    const/4 v3, 0x4

    const/high16 v0, 0x42c80000    # 100.0f

    const/4 v2, 0x0

    const/4 v3, 0x7

    invoke-direct {p2, v2, v2, v0, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p0, p2, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V

    goto :goto_2a

    :cond_26
    const/4 v3, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updatePortionFromAspect(Landroid/content/Context;)V

    :goto_2a
    const/4 v3, 0x5

    return-void
.end method

.method public setAsColor(I)V
    .registers 4

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    return-void
.end method

.method public setAsGradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 4

    const/4 v0, 0x0

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    goto :goto_e

    :cond_c
    const/4 p1, 0x1

    const/4 p1, 0x0

    :goto_e
    const/4 v1, 0x1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-void
.end method

.method public setAspect(IIZZLandroid/content/Context;)V
    .registers 10

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    const/4 v3, 0x1

    int-to-float v0, v0

    const/4 v3, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    const/4 v3, 0x5

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-float v1, p1

    int-to-float v2, p2

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    const/4 v3, 0x5

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    const/4 v3, 0x2

    if-eqz v1, :cond_50

    if-eqz p4, :cond_50

    const/4 v3, 0x7

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    invoke-static {p4, v1}, Ljava/lang/Math;->max(II)I

    move-result p4

    mul-int v1, p4, p1

    int-to-float v1, v1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, 0x2

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-double v1, v1

    const/4 v3, 0x5

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    mul-int p4, p4, p2

    const/4 v3, 0x4

    int-to-float p4, p4

    const/4 v3, 0x3

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p4, p1

    float-to-double p1, p4

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    const/4 v3, 0x0

    double-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    :cond_50
    const/4 v3, 0x6

    if-eqz p3, :cond_58

    if-eqz v0, :cond_58

    invoke-virtual {p0, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updatePortionFromAspect(Landroid/content/Context;)V

    :cond_58
    return-void
.end method

.method public setChangeListener(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->changeListener:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;

    return-void
.end method

.method public setCircular(Z)V
    .registers 3

    const/4 v0, 0x2

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    return-void
.end method

.method public setFillOptionsNoUpdate(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    const/4 v0, 0x2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    const/4 v0, 0x6

    return-void
.end method

.method public setFlipH(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    return-void
.end method

.method public setFlipV(Z)V
    .registers 3

    const/4 v0, 0x5

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    const/4 v0, 0x3

    return-void
.end method

.method public setForcedDims(IIZLandroid/content/Context;)V
    .registers 13

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    const/4 v7, 0x6

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    const/4 v0, 0x4

    const/4 v0, 0x1

    xor-int/lit8 v4, p3, 0x1

    const/4 v5, 0x6

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    const/4 v7, 0x1

    move v3, p2

    move-object v6, p4

    const/4 v7, 0x3

    invoke-virtual/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAspect(IIZZLandroid/content/Context;)V

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    return-void
.end method

.method public setOptions(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIIIIZILandroid/graphics/RectF;ZZZ)V
    .registers 16

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v0, 0x4

    invoke-virtual {p0, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    iput p10, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iput-object p11, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iput-boolean p12, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    const/4 v0, 0x1

    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    iput p8, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    iput-boolean p9, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iput-boolean p13, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    iput-boolean p14, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    return-void
.end method

.method public setOptions(Ljava/lang/String;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIII)V
    .registers 12
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x1

    const/4 v0, 0x3

    const/4 v1, 0x4

    if-ne p4, v0, :cond_7

    const/4 v2, 0x4

    goto :goto_8

    :cond_7
    move v2, p4

    :goto_8
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    const/4 v3, 0x4

    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    const/4 v3, 0x5

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    new-instance p2, Landroid/graphics/RectF;

    const/high16 p3, 0x42c80000    # 100.0f

    const/4 v3, 0x1

    const/4 p5, 0x0

    invoke-direct {p2, p5, p5, p3, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v3, 0x3

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v3, 0x2

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    const/4 p3, 0x1

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz p1, :cond_4e

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_4e

    if-ne p4, v1, :cond_42

    const/4 v3, 0x2

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    goto :goto_56

    :cond_42
    if-ne p4, v0, :cond_56

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v3, 0x5

    invoke-direct {p3, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;Z)V

    invoke-direct {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    goto :goto_56

    :cond_4e
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    :cond_56
    :goto_56
    const/4 v3, 0x0

    return-void
.end method

.method public setRotation(I)V
    .registers 3

    const/4 v0, 0x7

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    return-void
.end method

.method public setType(I)V
    .registers 4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->changeListener:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;

    if-eqz v0, :cond_a

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;->typeChanged(I)V

    :cond_a
    return-void
.end method

.method public updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V
    .registers 14

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    const/4 v9, 0x0

    if-eqz v0, :cond_4e

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v9, 0x1

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrBitmapDimensions(Landroid/content/Context;)[I

    move-result-object v0

    const/4 v9, 0x7

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v3, 0x1

    aget v0, v0, v3

    const/4 v9, 0x7

    div-int/lit8 v4, p2, 0x5a

    const/4 v9, 0x5

    rem-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_20

    const/4 v1, 0x1

    :cond_20
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/4 v9, 0x0

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    int-to-float v2, v2

    mul-float v3, v3, v2

    float-to-int v2, v3

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr p1, v4

    const/4 v9, 0x7

    int-to-float v0, v0

    mul-float p1, p1, v0

    const/4 v9, 0x1

    float-to-int p1, p1

    if-eqz v1, :cond_3c

    const/4 v9, 0x4

    move v4, p1

    goto :goto_3d

    :cond_3c
    move v4, v2

    :goto_3d
    if-eqz v1, :cond_42

    const/4 v9, 0x1

    move v5, v2

    goto :goto_43

    :cond_42
    move v5, p1

    :goto_43
    const/4 v6, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v3, p0

    move-object v8, p3

    const/4 v9, 0x1

    invoke-virtual/range {v3 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAspect(IIZZLandroid/content/Context;)V

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    :cond_4e
    return-void
.end method

.method updatePortionFromAspect(Landroid/content/Context;)V
    .registers 11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    const/4 v8, 0x4

    if-eqz v0, :cond_dc

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    const/4 v8, 0x0

    const/4 v1, 0x4

    const/4 v8, 0x4

    if-ne v0, v1, :cond_dc

    const/4 v8, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    if-eqz v0, :cond_dc

    const/4 v8, 0x7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrBitmapDimensions(Landroid/content/Context;)[I

    move-result-object p1

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v8, 0x1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v8, 0x0

    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget v2, v0, Landroid/graphics/PointF;->x:F

    const/high16 v3, 0x42c80000    # 100.0f

    sub-float v2, v3, v2

    const/4 v8, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    div-float/2addr v1, v3

    const/4 v2, 0x0

    const/4 v8, 0x0

    aget v4, p1, v2

    int-to-float v4, v4

    const/4 v8, 0x4

    mul-float v1, v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v1, v1, v4

    const/4 v8, 0x7

    iget v5, v0, Landroid/graphics/PointF;->y:F

    iget v6, v0, Landroid/graphics/PointF;->y:F

    const/4 v8, 0x4

    sub-float v6, v3, v6

    const/4 v8, 0x1

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/4 v8, 0x3

    div-float/2addr v5, v3

    const/4 v8, 0x7

    const/4 v6, 0x1

    const/4 v8, 0x3

    aget v7, p1, v6

    int-to-float v7, v7

    mul-float v5, v5, v7

    mul-float v5, v5, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    int-to-float v4, v4

    div-float/2addr v5, v4

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v8, 0x0

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    const/4 v8, 0x3

    int-to-float v5, v5

    const/4 v8, 0x3

    mul-float v5, v5, v1

    const/4 v8, 0x0

    mul-float v5, v5, v3

    const/4 v8, 0x3

    aget v2, p1, v2

    int-to-float v2, v2

    const/4 v8, 0x4

    div-float/2addr v5, v2

    const/4 v8, 0x4

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    int-to-float v2, v2

    mul-float v2, v2, v1

    mul-float v2, v2, v3

    aget p1, p1, v6

    int-to-float p1, p1

    div-float/2addr v2, p1

    const/4 v8, 0x1

    const/4 p1, 0x0

    const/4 v8, 0x5

    invoke-virtual {v4, p1, p1, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    const/4 v8, 0x2

    sub-float/2addr v2, v4

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/4 v8, 0x5

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v8, 0x4

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/4 v8, 0x6

    sub-float/2addr v0, v4

    const/4 v8, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v8, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    const/4 v8, 0x5

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/RectF;->top:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v8, 0x2

    iget v0, p1, Landroid/graphics/RectF;->right:F

    const/4 v8, 0x6

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v8, 0x7

    iput v0, p1, Landroid/graphics/RectF;->right:F

    const/4 v8, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v8, 0x4

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    :cond_dc
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage.OnChangeListener (com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage$OnChangeListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnChangeListener"
.end annotation


# virtual methods
.method public abstract typeChanged(I)V
.end method
