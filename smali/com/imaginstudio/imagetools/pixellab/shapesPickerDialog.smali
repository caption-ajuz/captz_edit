###### Class com.imaginstudio.imagetools.pixellab.shapesPickerDialog (com.imaginstudio.imagetools.pixellab.shapesPickerDialog)
.class public Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;
.super Landroid/app/AlertDialog;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;
    }
.end annotation


# instance fields
.field dialogLayout:Landroid/view/View;

.field shapeEvent:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;)V
    .registers 10

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->shapeEvent:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0a0065

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dialogLayout:Landroid/view/View;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->setView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dialogLayout:Landroid/view/View;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f080116

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/support/v7/widget/GridLayout;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0801b9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$2;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_44
    if-ge v2, v1, :cond_7e

    aget-object v3, v0, v2

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapePreviewButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapePreviewButton;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    new-instance v5, Landroid/support/v7/widget/GridLayout$LayoutParams;

    invoke-direct {v5}, Landroid/support/v7/widget/GridLayout$LayoutParams;-><init>()V

    const/16 v6, 0x46

    invoke-virtual {p0, v6}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dpToPixels(I)I

    move-result v6

    iput v6, v5, Landroid/support/v7/widget/GridLayout$LayoutParams;->width:I

    iput v6, v5, Landroid/support/v7/widget/GridLayout$LayoutParams;->height:I

    const/4 v6, 0x5

    invoke-virtual {p0, v6}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dpToPixels(I)I

    move-result v6

    iput v6, v5, Landroid/support/v7/widget/GridLayout$LayoutParams;->bottomMargin:I

    iput v6, v5, Landroid/support/v7/widget/GridLayout$LayoutParams;->topMargin:I

    iput v6, v5, Landroid/support/v7/widget/GridLayout$LayoutParams;->rightMargin:I

    iput v6, v5, Landroid/support/v7/widget/GridLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapePreviewButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;

    invoke-direct {v5, p0, p2, v3}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapePreviewButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p1, v4}, Landroid/support/v7/widget/GridLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_44

    :cond_7e
    return-void
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v2, 0x2

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x2

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    const/4 v2, 0x6

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.shapesPickerDialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.shapesPickerDialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$1;
.super Landroid/graphics/drawable/Drawable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field pnt:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$1;->pnt:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 12

    const-string v9, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$1;->pnt:Landroid/graphics/Paint;

    new-instance v8, Landroid/graphics/RadialGradient;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    const/4 v9, 0x4

    int-to-float v1, v1

    const/4 v9, 0x5

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v2, v2, v1

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    int-to-float v4, v1

    const-string v1, "#fefefe"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const/4 v9, 0x4

    const-string v1, "#dfdfdf"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x1

    const/4 v3, 0x0

    move-object v1, v8

    move-object v1, v8

    const/4 v9, 0x0

    invoke-direct/range {v1 .. v7}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v9, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$1;->pnt:Landroid/graphics/Paint;

    const/4 v9, 0x7

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .registers 3

    const/4 v1, 0x3

    const/4 v0, -0x1

    return v0
.end method

.method public setAlpha(I)V
    .registers 3

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.shapesPickerDialog.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.shapesPickerDialog$2)
.class Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dismiss()V

    const/4 v0, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.shapesPickerDialog.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.shapesPickerDialog$3)
.class Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;

.field final synthetic val$label:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field final synthetic val$shapeEvent:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;->val$shapeEvent:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;->val$label:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;->val$shapeEvent:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;

    if-eqz p1, :cond_12

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;->val$label:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;->onShapePicked(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;

    const/4 v1, 0x0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;->dismiss()V

    :cond_12
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.shapesPickerDialog.shapePickEvent (com.imaginstudio.imagetools.pixellab.shapesPickerDialog$shapePickEvent)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog$shapePickEvent;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/shapesPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "shapePickEvent"
.end annotation


# virtual methods
.method public abstract onShapePicked(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
.end method
