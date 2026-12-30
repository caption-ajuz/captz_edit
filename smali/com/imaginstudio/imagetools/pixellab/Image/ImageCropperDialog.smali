###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog)
.class public Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;
.super Landroid/app/AlertDialog;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;
    }
.end annotation


# instance fields
.field actualImSize:[I

.field actualImSizeCropped:[I

.field private aspectButtonsHolder:Landroid/widget/LinearLayout;

.field private cancelButton:Landroid/widget/ImageButton;

.field private circleButton:Landroid/widget/ImageButton;

.field cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

.field private dialogLayout:Landroid/view/View;

.field private flipHButton:Landroid/widget/ImageButton;

.field private flipVButton:Landroid/widget/ImageButton;

.field private image:Landroid/graphics/Bitmap;

.field private imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

.field private lParamsAspectButtons:Landroid/widget/LinearLayout$LayoutParams;

.field private lockButton:Landroid/widget/ImageButton;

.field private maximizeButton:Landroid/widget/ImageButton;

.field private okButton:Landroid/widget/ImageButton;

.field private rotateCCWButton:Landroid/widget/ImageButton;

.field private rotateCWButton:Landroid/widget/ImageButton;

.field private sizeIndicator:Landroid/widget/TextView;

.field useNewDims:Landroid/support/v7/widget/AppCompatCheckBox;

.field zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field private zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
    .registers 23

    move-object v9, p0

    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x2

    new-array v0, v10, [I

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    const/4 v0, 0x0

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0a003a

    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setView(Landroid/view/View;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800ae

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-object v11, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p2

    move/from16 v3, p6

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p7

    move/from16 v8, p8

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZLandroid/graphics/RectF;IZZZ)V

    invoke-virtual {v11, v12}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->post(Ljava/lang/Runnable;)Z

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800ad

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->rotateCWButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->rotateCWButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$4;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800ac

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->rotateCCWButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->rotateCCWButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$5;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800ab

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->okButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800aa

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800a7

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    move/from16 v1, p5

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setSelected(Z)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800a6

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cancelButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cancelButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$8;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800a5

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->maximizeButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->maximizeButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$9;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800a8

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0800a9

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    move/from16 v1, p7

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setSelected(Z)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    move/from16 v1, p8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setSelected(Z)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f080055

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->aspectButtonsHolder:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x28

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lParamsAspectButtons:Landroid/widget/LinearLayout$LayoutParams;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lParamsAspectButtons:Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v10}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/16 v0, 0x9

    const/16 v1, 0x10

    invoke-direct {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/4 v2, 0x4

    const/4 v3, 0x3

    invoke-direct {p0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    invoke-direct {p0, v3, v10}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    invoke-direct {p0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    invoke-direct {p0, v10, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/4 v0, 0x6

    invoke-direct {p0, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/16 v1, 0x8

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v2, 0x7f080148

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->sizeIndicator:Landroid/widget/TextView;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvx-f7vrbLY;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvx-f7vrbLY;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v2, 0x7f0800b1

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v2, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setChild(Landroid/view/View;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-object v2, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setZoomWidget(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v2, 0x7f0800b0

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v2, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setNotifyOnChange(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->setZoomListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v2, 0x7f0800af

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v7/widget/AppCompatCheckBox;

    iput-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->useNewDims:Landroid/support/v7/widget/AppCompatCheckBox;

    if-nez p9, :cond_1d8

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->sizeIndicator:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->useNewDims:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {v0, v1}, Landroid/support/v7/widget/AppCompatCheckBox;->setVisibility(I)V

    :cond_1d8
    iget-object v0, v9, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->okButton:Landroid/widget/ImageButton;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$zyUnKIouKDm2-l6fwji_A9S676s;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$zyUnKIouKDm2-l6fwji_A9S676s;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    const/4 v0, 0x4

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/graphics/Bitmap;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->image:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 2

    const/4 v0, 0x7

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$300(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 2

    const/4 v0, 0x3

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    const/4 v0, 0x5

    return-object p0
.end method

.method static synthetic access$400(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 2

    const/4 v0, 0x6

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    const/4 v0, 0x6

    return-object p0
.end method

.method static synthetic access$500(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 2

    const/4 v0, 0x3

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$600(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/4 v0, 0x5

    return-object p0
.end method

.method private addAspect(II)V
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;

    const/4 v2, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;-><init>(Landroid/content/Context;IILandroid/view/View$OnClickListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0700f5

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v2, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->aspectButtonsHolder:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lParamsAspectButtons:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public synthetic lambda$new$0$ImageCropperDialog(FFZ)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    if-eqz v0, :cond_46

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p1, v2

    const/4 v4, 0x6

    aget v3, v0, p3

    int-to-float v3, v3

    mul-float p1, p1, v3

    float-to-int p1, p1

    const/4 v3, 0x5

    const/4 v3, 0x0

    aput p1, v1, v3

    div-float/2addr p2, v2

    const/4 p1, 0x1

    const/4 p1, 0x1

    xor-int/2addr p3, p1

    const/4 v4, 0x3

    aget p3, v0, p3

    int-to-float p3, p3

    const/4 v4, 0x6

    mul-float p2, p2, p3

    float-to-int p2, p2

    aput p2, v1, p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->sizeIndicator:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    aget v0, v0, v3

    const/4 v4, 0x6

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    aget p1, v0, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_46
    const/4 v4, 0x7

    return-void
.end method

.method public synthetic lambda$new$1$ImageCropperDialog(Landroid/view/View;)V
    .registers 10

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    if-eqz p1, :cond_47

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getCropBounds()Landroid/graphics/RectF;

    move-result-object v1

    const/4 v7, 0x2

    if-eqz v1, :cond_47

    const/4 v7, 0x3

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_47

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result p1

    cmpl-float p1, p1, v0

    const/4 v7, 0x3

    if-lez p1, :cond_47

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getImageRotation()I

    move-result v2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-boolean v3, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-boolean v4, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    const/4 v7, 0x1

    iget-boolean v5, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    const/4 v7, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->useNewDims:Landroid/support/v7/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroid/support/v7/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    const/4 v7, 0x0

    if-eqz p1, :cond_42

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    goto :goto_43

    :cond_42
    const/4 p1, 0x0

    :goto_43
    move-object v6, p1

    invoke-interface/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;->cropDone(Landroid/graphics/RectF;IZZZ[I)V

    :cond_47
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dismiss()V

    return-void
.end method

.method loadImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;II)V
    .registers 10

    const/4 v0, 0x0

    :try_start_1
    const/4 v5, 0x2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v1

    const/4 v5, 0x6

    if-eqz v1, :cond_be

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v1

    const/4 v5, 0x5

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v5, 0x5

    const/4 v3, 0x1

    const/4 v5, 0x0

    if-ne v1, v2, :cond_3a

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x5

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    const/4 v5, 0x7

    aget v1, v1, v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    aget v2, v2, v3

    invoke-static {v1, v2, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p2

    invoke-static {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v5, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->image:Landroid/graphics/Bitmap;

    goto/16 :goto_be

    :cond_3a
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v1

    const/4 v5, 0x3

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v5, 0x3

    if-ne v1, v2, :cond_be

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->isAssetFolder()Z

    move-result v2

    const/4 v5, 0x4

    if-eqz v2, :cond_7d

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v5, 0x5

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const/4 v5, 0x7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object p1

    const/4 v5, 0x4

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v5, 0x3

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x0

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x4

    aget-object p1, p1, v0

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x6

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_7d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object p1

    const/4 v5, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    const/4 v5, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v5, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    const/4 v5, 0x1

    aget v2, v2, v0

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    aget v3, v4, v3

    const/4 v5, 0x2

    invoke-static {v2, v3, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p2

    const/4 v5, 0x0

    invoke-static {p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->loadBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->image:Landroid/graphics/Bitmap;
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a7} :catch_a9

    const/4 v5, 0x3

    goto :goto_be

    :catch_a9
    move-exception p1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/4 v5, 0x5

    const-string p2, "Error loading image"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    const/4 v5, 0x0

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dismiss()V

    :cond_be
    :goto_be
    const/4 v5, 0x0

    return-void
.end method

.method public lockAspect(Z)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    if-eqz v0, :cond_14

    const/4 v2, 0x5

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;Z)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->post(Ljava/lang/Runnable;)Z

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    const/4 v2, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setSelected(Z)V

    :cond_14
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 5

    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;

    if-eqz v0, :cond_1c

    const/4 v2, 0x4

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    if-eqz v0, :cond_1c

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;->aspectX:I

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;->aspectY:I

    invoke-virtual {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setAspectAndLock(II)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setSelected(Z)V

    :cond_1c
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    const/4 v1, 0x2

    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz p1, :cond_1e

    const/4 v1, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    :cond_1e
    const/4 v1, 0x5

    return-void
.end method

.method public setAspectAndLock(II)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    if-eqz v0, :cond_12

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;II)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->post(Ljava/lang/Runnable;)Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setSelected(Z)V

    :cond_12
    const/4 v2, 0x0

    return-void
.end method

.method public setCircularSupported(Z)V
    .registers 4

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    const/4 v1, 0x7

    if-eqz p1, :cond_9

    const/4 p1, 0x6

    const/4 p1, 0x0

    goto :goto_b

    :cond_9
    const/16 p1, 0x8

    :goto_b
    const/4 v1, 0x3

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/4 v1, 0x3

    return-void
.end method

.method public setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$1)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setAspectAndLock(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

.field final synthetic val$x:I

.field final synthetic val$y:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;II)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;->val$x:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;->val$y:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v3, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;->val$x:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;->val$y:I

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setAspectAndLock(II)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass10 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$10)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x2

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    const/4 v1, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x1

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$400(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x2

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setSelected(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass11 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$11)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x3

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x4

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x7

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$500(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x4

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setSelected(Z)V

    const/4 v1, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass12 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$12)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public zoomReset()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$600(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V

    return-void
.end method

.method public zoomToggle(Z)V
    .registers 4

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x4

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$600(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toggleZoom(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$2)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockAspect(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

.field final synthetic val$toggle:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;Z)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->val$toggle:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v2, 0x7

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v2, 0x5

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->val$toggle:Z

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->toggleLockAspect(Z)V

    const/4 v2, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$3)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

.field final synthetic val$angle:I

.field final synthetic val$circular:Z

.field final synthetic val$flipH:Z

.field final synthetic val$flipV:Z

.field final synthetic val$portion:Landroid/graphics/RectF;

.field final synthetic val$reCrop:Z

.field final synthetic val$source:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZLandroid/graphics/RectF;IZZZ)V
    .registers 9

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$source:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$reCrop:Z

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$portion:Landroid/graphics/RectF;

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$angle:I

    iput-boolean p6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$circular:Z

    iput-boolean p7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$flipH:Z

    iput-boolean p8, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$flipV:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v8, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$source:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v3

    const/4 v8, 0x7

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getHeight()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->loadImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;II)V

    const/4 v8, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$100(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v8, 0x1

    if-eqz v0, :cond_53

    const/4 v8, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$100(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$reCrop:Z

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$portion:Landroid/graphics/RectF;

    goto :goto_45

    :cond_3b
    const/4 v8, 0x1

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v8, 0x7

    const/4 v4, 0x0

    invoke-direct {v0, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    :goto_45
    move-object v3, v0

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$angle:I

    iget-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$circular:Z

    const/4 v8, 0x5

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$flipH:Z

    const/4 v8, 0x1

    iget-boolean v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;->val$flipV:Z

    invoke-virtual/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setImage(Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZZZ)V

    :cond_53
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$4)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$4;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x2

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    const/4 v0, 0x1

    const/4 v1, 0x5

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotateImg(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$5)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$5;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotateImg(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$6)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x4

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->toggleLockAspect(Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x0

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$200(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x6

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setSelected(Z)V

    const/4 v1, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass7 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$7)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x1

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x2

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    const/4 v1, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x5

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$300(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;

    move-result-object p1

    const/4 v1, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v1, 0x7

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    const/4 v1, 0x0

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setSelected(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass8 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$8)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$8;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dismiss()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.AnonymousClass9 (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$9)
.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$9;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v0, 0x7

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->maximize()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.OnCropEventListener (com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog$OnCropEventListener)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnCropEventListener"
.end annotation


# virtual methods
.method public abstract cropDone(Landroid/graphics/RectF;IZZZ[I)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvxf7vrbLY (com.imaginstudio.imagetools.pixellab.Image.-$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvx-f7vrbLY)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvx-f7vrbLY;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvx-f7vrbLY;->f$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    return-void
.end method


# virtual methods
.method public final cropSizeChanged(FFZ)V
    .registers 6

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvx-f7vrbLY;->f$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-virtual {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lambda$new$0$ImageCropperDialog(FFZ)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.Image.$$Lambda$ImageCropperDialog$zyUnKIouKDm2l6fwji_A9S676s (com.imaginstudio.imagetools.pixellab.Image.-$$Lambda$ImageCropperDialog$zyUnKIouKDm2-l6fwji_A9S676s)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$zyUnKIouKDm2-l6fwji_A9S676s;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$zyUnKIouKDm2-l6fwji_A9S676s;->f$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/-$$Lambda$ImageCropperDialog$zyUnKIouKDm2-l6fwji_A9S676s;->f$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lambda$new$1$ImageCropperDialog(Landroid/view/View;)V

    return-void
.end method
