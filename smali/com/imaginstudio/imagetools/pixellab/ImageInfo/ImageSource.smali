###### Class com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource (com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource)
.class public Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;
    }
.end annotation


# instance fields
.field assetFolder:Z

.field path:Ljava/lang/String;

.field sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    if-nez p1, :cond_e

    return-void

    :cond_e
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->fromBundle(Landroid/os/Bundle;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setAssetsPath(Ljava/lang/String;Z)V

    return-void
.end method

.method private fromBundle(Landroid/os/Bundle;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string v0, "FrsmAslgesciStrde"

    const-string v0, "imgSrcAssetFolder"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    const-string v0, "trimaShgPm"

    const-string v0, "imgSrcPath"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x7

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const-string v0, "pcoyogSieSTmrcru"

    const-string v0, "imgSrcSourceType"

    const/4 v2, 0x6

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2b

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object p1

    goto :goto_2d

    :cond_2b
    const/4 v2, 0x7

    const/4 p1, 0x0

    :goto_2d
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    return-void
.end method


# virtual methods
.method public checkValid()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    const/4 v0, 0x1

    goto :goto_13

    :cond_11
    const/4 v0, 0x5

    const/4 v0, 0x0

    :goto_13
    return v0
.end method

.method public compare(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)Z
    .registers 5

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_29

    const/4 v2, 0x7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    const/4 v2, 0x7

    if-eqz v0, :cond_29

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v0, v1, :cond_29

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    iget-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->compareStrings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_29

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    const/4 v2, 0x1

    iget-boolean p1, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    if-ne v0, p1, :cond_29

    const/4 p1, 0x1

    goto :goto_2b

    :cond_29
    const/4 p1, 0x6

    const/4 p1, 0x0

    :goto_2b
    return p1
.end method

.method public copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v4, 0x5

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v4, 0x3

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    const/4 v4, 0x6

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->set(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v1, 0x4

    return-object v0
.end method

.method public getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    return-object v0
.end method

.method public isAssetFolder()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    return v0
.end method

.method set(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;Ljava/lang/String;Z)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    return-void
.end method

.method public setAssetsPath(Ljava/lang/String;Z)V
    .registers 4

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v0, 0x0

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    return-void
.end method

.method public setLocalFilePath(Ljava/lang/String;)V
    .registers 4

    const/4 v1, 0x7

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 5

    new-instance v0, Landroid/os/Bundle;

    const/4 v3, 0x4

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v3, 0x7

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    const-string v2, "imgSrcAssetFolder"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v3, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->name()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x7

    const-string v2, "imgSrcSourceType"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    if-eqz v1, :cond_2c

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    const-string v2, "imgSrcPath"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2c
    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource.SourceType (com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource$SourceType)
.class public final enum Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "SourceType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

.field public static final enum assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

.field public static final enum local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v1, 0x0

    const-string v2, "local_file"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v2, 0x1

    const-string v3, "assets"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    aput-object v3, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    aput-object v1, v0, v2

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v1, 0x4

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x6

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;
    .registers 2

    const/4 v1, 0x7

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->clone()Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x5

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v1, 0x6

    return-object v0
.end method
