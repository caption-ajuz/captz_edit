###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector (com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector)
.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;
.super Landroid/widget/LinearLayout;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;
    }
.end annotation


# instance fields
.field addHere:Landroid/widget/LinearLayout;

.field selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

.field textureDelete:Landroid/widget/ImageButton;

.field textureName:Landroid/widget/TextView;

.field textureSelect:Landroid/widget/ImageButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
    .registers 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p6

    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    iput-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0a0074

    invoke-static {v3, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    if-eqz v1, :cond_1f

    mul-int/lit8 v3, p5, 0xa

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSizeShapeInverse(I)I

    move-result v3

    goto :goto_25

    :cond_1f
    mul-int/lit8 v3, p5, 0xa

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSizeInverse(I)I

    move-result v3

    :goto_25
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x7f08020e

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    const v4, 0x7f08020f

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureSelect:Landroid/widget/ImageButton;

    const v4, 0x7f08020c

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureDelete:Landroid/widget/ImageButton;

    iput-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$1;

    invoke-direct {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v4, p3

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->setImagePath(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v7

    const v8, 0x7f0c014a

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v7

    const v8, 0x7f0c0135

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x3

    move-object v8, v6

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v8

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;

    invoke-direct {v9, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V

    move/from16 v10, p4

    invoke-direct {v7, v8, v10, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v9

    const v10, 0x7f0c003c

    invoke-virtual {v9, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    mul-int/lit8 v14, p5, 0xa

    const/4 v15, 0x2

    move-object v10, v8

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v10

    const/16 v11, 0x11

    invoke-direct {v9, v10, v5, v11, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v9, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->toggleBubble(Ljava/lang/Boolean;)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v3, 0x7f0800a1

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;

    invoke-direct {v3, v0, v1, v8, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;ZLcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V

    invoke-virtual {v9, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    return-void
.end method


# virtual methods
.method public setDeleteTextureOnClick(Landroid/view/View$OnClickListener;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureDelete:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setImagePath(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V
    .registers 6

    const/4 v3, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_1b

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x1

    const v2, 0x7f0c01a7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2c

    :cond_1b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x2

    const v2, 0x7f0c01a6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2c
    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result p1

    const/4 v3, 0x4

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->toggleDeleteButton(Z)V

    return-void
.end method

.method public setNewTextureOnClick(Landroid/view/View$OnClickListener;)V
    .registers 4

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureSelect:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public toggleDeleteButton(Z)V
    .registers 7

    const v0, 0x7f08020d

    const/4 v4, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x7

    const/4 v1, 0x0

    const/4 v4, 0x5

    const/16 v2, 0x8

    if-eqz p1, :cond_12

    const/4 v4, 0x4

    const/4 v3, 0x0

    goto :goto_14

    :cond_12
    const/16 v3, 0x8

    :goto_14
    const/4 v4, 0x5

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureDelete:Landroid/widget/ImageButton;

    if-eqz p1, :cond_20

    const/4 v3, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    goto :goto_22

    :cond_20
    const/16 v3, 0x8

    :goto_22
    const/4 v4, 0x2

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    const/4 v4, 0x7

    if-eqz p1, :cond_2c

    goto :goto_2f

    :cond_2c
    const/4 v4, 0x5

    const/16 v1, 0x8

    :goto_2f
    const/4 v4, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector$1)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;-><init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    const/4 v0, 0x7

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureSelect:Landroid/widget/ImageButton;

    invoke-virtual {p1}, Landroid/widget/ImageButton;->performClick()Z

    const/4 v0, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector$2)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;-><init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

.field final synthetic val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    if-eqz p1, :cond_9

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;->maintainChanged(Z)V

    :cond_9
    const/4 v0, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector$3)
.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;-><init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

.field final synthetic val$forShape:Z

.field final synthetic val$scaleLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

.field final synthetic val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;ZLcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$forShape:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$scaleLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$forShape:Z

    const/4 v0, 0x5

    if-eqz p1, :cond_e

    const/4 v0, 0x2

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSizeShape(I)I

    move-result p1

    const/4 v0, 0x2

    goto :goto_13

    :cond_e
    const/4 v0, 0x6

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSize(I)I

    move-result p1

    :goto_13
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$scaleLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    const/4 v0, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    div-int/lit8 p1, p1, 0xa

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;->scaleChanged(I)V

    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    const/4 v0, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.textureSelectorInterface (com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector$textureSelectorInterface)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "textureSelectorInterface"
.end annotation


# virtual methods
.method public abstract maintainChanged(Z)V
.end method

.method public abstract scaleChanged(I)V
.end method
