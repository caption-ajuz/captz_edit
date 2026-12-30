###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape (com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;
    }
.end annotation


# instance fields
.field public activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

.field public aspectX:I

.field public aspectY:I

.field public currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field currentPath:Landroid/graphics/Path;

.field isPreview:Z

.field public rect_roundedCorners:I


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v1, 0x1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->isPreview:Z

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->isPreview:Z

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setAspect()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setHandles()V

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    return-void
.end method

.method private addPointsToPath([F[FFF)V
    .registers 12

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    const/4 v6, 0x4

    move v3, p3

    const/4 v6, 0x2

    move v4, p4

    const/4 v6, 0x3

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFFZ)V

    return-void
.end method

.method private addPointsToPath([F[FFFZ)V
    .registers 12

    array-length v0, p1

    const/4 v5, 0x4

    array-length v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v5, 0x7

    const/4 v1, 0x1

    if-le v0, v1, :cond_3d

    const/4 v1, 0x0

    :goto_c
    if-ge v1, v0, :cond_34

    if-nez v1, :cond_21

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    aget v3, p1, v1

    const/4 v5, 0x7

    mul-float v3, v3, p3

    const/4 v5, 0x3

    aget v4, p2, v1

    mul-float v4, v4, p4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const/4 v5, 0x2

    goto :goto_31

    :cond_21
    const/4 v5, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    aget v3, p1, v1

    const/4 v5, 0x5

    mul-float v3, v3, p3

    aget v4, p2, v1

    const/4 v5, 0x0

    mul-float v4, v4, p4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_34
    const/4 v5, 0x5

    if-eqz p5, :cond_3d

    const/4 v5, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    :cond_3d
    return-void
.end method

.method private setAspect()V
    .registers 6

    const/4 v0, 0x1

    const/4 v4, 0x3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v2

    const/4 v4, 0x0

    aget v1, v1, v2

    const/4 v4, 0x4

    const/4 v2, 0x5

    const/16 v3, 0x1a

    const/4 v4, 0x5

    packed-switch v1, :pswitch_data_46

    goto :goto_45

    :pswitch_1a
    const/4 v1, 0x2

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    const/4 v4, 0x2

    goto :goto_45

    :pswitch_21
    const/4 v1, 0x3

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    goto :goto_45

    :pswitch_27
    const/16 v0, 0x13

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    const/16 v0, 0x11

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    goto :goto_45

    :pswitch_30
    const/16 v0, 0x9

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    const/4 v4, 0x2

    const/4 v0, 0x7

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    const/4 v4, 0x2

    goto :goto_45

    :pswitch_3a
    const/4 v4, 0x4

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    goto :goto_45

    :pswitch_40
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    const/4 v4, 0x4

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    :goto_45
    return-void

    :pswitch_data_46
    .packed-switch 0x1
        :pswitch_40
        :pswitch_40
        :pswitch_3a
        :pswitch_30
        :pswitch_27
        :pswitch_21
        :pswitch_21
        :pswitch_1a
    .end packed-switch
.end method

.method private setHandles()V
    .registers 6

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x2

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2e

    const/4 v3, 0x2

    const/4 v4, 0x0

    if-eq v0, v3, :cond_2e

    const/4 v3, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x7

    if-eq v0, v3, :cond_2e

    packed-switch v0, :pswitch_data_3e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->applyPreset1()V

    const/4 v4, 0x0

    goto :goto_3b

    :pswitch_22
    const/4 v4, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    const/4 v4, 0x0

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_00:Z

    const/4 v4, 0x3

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_01:Z

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_10:Z

    goto :goto_3b

    :cond_2e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    const/4 v4, 0x5

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->toggleAll(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_1H:Z

    const/4 v4, 0x1

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H1:Z

    :goto_3b
    const/4 v4, 0x5

    return-void

    nop

    :pswitch_data_3e
    .packed-switch 0x8
        :pswitch_22
        :pswitch_22
        :pswitch_22
        :pswitch_22
        :pswitch_22
    .end packed-switch
.end method


# virtual methods
.method public getInitialArea(IIZ)Landroid/graphics/RectF;
    .registers 9

    if-eqz p1, :cond_4

    if-nez p2, :cond_7

    :cond_4
    const/4 p1, 0x1

    const/4 v4, 0x5

    const/4 p2, 0x1

    :cond_7
    int-to-float v0, p1

    const/4 v4, 0x6

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    const/4 v4, 0x5

    int-to-float v1, v1

    const/4 v4, 0x4

    div-float/2addr v0, v1

    int-to-float v1, p2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    const/4 v4, 0x7

    int-to-float v2, v2

    const/4 v4, 0x4

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v4, 0x6

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    int-to-float v2, v2

    const/4 v4, 0x3

    mul-float v2, v2, v0

    const/4 v4, 0x0

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    int-to-float v3, v3

    mul-float v3, v3, v0

    const/4 v4, 0x1

    const/4 v0, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v0, v0, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x2

    if-eqz p3, :cond_40

    iget p3, v1, Landroid/graphics/RectF;->right:F

    const/4 v4, 0x2

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    iput p3, v1, Landroid/graphics/RectF;->right:F

    iget p3, v1, Landroid/graphics/RectF;->bottom:F

    const/4 v4, 0x6

    div-float/2addr p3, v0

    iput p3, v1, Landroid/graphics/RectF;->bottom:F

    :cond_40
    const/4 v4, 0x2

    new-instance p3, Landroid/graphics/Point;

    div-int/lit8 p1, p1, 0x2

    div-int/lit8 p2, p2, 0x2

    invoke-direct {p3, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    const/4 v4, 0x2

    iget p1, p3, Landroid/graphics/Point;->x:I

    int-to-float p1, p1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    const/4 v4, 0x1

    sub-float/2addr p1, p2

    iget p2, p3, Landroid/graphics/Point;->y:I

    const/4 v4, 0x4

    int-to-float p2, p2

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    sub-float/2addr p2, p3

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    return-object v1
.end method

.method public getPath(Landroid/graphics/RectF;)Landroid/graphics/Path;
    .registers 42

    move-object/from16 v6, p0

    move-object/from16 v6, p0

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-boolean v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->isPreview:Z

    const/4 v7, 0x3

    const/4 v7, 0x0

    if-eqz v0, :cond_4a

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    new-instance v1, Landroid/graphics/RectF;

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    int-to-float v2, v2

    mul-float v2, v2, v0

    iget v3, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    int-to-float v3, v3

    mul-float v0, v0, v3

    invoke-direct {v1, v7, v7, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/graphics/RectF;->offset(FF)V

    move-object v8, v1

    move-object v8, v1

    goto :goto_4e

    :cond_4a
    move-object/from16 v8, p1

    move-object/from16 v8, p1

    :goto_4e
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v9

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v15

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/high16 v10, 0x43340000    # 180.0f

    const v1, 0x3f6b851f    # 0.92f

    const/16 v17, 0x1

    const/16 v2, 0xc

    const/4 v3, 0x1

    const/4 v3, 0x4

    const/4 v4, 0x6

    const/4 v4, 0x3

    const/high16 v5, 0x3ec00000    # 0.375f

    const/high16 v11, 0x3e800000    # 0.25f

    const/high16 v12, 0x3f800000    # 1.0f

    const/high16 v13, 0x3f400000    # 0.75f

    const/4 v14, 0x6

    const/4 v14, 0x5

    const/high16 v16, 0x3f000000    # 0.5f

    const/high16 v18, 0x40000000    # 2.0f

    const/16 v19, 0x0

    packed-switch v0, :pswitch_data_4a6

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v8, v1}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto/16 :goto_498

    :pswitch_89
    new-array v1, v4, [F

    fill-array-data v1, :array_4d6

    new-array v2, v4, [F

    fill-array-data v2, :array_4e0

    const/4 v5, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move v3, v9

    move v4, v15

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFFZ)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v7, v7, v9, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_496

    :pswitch_af
    new-array v0, v2, [F

    fill-array-data v0, :array_4ea

    new-array v1, v2, [F

    fill-array-data v1, :array_506

    invoke-direct {v6, v0, v1, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_be
    const/16 v0, 0x8

    new-array v0, v0, [F

    fill-array-data v0, :array_522

    const/16 v1, 0x8

    new-array v1, v1, [F

    fill-array-data v1, :array_536

    invoke-direct {v6, v0, v1, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_d1
    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x3f28f5c3    # 0.66f

    mul-float v3, v3, v15

    invoke-direct {v2, v7, v7, v9, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v13, v13, v9

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v15

    const v3, 0x3db851ec    # 0.09f

    mul-float v3, v3, v9

    sget-object v4, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v13, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v9, v1

    mul-float v15, v15, v1

    const v1, 0x3d50e560    # 0.051f

    mul-float v9, v9, v1

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v2, v15, v9, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_496

    :pswitch_107
    const/4 v0, 0x2

    const/4 v0, 0x6

    new-array v0, v0, [F

    fill-array-data v0, :array_54a

    const/4 v1, 0x4

    const/4 v1, 0x6

    new-array v1, v1, [F

    fill-array-data v1, :array_55a

    invoke-direct {v6, v0, v1, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_11a
    new-array v0, v14, [F

    fill-array-data v0, :array_56a

    new-array v1, v14, [F

    fill-array-data v1, :array_578

    invoke-direct {v6, v0, v1, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_129
    new-array v0, v3, [F

    fill-array-data v0, :array_586

    new-array v1, v3, [F

    fill-array-data v1, :array_592

    invoke-direct {v6, v0, v1, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_138
    new-array v0, v2, [F

    fill-array-data v0, :array_59e

    new-array v1, v2, [F

    fill-array-data v1, :array_5ba

    invoke-direct {v6, v0, v1, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_147
    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v1, v9, v16

    invoke-virtual {v0, v1, v15}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v23, v9, v13

    const/high16 v2, 0x3f600000    # 0.875f

    mul-float v2, v2, v15

    const v3, 0x3fa8f5c2    # 1.3199999f

    mul-float v21, v9, v3

    const/16 v22, 0x0

    const/16 v24, 0x0

    move-object/from16 v18, v0

    move-object/from16 v18, v0

    move/from16 v19, v23

    move/from16 v20, v2

    move/from16 v20, v2

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const/high16 v3, 0x3f200000    # 0.625f

    mul-float v19, v9, v3

    const/16 v20, 0x0

    const v3, 0x3dcccccd    # 0.1f

    mul-float v3, v3, v15

    const v4, 0x3e4ccccd    # 0.2f

    mul-float v24, v15, v4

    move-object/from16 v18, v0

    move/from16 v21, v1

    move/from16 v21, v1

    move/from16 v22, v3

    move/from16 v22, v3

    move/from16 v23, v1

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v21, v9, v5

    const/16 v22, 0x0

    mul-float v4, v9, v11

    const/16 v24, 0x0

    move-object/from16 v18, v0

    move/from16 v19, v1

    move/from16 v19, v1

    move/from16 v20, v3

    move/from16 v20, v3

    move/from16 v23, v4

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v10, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v0, -0x415c28f6    # -0.32f

    mul-float v11, v9, v0

    const/4 v12, 0x4

    const/4 v12, 0x0

    move v13, v4

    move v14, v2

    move v14, v2

    move v2, v15

    move v15, v1

    move v15, v1

    move/from16 v16, v2

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_496

    :pswitch_1c1
    move v2, v15

    const/16 v0, 0xa

    new-array v0, v0, [F

    fill-array-data v0, :array_5d6

    const/16 v1, 0xa

    new-array v1, v1, [F

    fill-array-data v1, :array_5ee

    invoke-direct {v6, v0, v1, v9, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_1d5
    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    mul-float v0, v0, v1

    mul-float v0, v0, v16

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v8, v0, v0, v2}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_498

    :pswitch_1f4
    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v8, v1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto/16 :goto_498

    :pswitch_1fd
    move v2, v15

    move v2, v15

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_496

    :pswitch_215
    move v2, v15

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v1, v9, v16

    invoke-virtual {v0, v1, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_496

    :pswitch_22e
    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/RectF;

    iget v2, v8, Landroid/graphics/RectF;->left:F

    iget v3, v8, Landroid/graphics/RectF;->top:F

    iget v4, v8, Landroid/graphics/RectF;->right:F

    iget v5, v8, Landroid/graphics/RectF;->top:F

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v7

    mul-float v7, v7, v18

    add-float/2addr v5, v7

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v0, v1, v10, v10}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    goto/16 :goto_498

    :pswitch_249
    move v2, v15

    mul-float v0, v9, v18

    div-float v15, v2, v0

    invoke-static {v15, v5}, Ljava/lang/Math;->min(FF)F

    move-result v11

    new-array v1, v14, [F

    aput v11, v1, v19

    sub-float v0, v12, v11

    aput v0, v1, v17

    const/4 v5, 0x6

    const/4 v5, 0x2

    aput v12, v1, v5

    aput v0, v1, v4

    aput v11, v1, v3

    new-array v3, v14, [F

    fill-array-data v3, :array_606

    const/4 v5, 0x0

    const/4 v5, 0x0

    move-object/from16 v0, p0

    move-object/from16 v0, p0

    move v15, v2

    move-object v2, v3

    move v3, v9

    move v4, v15

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFFZ)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v1, Landroid/graphics/RectF;

    mul-float v11, v11, v18

    mul-float v11, v11, v9

    invoke-direct {v1, v7, v7, v11, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x42b40000    # 90.0f

    invoke-virtual {v0, v1, v2, v10}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_496

    :pswitch_28b
    mul-float v18, v18, v9

    div-float v0, v15, v18

    invoke-static {v0, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    new-array v1, v14, [F

    aput v7, v1, v19

    sub-float v0, v12, v0

    aput v0, v1, v17

    const/4 v2, 0x6

    const/4 v2, 0x2

    aput v12, v1, v2

    aput v0, v1, v4

    aput v7, v1, v3

    new-array v0, v14, [F

    fill-array-data v0, :array_614

    invoke-direct {v6, v1, v0, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_2ad
    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v2, 0x3dcccccd    # 0.1f

    mul-float v2, v2, v9

    const v3, 0x3f4ccccd    # 0.8f

    mul-float v3, v3, v15

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v4, 0x3f3ae148    # 0.73f

    mul-float v20, v15, v4

    const v4, 0x3d4ccccd    # 0.05f

    mul-float v21, v9, v4

    const v4, 0x3f2b851f    # 0.67f

    mul-float v4, v4, v15

    const v5, 0x3cf5c28f    # 0.03f

    mul-float v23, v9, v5

    const v5, 0x3f19999a    # 0.6f

    mul-float v24, v15, v5

    move-object/from16 v18, v0

    move/from16 v19, v2

    move/from16 v19, v2

    move/from16 v22, v4

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v5, -0x435c28f6    # -0.02f

    mul-float v26, v9, v5

    const v5, 0x3ef0a3d7    # 0.47f

    mul-float v24, v15, v5

    const v5, 0x3ca3d70a    # 0.02f

    mul-float v32, v9, v5

    const v5, 0x3e99999a    # 0.3f

    mul-float v29, v15, v5

    const v5, 0x3da3d70a    # 0.08f

    mul-float v30, v9, v5

    const v5, 0x3e570a3d    # 0.21f

    mul-float v31, v15, v5

    move-object/from16 v25, v0

    move/from16 v27, v24

    move/from16 v27, v24

    move/from16 v28, v32

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v5, 0x3e6b851f    # 0.23f

    mul-float v30, v9, v5

    mul-float v35, v15, v7

    const v5, 0x3f0f5c29    # 0.56f

    mul-float v36, v9, v5

    const v5, -0x42dc28f6    # -0.04f

    mul-float v37, v15, v5

    const v5, 0x3f3ae148    # 0.73f

    mul-float v38, v9, v5

    const v5, 0x3d4ccccd    # 0.05f

    mul-float v39, v15, v5

    move-object/from16 v33, v0

    move-object/from16 v33, v0

    move/from16 v34, v30

    move/from16 v34, v30

    invoke-virtual/range {v33 .. v39}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v5, 0x3f6147ae    # 0.88f

    mul-float v19, v9, v5

    const v5, 0x3df5c28f    # 0.12f

    mul-float v20, v15, v5

    mul-float v5, v9, v12

    const v7, 0x3e8a3d71    # 0.27f

    mul-float v22, v15, v7

    move-object/from16 v18, v0

    move/from16 v21, v5

    move/from16 v21, v5

    move/from16 v23, v5

    move/from16 v23, v5

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v7, 0x3f5c28f6    # 0.86f

    mul-float v25, v9, v7

    const v7, 0x3f547ae1    # 0.83f

    mul-float v26, v15, v7

    const v7, 0x3f30a3d7    # 0.69f

    mul-float v27, v9, v7

    const v7, 0x3f63d70a    # 0.89f

    mul-float v28, v15, v7

    move-object/from16 v22, v0

    move/from16 v24, v4

    invoke-virtual/range {v22 .. v28}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v4, 0x3f028f5c    # 0.51f

    mul-float v26, v9, v4

    const v4, 0x3f733333    # 0.95f

    mul-float v27, v15, v4

    const v4, 0x3eae147b    # 0.34f

    mul-float v28, v9, v4

    const v4, 0x3f666666    # 0.9f

    mul-float v29, v15, v4

    mul-float v31, v15, v1

    move-object/from16 v25, v0

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v28, v9, v1

    const v1, 0x3f6e147b    # 0.93f

    mul-float v29, v15, v1

    const v1, 0x3db851ec    # 0.09f

    mul-float v30, v9, v1

    const v1, 0x3f7851ec    # 0.97f

    mul-float v31, v15, v1

    const v1, 0x3f7d70a4    # 0.99f

    mul-float v33, v15, v1

    move-object/from16 v27, v0

    move-object/from16 v27, v0

    invoke-virtual/range {v27 .. v33}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v1, 0x3d23d70a    # 0.04f

    mul-float v19, v9, v1

    const v1, 0x3f70a3d7    # 0.94f

    mul-float v20, v15, v1

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v22, v15, v1

    move-object/from16 v18, v0

    move/from16 v21, v2

    move/from16 v23, v2

    move/from16 v24, v3

    invoke-virtual/range {v18 .. v24}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto/16 :goto_496

    :pswitch_3cf
    const/4 v0, 0x0

    const/4 v0, 0x7

    new-array v0, v0, [F

    fill-array-data v0, :array_622

    const/4 v1, 0x4

    const/4 v1, 0x7

    new-array v1, v1, [F

    fill-array-data v1, :array_634

    invoke-direct {v6, v0, v1, v9, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_496

    :pswitch_3e2
    sub-float v0, v15, v9

    div-float v1, v15, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v11, v11, v9

    invoke-virtual {v1, v11, v7}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v11, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v7, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v9, v16

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v9, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v9, v9, v13

    invoke-virtual {v1, v9, v0}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0, v9, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto/16 :goto_496

    :pswitch_41a
    mul-float v5, v5, v9

    invoke-static {v15, v5}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v15, v16

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v3, v15, v11

    invoke-virtual {v1, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sub-float v4, v9, v0

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v4, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v15, v13

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    goto :goto_496

    :pswitch_460
    sub-float v0, v9, v15

    div-float v1, v9, v18

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v15, v11

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v15, v16

    invoke-virtual {v1, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v0, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v15, v15, v13

    invoke-virtual {v1, v0, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0, v7, v15}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    :goto_496
    const/16 v19, 0x1

    :goto_498
    if-eqz v19, :cond_4a3

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    iget v1, v8, Landroid/graphics/RectF;->left:F

    iget v2, v8, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->offset(FF)V

    :cond_4a3
    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    return-object v0

    :pswitch_data_4a6
    .packed-switch 0x1
        :pswitch_460
        :pswitch_41a
        :pswitch_3e2
        :pswitch_3cf
        :pswitch_2ad
        :pswitch_28b
        :pswitch_249
        :pswitch_22e
        :pswitch_215
        :pswitch_1fd
        :pswitch_1f4
        :pswitch_1d5
        :pswitch_1c1
        :pswitch_147
        :pswitch_138
        :pswitch_129
        :pswitch_11a
        :pswitch_107
        :pswitch_d1
        :pswitch_be
        :pswitch_af
        :pswitch_89
    .end packed-switch

    :array_4d6
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
    .end array-data

    :array_4e0
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x0
    .end array-data

    :array_4ea
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3f000000    # 0.5f
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f000000    # 0.5f
        0x3dcccccd    # 0.1f
        0x0
        0x3ecccccd    # 0.4f
        0x0
    .end array-data

    :array_506
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x0
        0x3dcccccd    # 0.1f
        0x3f000000    # 0.5f
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f000000    # 0.5f
        0x3dcccccd    # 0.1f
    .end array-data

    :array_522
    .array-data 4
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3e99999a    # 0.3f
        0x0
        0x0
    .end array-data

    :array_536
    .array-data 4
        0x0
        0x0
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3e99999a    # 0.3f
    .end array-data

    :array_54a
    .array-data 4
        0x3e800000    # 0.25f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3f400000    # 0.75f
        0x3e800000    # 0.25f
        0x0
    .end array-data

    :array_55a
    .array-data 4
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
    .end array-data

    :array_56a
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
        0x3e4ccccd    # 0.2f
        0x0
    .end array-data

    :array_578
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3ec28f5c    # 0.38f
    .end array-data

    :array_586
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x0
    .end array-data

    :array_592
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
    .end array-data

    :array_59e
    .array-data 4
        0x0
        0x3ec7ae14    # 0.39f
        0x3f147ae1    # 0.58f
        0x3f051eb8    # 0.52f
        0x3f428f5c    # 0.76f
        0x3f2b851f    # 0.67f
        0x3f800000    # 1.0f
        0x3ef5c28f    # 0.48f
        0x3f11eb85    # 0.57f
        0x3e75c28f    # 0.24f
        0x3ebd70a4    # 0.37f
        0x0
    .end array-data

    :array_5ba
    .array-data 4
        0x3e3851ec    # 0.18f
        0x0
        0x3e8f5c29    # 0.28f
        0x3ea3d70a    # 0.32f
        0x3f0ccccd    # 0.55f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f30a3d7    # 0.69f
        0x3f266666    # 0.65f
        0x3ee66666    # 0.45f
        0x3ec7ae14    # 0.39f
        0x3e3851ec    # 0.18f
    .end array-data

    :array_5d6
    .array-data 4
        0x3f000000    # 0.5f
        0x3f1c28f6    # 0.61f
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3f4ccccd    # 0.8f
        0x3f000000    # 0.5f
        0x3e4ccccd    # 0.2f
        0x3e99999a    # 0.3f
        0x0
        0x3ec7ae14    # 0.39f
    .end array-data

    :array_5ee
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3ec28f5c    # 0.38f
        0x3f1c28f6    # 0.61f
        0x3f800000    # 1.0f
        0x3f428f5c    # 0.76f
        0x3f800000    # 1.0f
        0x3f1c28f6    # 0.61f
        0x3ec28f5c    # 0.38f
        0x3ec28f5c    # 0.38f
    .end array-data

    :array_606
    .array-data 4
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_614
    .array-data 4
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_622
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3ed1eb85    # 0.41f
        0x3e051eb8    # 0.13f
        0x3e2e147b    # 0.17f
        0x0
    .end array-data

    :array_634
    .array-data 4
        0x0
        0x0
        0x3f4ccccd    # 0.8f
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method public setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
    .registers 4

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setAspect()V

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->toggleAll(Z)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setHandles()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    const/4 v1, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape$1)
.class synthetic Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    :try_start_9
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_14
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_14} :catch_14

    :catch_14
    :try_start_14
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->darrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_14 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->varrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1f .. :try_end_2a} :catch_2a

    :catch_2a
    :try_start_2a
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_35
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2a .. :try_end_35} :catch_35

    :catch_35
    :try_start_35
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_40
    .catch Ljava/lang/NoSuchFieldError; {:try_start_35 .. :try_end_40} :catch_40

    :catch_40
    :try_start_40
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->post:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_4b
    .catch Ljava/lang/NoSuchFieldError; {:try_start_40 .. :try_end_4b} :catch_4b

    :catch_4b
    :try_start_4b
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->cpost:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_56
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4b .. :try_end_56} :catch_56

    :catch_56
    :try_start_56
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arc:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_62
    .catch Ljava/lang/NoSuchFieldError; {:try_start_56 .. :try_end_62} :catch_62

    :catch_62
    :try_start_62
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_62 .. :try_end_6e} :catch_6e

    :catch_6e
    :try_start_6e
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_7a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6e .. :try_end_7a} :catch_7a

    :catch_7a
    :try_start_7a
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oval:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_86
    .catch Ljava/lang/NoSuchFieldError; {:try_start_7a .. :try_end_86} :catch_86

    :catch_86
    :try_start_86
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_92
    .catch Ljava/lang/NoSuchFieldError; {:try_start_86 .. :try_end_92} :catch_92

    :catch_92
    :try_start_92
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->star:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_9e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_92 .. :try_end_9e} :catch_9e

    :catch_9e
    :try_start_9e
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->heart:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_aa
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9e .. :try_end_aa} :catch_aa

    :catch_aa
    :try_start_aa
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->lightning:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xf

    aput v2, v0, v1
    :try_end_b6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_aa .. :try_end_b6} :catch_b6

    :catch_b6
    :try_start_b6
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->diamond:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x10

    aput v2, v0, v1
    :try_end_c2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b6 .. :try_end_c2} :catch_c2

    :catch_c2
    :try_start_c2
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->pent:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x11

    aput v2, v0, v1
    :try_end_ce
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c2 .. :try_end_ce} :catch_ce

    :catch_ce
    :try_start_ce
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->hex:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x12

    aput v2, v0, v1
    :try_end_da
    .catch Ljava/lang/NoSuchFieldError; {:try_start_ce .. :try_end_da} :catch_da

    :catch_da
    :try_start_da
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble3:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x13

    aput v2, v0, v1
    :try_end_e6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_da .. :try_end_e6} :catch_e6

    :catch_e6
    :try_start_e6
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oct:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x14

    aput v2, v0, v1
    :try_end_f2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e6 .. :try_end_f2} :catch_f2

    :catch_f2
    :try_start_f2
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->exit:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x15

    aput v2, v0, v1
    :try_end_fe
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f2 .. :try_end_fe} :catch_fe

    :catch_fe
    :try_start_fe
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->drop:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x16

    aput v2, v0, v1
    :try_end_10a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_fe .. :try_end_10a} :catch_10a

    :catch_10a
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape.ShapeLabel (com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape$ShapeLabel)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ShapeLabel"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum arc:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum arrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum bubble1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum bubble2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum bubble3:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum cpost:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum darrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum diamond:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum drop:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum exit:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum heart:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum hex:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum lightning:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum oct:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum oval:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum pent:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum post:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum star:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum tri1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum tri2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field public static final enum varrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;


# direct methods
.method static constructor <clinit>()V
    .registers 16

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v1, 0x0

    const-string v2, "rect"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v2, 0x1

    const-string v3, "oval"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oval:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v3, 0x2

    const-string v4, "arc"

    invoke-direct {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arc:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v4, 0x3

    const-string v5, "arrow"

    invoke-direct {v0, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v5, 0x4

    const-string v6, "tri1"

    invoke-direct {v0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v6, 0x5

    const-string v7, "tri2"

    invoke-direct {v0, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v7, 0x6

    const-string v8, "star"

    invoke-direct {v0, v8, v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->star:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v8, 0x7

    const-string v9, "heart"

    invoke-direct {v0, v9, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->heart:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v9, 0x8

    const-string v10, "lightning"

    invoke-direct {v0, v10, v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->lightning:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v10, 0x9

    const-string v11, "diamond"

    invoke-direct {v0, v11, v10}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->diamond:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v11, 0xa

    const-string v12, "pent"

    invoke-direct {v0, v12, v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->pent:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v12, 0xb

    const-string v13, "hex"

    invoke-direct {v0, v13, v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->hex:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v13, 0xc

    const-string v14, "bubble1"

    invoke-direct {v0, v14, v13}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v14, 0xd

    const-string v15, "bubble2"

    invoke-direct {v0, v15, v14}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v15, 0xe

    const-string v14, "bubble3"

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble3:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-string v14, "darrow"

    const/16 v15, 0xf

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->darrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-string v14, "varrow"

    const/16 v15, 0x10

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->varrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-string v14, "oct"

    const/16 v15, 0x11

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oct:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-string v14, "exit"

    const/16 v15, 0x12

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->exit:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-string v14, "post"

    const/16 v15, 0x13

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->post:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-string v14, "cpost"

    const/16 v15, 0x14

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->cpost:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-string v14, "drop"

    const/16 v15, 0x15

    invoke-direct {v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->drop:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v0, 0x16

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    sget-object v14, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v14, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oval:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arc:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v3

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v4

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v6

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->star:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v7

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->heart:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v8

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->lightning:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v9

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->diamond:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v10

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->pent:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v11

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->hex:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v12

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    aput-object v1, v0, v13

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0xd

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble3:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0xe

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->darrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0xf

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->varrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0x10

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oct:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0x11

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->exit:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0x12

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->post:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0x13

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->cpost:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0x14

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->drop:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/16 v2, 0x15

    aput-object v1, v0, v2

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x3

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v1, 0x0

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x3

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape.handlesToggle (com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape$handlesToggle)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "handlesToggle"
.end annotation


# instance fields
.field active_00:Z

.field active_01:Z

.field active_0H:Z

.field active_10:Z

.field active_11:Z

.field active_1H:Z

.field active_H0:Z

.field active_H1:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_00:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_11:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H0:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H1:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_0H:Z

    return-void
.end method


# virtual methods
.method public applyPreset1()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_11:Z

    const/4 v1, 0x2

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_0H:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H0:Z

    const/4 v1, 0x4

    const/4 v0, 0x0

    const/4 v1, 0x5

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_01:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_10:Z

    const/4 v1, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_00:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H1:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_1H:Z

    return-void
.end method

.method toggleAll(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_11:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_00:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_0H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H1:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H0:Z

    const/4 v0, 0x4

    return-void
.end method

.method toggleMain(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_11:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_00:Z

    return-void
.end method

.method toggleSecondary(Z)V
    .registers 3

    const/4 v0, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_0H:Z

    const/4 v0, 0x3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H1:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H0:Z

    const/4 v0, 0x5

    return-void
.end method
