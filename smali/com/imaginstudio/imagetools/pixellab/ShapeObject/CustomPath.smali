###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;
    }
.end annotation


# static fields
.field private static final ACTION_TYPE_CIRCLE:Ljava/lang/String; = "c"

.field private static final ACTION_TYPE_FILL_TYPE:Ljava/lang/String; = "f"

.field private static final ACTION_TYPE_LINETO:Ljava/lang/String; = "l"

.field private static final ACTION_TYPE_OVAL:Ljava/lang/String; = "o"

.field private static final ACTION_TYPE_QUADTO:Ljava/lang/String; = "q"

.field private static final ACTION_TYPE_RECT:Ljava/lang/String; = "r"


# instance fields
.field public actions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;",
            ">;"
        }
    .end annotation
.end field

.field cache:Landroid/graphics/Path;

.field defaultDirection:Landroid/graphics/Path$Direction;

.field fillType:I

.field listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

.field syncFrozen:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    if-nez p1, :cond_1d

    return-void

    :cond_1d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->freezeSync()V

    const-string v0, "PtD"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_30

    :try_start_28
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->applyArrayData(Ljava/util/ArrayList;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2b} :catch_2c

    goto :goto_30

    :catch_2c
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_30
    :goto_30
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->unfreezeSync()V

    return-void
.end method

.method private addActionToPath(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;)V
    .registers 9

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    if-eqz v0, :cond_22

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->isMoveTo:Z

    const/4 v6, 0x0

    if-eqz v0, :cond_18

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_7b

    :cond_18
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_7b

    :cond_22
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    if-eqz v0, :cond_39

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x1:F

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y1:F

    const/4 v6, 0x5

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x2:F

    const/4 v6, 0x5

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y2:F

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/4 v6, 0x6

    goto :goto_7b

    :cond_39
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    if-eqz v0, :cond_4e

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->x:F

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->y:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->rad:F

    const/4 v6, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    goto :goto_7b

    :cond_4e
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    const/4 v6, 0x4

    if-eqz v0, :cond_68

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    const/4 v6, 0x3

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->left:F

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->top:F

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->right:F

    iget v4, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->bottom:F

    const/4 v6, 0x5

    iget-object v5, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->direction:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    const/4 v6, 0x2

    goto :goto_7b

    :cond_68
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    if-eqz v0, :cond_7b

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    const/4 v6, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    const/4 v6, 0x7

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    const/4 v6, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    const/4 v6, 0x4

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    :cond_7b
    :goto_7b
    const/4 v6, 0x2

    return-void
.end method

.method private applyArrayData(Ljava/util/ArrayList;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v11, 0x2

    const/4 v1, 0x0

    :goto_3
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_205

    const/4 v11, 0x4

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v11, 0x4

    const/4 v3, -0x1

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v11, 0x3

    const/16 v5, 0x63

    const/4 v6, 0x5

    const/4 v7, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x7

    const/4 v8, 0x3

    const/4 v11, 0x1

    const/4 v9, 0x2

    const/4 v10, 0x7

    const/4 v10, 0x1

    const/4 v11, 0x6

    if-eq v4, v5, :cond_75

    const/16 v5, 0x66

    if-eq v4, v5, :cond_6a

    const/16 v5, 0x6c

    if-eq v4, v5, :cond_5e

    const/16 v5, 0x6f

    if-eq v4, v5, :cond_53

    const/4 v11, 0x3

    const/16 v5, 0x71

    if-eq v4, v5, :cond_48

    const/16 v5, 0x72

    if-eq v4, v5, :cond_3b

    goto :goto_7f

    :cond_3b
    const/4 v11, 0x5

    const-string v4, "r"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v11, 0x6

    if-eqz v2, :cond_7f

    const/4 v11, 0x2

    const/4 v3, 0x4

    goto :goto_7f

    :cond_48
    const/4 v11, 0x6

    const-string v4, "q"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7f

    const/4 v3, 0x3

    goto :goto_7f

    :cond_53
    const-string v4, "o"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7f

    const/4 v3, 0x3

    const/4 v3, 0x5

    goto :goto_7f

    :cond_5e
    const-string v4, "l"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v11, 0x0

    if-eqz v2, :cond_7f

    const/4 v3, 0x2

    const/4 v11, 0x7

    goto :goto_7f

    :cond_6a
    const-string v4, "f"

    const/4 v11, 0x5

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7f

    const/4 v3, 0x0

    goto :goto_7f

    :cond_75
    const-string v4, "c"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7f

    const/4 v11, 0x1

    const/4 v3, 0x1

    :cond_7f
    :goto_7f
    if-eqz v3, :cond_1f0

    if-eq v3, v10, :cond_1b7

    if-eq v3, v9, :cond_181

    if-eq v3, v8, :cond_12d

    const/4 v11, 0x6

    if-eq v3, v7, :cond_dd

    if-eq v3, v6, :cond_91

    const/4 v11, 0x6

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_3

    :cond_91
    const/4 v11, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v11, 0x7

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    const/4 v11, 0x0

    new-instance v4, Landroid/graphics/RectF;

    add-int/lit8 v5, v1, 0x1

    const/4 v11, 0x4

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v6, v1, 0x2

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v11, 0x5

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    add-int/lit8 v7, v1, 0x3

    const/4 v11, 0x2

    invoke-virtual {p1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    add-int/lit8 v8, v1, 0x4

    const/4 v11, 0x0

    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    const/4 v11, 0x3

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v11, 0x4

    invoke-direct {v3, p0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;Landroid/graphics/RectF;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x5

    goto/16 :goto_3

    :cond_dd
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    add-int/lit8 v3, v1, 0x2

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v11, 0x4

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v3, v1, 0x3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v11, 0x5

    add-int/lit8 v3, v1, 0x4

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    const/4 v11, 0x4

    add-int/lit8 v3, v1, 0x5

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v11, 0x0

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    const/4 v11, 0x7

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToDirection(Ljava/lang/String;)Landroid/graphics/Path$Direction;

    move-result-object v9

    move-object v3, v10

    move-object v4, p0

    const/4 v11, 0x7

    invoke-direct/range {v3 .. v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v11, 0x0

    goto :goto_17d

    :cond_12d
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v11, 0x3

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    add-int/lit8 v3, v1, 0x2

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v11, 0x0

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v3, v1, 0x3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v11, 0x5

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v11, 0x1

    add-int/lit8 v3, v1, 0x4

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    add-int/lit8 v3, v1, 0x5

    const/4 v11, 0x7

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const/4 v11, 0x6

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToBool(Ljava/lang/String;)Z

    move-result v9

    move-object v3, v10

    move-object v4, p0

    move-object v4, p0

    const/4 v11, 0x2

    invoke-direct/range {v3 .. v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFZ)V

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_17d
    add-int/lit8 v1, v1, 0x6

    goto/16 :goto_3

    :cond_181
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v11, 0x7

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    add-int/lit8 v4, v1, 0x2

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    add-int/lit8 v5, v1, 0x3

    const/4 v11, 0x2

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v11, 0x4

    check-cast v5, Ljava/lang/String;

    const/4 v11, 0x1

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v6, v1, 0x1

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    const/4 v11, 0x6

    check-cast v6, Ljava/lang/String;

    const/4 v11, 0x6

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToBool(Ljava/lang/String;)Z

    move-result v6

    const/4 v11, 0x4

    invoke-direct {v3, p0, v4, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFZ)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ec

    :cond_1b7
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v11, 0x7

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v11, 0x6

    add-int/lit8 v5, v1, 0x2

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    const/4 v11, 0x5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    const/4 v11, 0x4

    add-int/lit8 v6, v1, 0x3

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    const/4 v11, 0x6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v11, 0x1

    invoke-direct {v3, p0, v4, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFF)V

    const/4 v11, 0x4

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1ec
    add-int/lit8 v1, v1, 0x4

    goto/16 :goto_3

    :cond_1f0
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v11, 0x1

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->setFillType(I)V

    add-int/lit8 v1, v1, 0x2

    const/4 v11, 0x1

    goto/16 :goto_3

    :cond_205
    const/4 v11, 0x7

    return-void
.end method

.method private copyActions()Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x7

    if-eqz v2, :cond_29

    const/4 v3, 0x6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    const/4 v3, 0x2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;->copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    goto :goto_11

    :cond_29
    return-object v0
.end method

.method private setFillType(I)V
    .registers 4

    const/4 v1, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_d

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    sget-object v0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    :cond_d
    return-void
.end method

.method private syncPath(Z)V
    .registers 6

    const/4 v3, 0x0

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    if-eqz v0, :cond_6

    return-void

    :cond_6
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v3, 0x7

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x7

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;->countChanged(I)V

    :cond_21
    const/4 v3, 0x3

    if-nez p1, :cond_29

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    :cond_29
    const/4 v3, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_37

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    const/4 v3, 0x7

    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    :cond_37
    const/4 v3, 0x6

    if-eqz p1, :cond_56

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    const/4 v3, 0x1

    if-nez p1, :cond_6d

    const/4 v3, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const/4 v3, 0x6

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addActionToPath(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;)V

    goto :goto_6d

    :cond_56
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_5c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    const/4 v3, 0x6

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addActionToPath(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;)V

    goto :goto_5c

    :cond_6d
    :goto_6d
    return-void
.end method


# virtual methods
.method public addCircle(FFF)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public addOval(Landroid/graphics/RectF;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;Landroid/graphics/RectF;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x5

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public addRect(FFFF)V
    .registers 12

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    move-object v0, p0

    move-object v0, p0

    move v1, p1

    const/4 v6, 0x0

    move v2, p2

    move v2, p2

    move v3, p3

    const/4 v6, 0x0

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method public addRect(FFFFLandroid/graphics/Path$Direction;)V
    .registers 16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v4, p2

    move v5, p3

    move v5, p3

    const/4 v9, 0x1

    move v6, p4

    move v6, p4

    move-object v7, p5

    move-object v7, p5

    const/4 v9, 0x7

    invoke-direct/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x7

    const/4 p1, 0x1

    const/4 v9, 0x5

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public addRect(Landroid/graphics/RectF;)V
    .registers 6

    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    const/4 v3, 0x5

    iget v2, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addRect(FFFF)V

    return-void
.end method

.method freezeSync()V
    .registers 3

    const/4 v0, 0x3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    return-void
.end method

.method public getInverted(Landroid/graphics/RectF;I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
    .registers 11

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;-><init>()V

    const/4 v0, 0x1

    invoke-direct {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->setFillType(I)V

    const/4 v7, 0x2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->copyActions()Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v0, 0x0

    invoke-direct {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    const/4 v7, 0x6

    iget v0, p1, Landroid/graphics/RectF;->left:F

    const/4 v7, 0x5

    int-to-float p2, p2

    const/4 v7, 0x6

    sub-float v1, v0, p2

    iget v0, p1, Landroid/graphics/RectF;->top:F

    sub-float v2, v0, p2

    const/4 v7, 0x3

    iget v0, p1, Landroid/graphics/RectF;->right:F

    add-float v3, v0, p2

    const/4 v7, 0x0

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    const/4 v7, 0x7

    add-float v4, p1, p2

    const/4 v7, 0x6

    sget-object v5, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    move-object v0, v6

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-object v6
.end method

.method public getLastPoint()Landroid/graphics/PointF;
    .registers 5

    const/4 v3, 0x2

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x6

    if-lez v1, :cond_67

    const/4 v3, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x6

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    if-eqz v1, :cond_3c

    const/4 v3, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v3, 0x3

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    iget v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    invoke-virtual {v0, v2, v1}, Landroid/graphics/PointF;->set(FF)V

    const/4 v3, 0x0

    goto :goto_67

    :cond_3c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x3

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x4

    instance-of v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    if-eqz v1, :cond_67

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x3

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    iget v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x2:F

    const/4 v3, 0x2

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y2:F

    const/4 v3, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/graphics/PointF;->set(FF)V

    :cond_67
    :goto_67
    const/4 v3, 0x3

    return-object v0
.end method

.method public getPath()Landroid/graphics/Path;
    .registers 3

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    return-object v0
.end method

.method public isEmpty()Z
    .registers 3

    const/4 v1, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public lineTo(FFZ)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v2, 0x4

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    const/4 v2, 0x3

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public quadTo(FFFFZ)V
    .registers 16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v9, 0x6

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    move-object v1, v8

    move-object v2, p0

    move-object v2, p0

    const/4 v9, 0x1

    move v3, p1

    move v4, p2

    const/4 v9, 0x5

    move v5, p3

    const/4 v9, 0x5

    move v6, p4

    move v7, p5

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFZ)V

    const/4 v9, 0x4

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x1

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public removeLast()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v3, 0x3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    const/4 v1, 0x1

    if-ge v0, v1, :cond_d

    const/4 v3, 0x0

    return-void

    :cond_d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    const/4 v3, 0x2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    instance-of v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    if-eqz v2, :cond_35

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->first:Z

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v3, 0x3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->removeLast()V

    goto :goto_47

    :cond_35
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x2

    sub-int/2addr v2, v1

    const/4 v3, 0x3

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v3, 0x5

    const/4 v0, 0x0

    const/4 v3, 0x5

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    :goto_47
    return-void
.end method

.method public reset()V
    .registers 4

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v2, 0x6

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    const/4 v2, 0x7

    if-eqz v0, :cond_16

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;->countChanged(I)V

    :cond_16
    return-void
.end method

.method public set(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V
    .registers 4

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    const/4 v1, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->copyActions()Ljava/util/ArrayList;

    move-result-object p1

    const/4 v1, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    const/4 v1, 0x5

    return-void
.end method

.method public setOnPathChangeListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    const/4 v0, 0x6

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 7

    new-instance v0, Landroid/os/Bundle;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v5, 0x1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    const/4 v5, 0x3

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "f"

    const-string v4, "f"

    aput-object v4, v2, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    const/4 v5, 0x2

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_46

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    const/4 v5, 0x3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    const/4 v5, 0x2

    invoke-virtual {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;->addToArrayList(Ljava/util/ArrayList;)V

    goto :goto_34

    :cond_46
    const-string v2, "PtD"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object v0
.end method

.method unfreezeSync()V
    .registers 3

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x3

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.ActionCircle (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath$ActionCircle)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ActionCircle"
.end annotation


# instance fields
.field public rad:F

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

.field public x:F

.field public y:F


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFF)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->x:F

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->y:F

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->rad:F

    return-void
.end method


# virtual methods
.method addToArrayList(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "c"

    const-string v2, "c"

    aput-object v2, v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->x:F

    const/4 v3, 0x5

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->y:F

    const/4 v3, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x6

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->rad:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;
    .registers 7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->x:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->y:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->rad:F

    const/4 v5, 0x6

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFF)V

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.ActionLineTo (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath$ActionLineTo)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ActionLineTo"
.end annotation


# instance fields
.field public isMoveTo:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

.field public x:F

.field public y:F


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFZ)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->isMoveTo:Z

    return-void
.end method


# virtual methods
.method addToArrayList(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x4

    const/4 v3, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v1, 0x0

    const-string v2, "l"

    const-string v2, "l"

    aput-object v2, v0, v1

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->isMoveTo:Z

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->boolToString(Z)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x6

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x7

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v3, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v3, 0x3

    return-void
.end method

.method copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;
    .registers 7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    const/4 v5, 0x3

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->isMoveTo:Z

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFZ)V

    const/4 v5, 0x4

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.ActionOval (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath$ActionOval)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ActionOval"
.end annotation


# instance fields
.field public rectF:Landroid/graphics/RectF;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;Landroid/graphics/RectF;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    return-void
.end method


# virtual methods
.method addToArrayList(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x2

    const/4 v1, 0x0

    const-string v2, "o"

    const-string v2, "o"

    aput-object v2, v0, v1

    const/4 v3, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v2, 0x3

    const/4 v3, 0x2

    aput-object v1, v0, v2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    const/4 v3, 0x0

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;
    .registers 9

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    const/4 v7, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    const/4 v7, 0x4

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    const/4 v7, 0x3

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/4 v7, 0x5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    const/4 v7, 0x2

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;Landroid/graphics/RectF;)V

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.ActionQuadTo (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath$ActionQuadTo)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ActionQuadTo"
.end annotation


# instance fields
.field public first:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

.field public x1:F

.field public x2:F

.field public y1:F

.field public y2:F


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFZ)V
    .registers 7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x1:F

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y1:F

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x2:F

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y2:F

    iput-boolean p6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->first:Z

    return-void
.end method


# virtual methods
.method addToArrayList(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x6

    const/4 v3, 0x0

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "q"

    const/4 v3, 0x2

    aput-object v2, v0, v1

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->first:Z

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->boolToString(Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x1:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    const/4 v2, 0x2

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y1:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v3, 0x6

    aput-object v1, v0, v2

    const/4 v3, 0x5

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x2:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v2, 0x4

    const/4 v3, 0x4

    aput-object v1, v0, v2

    const/4 v3, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y2:F

    const/4 v3, 0x5

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;
    .registers 10

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    const/4 v8, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x1:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y1:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x2:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y2:F

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->first:Z

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFZ)V

    const/4 v8, 0x4

    return-object v7
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.ActionRect (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath$ActionRect)
.class Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;
.super Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ActionRect"
.end annotation


# instance fields
.field public bottom:F

.field public direction:Landroid/graphics/Path$Direction;

.field public left:F

.field public right:F

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

.field public top:F


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFLandroid/graphics/Path$Direction;)V
    .registers 7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->left:F

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->top:F

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->right:F

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->bottom:F

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->direction:Landroid/graphics/Path$Direction;

    return-void
.end method


# virtual methods
.method addToArrayList(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x6

    const/4 v3, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "r"

    const-string v2, "r"

    aput-object v2, v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->direction:Landroid/graphics/Path$Direction;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->directionToString(Landroid/graphics/Path$Direction;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->left:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    const/4 v3, 0x7

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->top:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->right:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    const/4 v2, 0x4

    aput-object v1, v0, v2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->bottom:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x5

    aput-object v1, v0, v2

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;
    .registers 10

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    const/4 v8, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    const/4 v8, 0x2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->left:F

    const/4 v8, 0x3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->top:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->right:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->bottom:F

    const/4 v8, 0x7

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->direction:Landroid/graphics/Path$Direction;

    move-object v0, v7

    const/4 v8, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFLandroid/graphics/Path$Direction;)V

    return-object v7
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.OnPathChange (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath$OnPathChange)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnPathChange"
.end annotation


# virtual methods
.method public abstract countChanged(I)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath.PathAction (com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath$PathAction)
.class abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x400
    name = "PathAction"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract addToArrayList(Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method

.method abstract copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;
.end method
