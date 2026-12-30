###### Class com.imaginstudio.imagetools.pixellab.font.customTypeface (com.imaginstudio.imagetools.pixellab.font.customTypeface)
.class public Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;
.super Ljava/lang/Object;


# instance fields
.field path:Ljava/lang/String;

.field typeface:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/graphics/Typeface;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->typeface:Landroid/graphics/Typeface;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->path:Ljava/lang/String;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->typeface:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getPath()Ljava/lang/String;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getTypeface()Landroid/graphics/Typeface;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->typeface:Landroid/graphics/Typeface;

    return-object v0
.end method
