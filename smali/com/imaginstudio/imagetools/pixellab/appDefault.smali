###### Class com.imaginstudio.imagetools.pixellab.appDefault (com.imaginstudio.imagetools.pixellab.appDefault)
.class public Lcom/imaginstudio/imagetools/pixellab/appDefault;
.super Ljava/lang/Object;


# static fields
.field public static DIM_PRESET_DEFAULT:I = 0x0

.field public static DIM_PRESET_HIGH:I = 0x0

.field public static DIM_PRESET_LOW:I = 0x0

.field public static DIM_PRESET_ULTRA:I = 0x0

.field public static DIM_PRESET_VERY_HIGH:I = 0x0

.field static HOR:I = 0x0

.field static RAD:I = 0x0

.field public static final TAG:Ljava/lang/String; = "mydebug"

.field static VER:I = 0x0

.field public static final analyticsEnabled:Z = true

.field public static blueHighlightColor:I = 0x0

.field public static darkBlue:I = 0x0

.field public static defaultColors:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static defaultGradients:Ljava/util/ArrayList; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;",
            ">;"
        }
    .end annotation
.end field

.field public static isPremium:Z = false

.field public static final mainFontDir:Ljava/lang/String;

.field public static maxTextSizePx:I = 0x0

.field public static minTextSizePx:I = 0x0

.field public static final newShapeSizeDp:I = 0x3c

.field static packageName_dropbox:Ljava/lang/String;

.field static packageName_facebook:Ljava/lang/String;

.field static packageName_gplus:Ljava/lang/String;

.field static packageName_instagram:Ljava/lang/String;

.field static packageName_tumblr:Ljava/lang/String;

.field static packageName_twitter:Ljava/lang/String;

.field static packageName_whatsapp:Ljava/lang/String;

.field public static panelBgColor:I


# direct methods
.method static constructor <clinit>()V
    .registers 19

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/fonts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->mainFontDir:Ljava/lang/String;

    const/16 v0, 0x1e0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_LOW:I

    const/16 v0, 0x500

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    const/16 v0, 0x780

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_HIGH:I

    const/16 v0, 0xa00

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_VERY_HIGH:I

    const/16 v0, 0xcc0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_ULTRA:I

    const-string v0, "#0079ff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    const-string v0, "#f6f6f6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->panelBgColor:I

    const-string v0, "#8a96a7"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->darkBlue:I

    const/4 v0, 0x0

    sput-boolean v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    const/4 v1, 0x1

    sput v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->HOR:I

    const/4 v2, 0x2

    sput v2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0x24

    new-array v4, v4, [Ljava/lang/String;

    const-string v5, "#000000"

    aput-object v5, v4, v0

    const-string v6, "#ffffff"

    aput-object v6, v4, v1

    const-string v7, "#f44336"

    aput-object v7, v4, v2

    const/4 v7, 0x3

    const-string v8, "#ffcdd2"

    aput-object v8, v4, v7

    const/4 v8, 0x4

    const-string v9, "#b71c1c"

    aput-object v9, v4, v8

    const/4 v9, 0x5

    const-string v10, "#e91e63"

    aput-object v10, v4, v9

    const/4 v10, 0x6

    const-string v11, "#f8bbd0"

    aput-object v11, v4, v10

    const/4 v11, 0x7

    const-string v12, "#880e4f"

    aput-object v12, v4, v11

    const/16 v12, 0x8

    const-string v13, "#9c27b0"

    aput-object v13, v4, v12

    const/16 v13, 0x9

    const-string v14, "#673ab7"

    aput-object v14, v4, v13

    const/16 v14, 0xa

    const-string v15, "#3f51b5"

    aput-object v15, v4, v14

    const-string v15, "#2196f3"

    const/16 v16, 0xb

    aput-object v15, v4, v16

    const/16 v17, 0xc

    const-string v18, "#bbdefb"

    aput-object v18, v4, v17

    const/16 v17, 0xd

    const-string v18, "#0d47a1"

    aput-object v18, v4, v17

    const/16 v17, 0xe

    const-string v18, "#03a9f4"

    aput-object v18, v4, v17

    const/16 v17, 0xf

    const-string v18, "#00bcd4"

    aput-object v18, v4, v17

    const/16 v17, 0x10

    const-string v18, "#009688"

    aput-object v18, v4, v17

    const/16 v17, 0x11

    const-string v18, "#4caf50"

    aput-object v18, v4, v17

    const/16 v17, 0x12

    const-string v18, "#c8e6c9"

    aput-object v18, v4, v17

    const/16 v17, 0x13

    const-string v18, "#1b5e20"

    aput-object v18, v4, v17

    const/16 v17, 0x14

    const-string v18, "#8bc34a"

    aput-object v18, v4, v17

    const/16 v17, 0x15

    const-string v18, "#cddc39"

    aput-object v18, v4, v17

    const/16 v17, 0x16

    const-string v18, "#ffeb3b"

    aput-object v18, v4, v17

    const/16 v17, 0x17

    const-string v18, "#fff9c4"

    aput-object v18, v4, v17

    const/16 v17, 0x18

    const-string v18, "#f57f17"

    aput-object v18, v4, v17

    const/16 v17, 0x19

    const-string v18, "#ffc107"

    aput-object v18, v4, v17

    const/16 v17, 0x1a

    const-string v18, "#ff9800"

    aput-object v18, v4, v17

    const/16 v17, 0x1b

    const-string v18, "#ff5722"

    aput-object v18, v4, v17

    const/16 v17, 0x1c

    const-string v18, "#795548"

    aput-object v18, v4, v17

    const/16 v17, 0x1d

    const-string v18, "#9e9e9e"

    aput-object v18, v4, v17

    const/16 v17, 0x1e

    const-string v18, "#f5f5f5"

    aput-object v18, v4, v17

    const/16 v17, 0x1f

    const-string v18, "#e0e0e0"

    aput-object v18, v4, v17

    const/16 v17, 0x20

    const-string v18, "#bdbdbd"

    aput-object v18, v4, v17

    const/16 v17, 0x21

    const-string v18, "#757575"

    aput-object v18, v4, v17

    const/16 v17, 0x22

    const-string v18, "#212121"

    aput-object v18, v4, v17

    const/16 v17, 0x23

    const-string v18, "#607d8b"

    aput-object v18, v4, v17

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->defaultColors:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0x13

    new-array v4, v4, [Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v13, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const/high16 v12, -0x1000000

    const/4 v11, -0x1

    invoke-direct {v14, v13, v12, v11}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v14, v4, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->HOR:I

    const/4 v13, -0x1

    invoke-direct {v0, v11, v12, v13}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const-string v11, "#99daff"

    invoke-static {v11}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v11

    const-string v12, "#008080"

    invoke-static {v12}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v12

    invoke-direct {v0, v1, v11, v12}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v0, v4, v2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const-string v11, "#aec320"

    invoke-static {v11}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v11

    const-string v12, "#80940f"

    invoke-static {v12}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v12

    invoke-direct {v0, v1, v11, v12}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v0, v4, v7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const-string v7, "#d4a883"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    const-string v11, "#9c8fa1"

    invoke-static {v11}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v11

    invoke-direct {v0, v1, v7, v11}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v0, v4, v8

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->HOR:I

    const-string v7, "#239eca"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "#036082"

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v0, v1, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v0, v4, v9

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->HOR:I

    const-string v7, "#9e9e9e"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    invoke-static {v15}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v0, v1, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v0, v4, v10

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const-string v7, "#b3c9bc"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "#4b696b"

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v0, v1, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/4 v1, 0x7

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const-string v7, "#ffc107"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    const-string v8, "#00bcd4"

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v0, v1, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0x8

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    const-string v7, "#b6b6b6"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v0, v1, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0x9

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const-string v6, "#2f93c7"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    const-string v7, "#1f5e8a"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v0, v1, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0xa

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->VER:I

    const-string v6, "#fffde6"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    const-string v7, "#9a6696"

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v0, v1, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    aput-object v0, v4, v16

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    const-string v6, "#800080"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v5

    invoke-direct {v0, v1, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0xc

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    const-string v5, "#f0f0f0"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "#cfcfcf"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0, v1, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0xd

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    const-string v5, "#b5bb7b"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "#3a6367"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0, v1, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0xe

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    const-string v5, "#fba939"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "#ba2b60"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0, v1, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0xf

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    const-string v5, "#d4a883"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "#9c8fa1"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0, v1, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0x10

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    const-string v5, "#239eca"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "#036082"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0, v1, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0x11

    aput-object v0, v4, v1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    sget v1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->RAD:I

    const-string v5, "#b3c9bc"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v5

    const-string v6, "#4b696b"

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/appDefault;->fromHex(Ljava/lang/String;)I

    move-result v6

    invoke-direct {v0, v1, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    const/16 v1, 0x12

    aput-object v0, v4, v1

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->defaultGradients:Ljava/util/ArrayList;

    sput v2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->minTextSizePx:I

    const/16 v0, 0x96

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->spToPx(I)F

    move-result v0

    float-to-int v0, v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->maxTextSizePx:I

    const-string v0, "com.facebook.katana"

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_facebook:Ljava/lang/String;

    const-string v0, "com.twitter.android"

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_twitter:Ljava/lang/String;

    const-string v0, "com.google.android.apps.plus"

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_gplus:Ljava/lang/String;

    const-string v0, "com.whatsapp"

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_whatsapp:Ljava/lang/String;

    const-string v0, "com.instagram.android"

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_instagram:Ljava/lang/String;

    const-string v0, "com.dropbox.android"

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_dropbox:Ljava/lang/String;

    const-string v0, "com.tumblr"

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_tumblr:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fromHex(Ljava/lang/String;)I
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method
