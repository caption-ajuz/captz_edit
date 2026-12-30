###### Class com.imaginstudio.imagetools.pixellab.controls.filePicker.Item (com.imaginstudio.imagetools.pixellab.controls.filePicker.Item)
.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;
.super Ljava/io/File;

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/io/File;",
        "Ljava/lang/Comparable<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field private checkable:Z

.field private icon:Landroid/graphics/drawable/Drawable;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)V
    .registers 4

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->checkable:Z

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->icon:Landroid/graphics/drawable/Drawable;

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->checkable:Z

    return-void
.end method


# virtual methods
.method public compareTo(Ljava/io/File;)I
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x3

    if-eqz v0, :cond_12

    const/4 p1, -0x1

    const/4 v1, 0x3

    return p1

    :cond_12
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->isFile()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    const/4 v1, 0x4

    if-eqz p1, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->compareTo(Ljava/io/File;)I

    move-result p1

    const/4 v0, 0x0

    return p1
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->icon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public isCheckable()Z
    .registers 3

    const/4 v1, 0x6

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->checkable:Z

    return v0
.end method
