###### Class com.imaginstudio.imagetools.pixellab.MainActivity (com.imaginstudio.imagetools.pixellab.MainActivity)
.class public Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.super Landroid/support/v7/app/AppCompatActivity;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;
.implements Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;
.implements Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;
.implements Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;,
        Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
    }
.end annotation


# static fields
.field private static final BASE64_PUBLIC_KEY:Ljava/lang/String; = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhhFt48jv897bNBrpZNrTWyO28s4XGWL+DRoKlpd7CfUu4r228P6d5RR8tyoU0PJqil2PjJS+5Sic/NOqFrfY2kby9D4gsKPxotNSQLVt1HVUQuMY1dfpbU3vUVwMsVHKmAJ+0tSDg0KBkEihD+kFoAC1iWhF0HMSWZXvJJhNuSCzuy6BzwnJNvTJPOqebSWqfTjGHCujxEncj2xazL5vYmlUllYzWKEDffuXeJtu9gT51QpM4QQuI1eW0KN5pmh0cXzlomb691Myue08XUCvmZ6qsbyMSK6HJoVpVUxXKFwpcCIXSYSEfkwioGTrMlysXavTu/3Xft2+hfcwkT5qYQIDAQAB"

.field public static final BROWSE_QUOTES:I = 0xc

.field private static final EXITED_BY_USER:Ljava/lang/String; = "exitedByUser"

.field public static final GET_IMAGE_BG_GALLERY:I = 0xd

.field public static final GET_IMAGE_SHAPE_TEXTURE_GALLERY:I = 0x2d

.field public static final GET_IMAGE_TEXT_TEXTURE_GALLERY:I = 0x13

.field public static final GET_IMPORT_SHAPE_GALLERY:I = 0x14

.field public static final GET_IMPORT_SHAPE_GALLERY_EDIT:I = 0x15

.field public static final PERSISTED_STATE:Ljava/lang/String; = "persistedState"

.field static final REQUEST_IMAGE_CAPTURE:I = 0x10

.field private static final SALT:[B

.field private static final USER_IN_EU:Ljava/lang/String; = "1X1EQoF"

.field private static final USER_PREMIUM:Ljava/lang/String; = "Ax3Rf3"

.field public static helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;


# instance fields
.field addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

.field public arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

.field private autoSaveHandler:Landroid/os/Handler;

.field private autoSaveInterval:J

.field autoSaveRunnable:Ljava/lang/Runnable;

.field public bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field public bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

.field billingClientConnected:Z

.field public colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

.field content:Landroid/widget/LinearLayout;

.field private currentAction:I

.field private currentProjectDir:Ljava/lang/String;

.field displayHeight:I

.field displayWidth:I

.field public drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

.field exitFScreen:Landroid/view/View;

.field private exitedByUser:Z

.field private fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

.field public gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

.field hiddenNonModal:Z

.field public history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

.field instanceState:Landroid/os/Bundle;

.field isFullscreen:Z

.field private layerHandleListener:Landroid/view/View$OnTouchListener;

.field layersHandle:Landroid/widget/ImageButton;

.field layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

.field layersLayout:Landroid/widget/LinearLayout;

.field private layersLayoutWidth:F

.field loadedContent:Z

.field private mBillingClient:Lcom/android/billingclient/api/BillingClient;

.field private mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

.field private mContext:Landroid/content/Context;

.field mCurrentPhotoFile:Ljava/io/File;

.field private mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/support/v4/app/Fragment;",
            ">;>;"
        }
    .end annotation
.end field

.field mInterstitialAd:Lcom/google/android/gms/ads/InterstitialAd;

.field private mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

.field mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

.field private minimizedLayersForAction:Z

.field openedQuotes:Z

.field public perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

.field previewContainer:Landroid/view/View;

.field previewPanel:Landroid/widget/RelativeLayout;

.field queryPurchasesRunnable:Ljava/lang/Runnable;

.field quickMultipleMenu:Landroid/widget/PopupWindow;

.field quickShapeMenu:Landroid/widget/PopupWindow;

.field quickTextMenu:Landroid/widget/PopupWindow;

.field public quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

.field rsc:Landroid/content/res/Resources;

.field saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

.field public shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

.field public stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

.field public textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

.field textStylesMenu:Landroid/widget/PopupWindow;

.field tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

.field toolsPanel:Landroid/view/View;

.field topBar:Landroid/view/View;

.field public usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

.field public vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

.field workingArea:Landroid/widget/FrameLayout;

.field public zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field public zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "vzK=L1M+{A[!AxH-Lt]0A_,BaJ}>tW>@oHOB`.^3EAG6_gr+ao?y;nQuIssh?-E"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->SALT:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    invoke-direct {p0}, Landroid/support/v7/app/AppCompatActivity;-><init>()V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;-><init>(Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x0

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayWidth:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayHeight:I

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadedContent:Z

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layerHandleListener:Landroid/view/View$OnTouchListener;

    const/high16 v2, 0x41200000    # 10.0f

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    const/16 v2, 0x3e8

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentAction:I

    const-wide/16 v2, 0x61a8

    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$poEcNELPUyJx6SeogQcB4rtf2xc;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$poEcNELPUyJx6SeogQcB4rtf2xc;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryPurchasesRunnable:Ljava/lang/Runnable;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    return-void
.end method

.method private aboutDialog()V
    .registers 10

    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v8, 0x7

    const v2, 0x7f0a001c

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/16 v3, 0x8

    const v2, 0x7f0801f3

    const/4 v8, 0x6

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v8, 0x4

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    const v2, 0x7f0801f4

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    const/4 v8, 0x6

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    const v2, 0x7f0801f6

    const/4 v8, 0x2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v8, 0x1

    check-cast v2, Landroid/widget/TextView;

    const-string v3, "Mod By Muhaz Mogar"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v3, 0x104000a

    invoke-virtual {v2, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f080002

    const/4 v8, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v8, 0x4

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v4

    const/4 v8, 0x2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v1

    const/4 v8, 0x5

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v1, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    :try_start_6d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "misc/credit"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    const/4 v8, 0x0

    new-instance v4, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    const-string v7, "UTF-8"

    invoke-direct {v6, v3, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    const/4 v8, 0x2

    invoke-direct {v4, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :goto_85
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8f

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_85

    :cond_8f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_92
    .catch Ljava/io/IOException; {:try_start_6d .. :try_end_92} :catch_94

    const/4 v8, 0x4

    goto :goto_99

    :catch_94
    move-exception v3

    const/4 v8, 0x2

    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    :goto_99
    const/4 v8, 0x3

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v8, 0x3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v8, 0x2

    if-nez v3, :cond_b0

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_b0
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)F
    .registers 2

    const/4 v0, 0x4

    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    return p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Z
    .registers 2

    iget-boolean p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    const/4 v0, 0x0

    return p0
.end method

.method static synthetic access$1000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneLoadingContent()V

    return-void
.end method

.method static synthetic access$1200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSave()V

    const/4 v0, 0x3

    return-void
.end method

.method static synthetic access$1300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)J
    .registers 4

    const/4 v2, 0x2

    iget-wide v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J

    return-wide v0
.end method

.method static synthetic access$1400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/os/Handler;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    const/4 v0, 0x6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removeObject()V

    return-void
.end method

.method static synthetic access$1600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    const/4 v0, 0x6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->promptSaveProject()V

    return-void
.end method

.method static synthetic access$1700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->takeCameraImage()V

    return-void
.end method

.method static synthetic access$1900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setProgressMessage(Landroid/app/ProgressDialog;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dismissExportDialog(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    const/4 v0, 0x4

    return-void
.end method

.method static synthetic access$201(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    const/4 v0, 0x5

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method static synthetic access$2200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;)V
    .registers 3

    const/4 v0, 0x7

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dismissProgressDialog(Landroid/app/ProgressDialog;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    const/4 v0, 0x6

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->clearHistory()V

    return-void
.end method

.method static synthetic access$2400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPresetOverwrite(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    const/4 v0, 0x4

    return-object p0
.end method

.method static synthetic access$2600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Z
    .registers 2

    const/4 v0, 0x4

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isNetworkAvailable()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->aboutDialog()V

    return-void
.end method

.method static synthetic access$2800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/content/Context;
    .registers 2

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Lcom/google/android/vending/licensing/LicenseChecker;
    .registers 2

    const/4 v0, 0x3

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    return-object p0
.end method

.method static synthetic access$301(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onBackPressed()V

    const/4 v0, 0x4

    return-void
.end method

.method static synthetic access$400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleFullscreen()V

    return-void
.end method

.method static synthetic access$500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteCurrObject()V

    return-void
.end method

.method static synthetic access$600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;
    .registers 2

    const/4 v0, 0x6

    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    return-object p0
.end method

.method static synthetic access$700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyBlankPreset()V

    return-void
.end method

.method static synthetic access$800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/content/Intent;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->handleImageReceiveFromOtherApp(Landroid/content/Intent;Ljava/lang/String;)V

    const/4 v0, 0x3

    return-void
.end method

.method static synthetic access$900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyDefaultPreset()V

    return-void
.end method

.method private applyBlankPreset()V
    .registers 3

    const/4 v1, 0x2

    const-string v0, "presets/z.blank"

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromAsset(Ljava/lang/String;)V

    return-void
.end method

.method private applyDefaultPreset()V
    .registers 7

    const-string v0, "des.tre/ulstespfa"

    const-string v0, "presets/1.default"

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromAsset(Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    if-nez v0, :cond_5d

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v5, 0x0

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/pixelLab/autosave"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAvailableAutosaves()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5d

    array-length v2, v1

    if-lez v2, :cond_5d

    new-instance v2, Landroid/app/AlertDialog$Builder;

    const/4 v5, 0x0

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f0c007c

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x4

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v3, 0x7f0c0163

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const v3, 0x1040009

    const/4 v4, 0x2

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v3, 0x1040013

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;

    invoke-direct {v4, p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v5, 0x2

    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_5d
    const/4 v5, 0x6

    return-void
.end method

.method private arrayToStr([Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    :goto_6
    const/4 v4, 0x6

    array-length v2, p1

    if-ge v1, v2, :cond_32

    const/4 v4, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, p1

    const/4 v4, 0x5

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_20

    const-string v3, "-"

    const-string v3, "-"

    goto :goto_22

    :cond_20
    const-string v3, ""

    :goto_22
    const/4 v4, 0x4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x1

    goto :goto_6

    :cond_32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private askPositionGrid()V
    .registers 12

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v10, 0x1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    const v1, 0x7f0701ac

    const/4 v10, 0x6

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/4 v10, 0x6

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v10, 0x6

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v10, 0x2

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/16 v2, 0x10

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/4 v10, 0x1

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v10, 0x3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getCurrentMarkerPosition()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v10, 0x7

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const/4 v10, 0x3

    const v3, 0x7f0c009e

    const/4 v10, 0x2

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v6, 0x1

    const/4 v8, 0x2

    move-object v3, v9

    move v7, v2

    const/4 v10, 0x4

    invoke-direct/range {v3 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x7

    const/4 v5, 0x0

    const/16 v6, 0x64

    invoke-direct {v3, v4, v5, v6, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v2

    invoke-virtual {v9, v5, v2, v5, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setPadding(IIII)V

    invoke-virtual {v0, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v10, 0x7

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;

    invoke-direct {v1, p0, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v10, 0x2

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;

    invoke-direct {v1, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    const v2, 0x104000a

    const/4 v10, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private askResetGrid()V
    .registers 6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v4, 0x5

    const v2, 0x7f0a0039

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x1

    check-cast v0, Landroid/widget/LinearLayout;

    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v4, 0x1

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;

    const/4 v4, 0x1

    invoke-direct {v3, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/widget/LinearLayout;)V

    const v0, 0x104000a

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v4, 0x4

    const/high16 v2, 0x1040000

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private autoSave()V
    .registers 13

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v11, 0x1

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x5

    new-instance v1, Ljava/io/File;

    const/4 v11, 0x2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const/4 v11, 0x5

    invoke-virtual {v3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/pixelLab/autosave"

    const/4 v11, 0x2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v11, 0x3

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "/pixelLab/autosave/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v1, v4}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    if-eqz v4, :cond_62

    array-length v7, v4

    const/4 v11, 0x2

    add-int/lit8 v7, v7, -0xa

    const/4 v11, 0x4

    goto :goto_63

    :cond_62
    const/4 v7, 0x0

    :goto_63
    if-lez v7, :cond_7b

    invoke-static {v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    const/4 v8, 0x0

    :goto_69
    if-ge v8, v7, :cond_7b

    const/4 v11, 0x1

    new-instance v9, Ljava/io/File;

    aget-object v10, v4, v8

    const/4 v11, 0x3

    invoke-direct {v9, v1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v11, 0x6

    invoke-static {v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_69

    :cond_7b
    const/4 v11, 0x2

    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v11, 0x3

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v7

    const/4 v11, 0x3

    invoke-virtual {v7}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v7

    const/4 v11, 0x0

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v11, 0x6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "aadm.l/bta"

    const-string v0, "/data.plab"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x0

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v11, 0x6

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_a9
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v11, 0x4

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putStateInBundle(Landroid/os/Bundle;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    const/4 v11, 0x2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v11, 0x6

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v7

    const/4 v11, 0x5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putNoMediaHere(Ljava/io/File;)V

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToJSON(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v11, 0x4

    if-eqz v0, :cond_f7

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    new-instance v1, Ljava/io/BufferedWriter;

    const/4 v11, 0x4

    invoke-direct {v1, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v1, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const/4 v11, 0x6

    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_f7
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_f7} :catch_f9

    :cond_f7
    const/4 v6, 0x0

    const/4 v6, 0x1

    :catch_f9
    if-nez v6, :cond_100

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    const/4 v11, 0x7

    goto :goto_105

    :cond_100
    const-string v0, "valid"

    invoke-static {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putEmptyFileHere(Ljava/io/File;Ljava/lang/String;)V

    :goto_105
    const/4 v11, 0x0

    return-void
.end method

.method private capitalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    if-eqz p1, :cond_38

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x3

    if-nez v0, :cond_b

    const/4 v2, 0x0

    goto :goto_38

    :cond_b
    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/4 v2, 0x6

    invoke-static {v0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v1

    const/4 v2, 0x4

    if-eqz v1, :cond_19

    return-object p1

    :cond_19
    const/4 v2, 0x6

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    const/4 v2, 0x6

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    const/4 v0, 0x1

    const/4 v2, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x4

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_38
    :goto_38
    const/4 v2, 0x6

    const-string p1, ""

    const-string p1, ""

    return-object p1
.end method

.method private clearHistory()V
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->clearHistory()I

    move-result v0

    const/16 v1, 0x14

    const/4 v2, 0x5

    if-le v0, v1, :cond_10

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    :cond_10
    const/4 v2, 0x3

    return-void
.end method

.method private createImageFile()Ljava/io/File;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/text/SimpleDateFormat;

    const/4 v3, 0x1

    const-string v1, "dmMyo_ymHMdHsyy"

    const-string v1, "yyyyMMdd_HHmmss"

    const/4 v3, 0x5

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x0

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CAMERA_"

    const/4 v3, 0x5

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x2

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x5

    const-string v0, ".jpg"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    return-object v2
.end method

.method private deleteCurrObject()V
    .registers 5

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x7

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    const v1, 0x7f0c0126

    const/4 v3, 0x3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0c0081

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x1

    const v2, 0x1040013

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$19;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$19;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x1040009

    const/4 v3, 0x0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static deleteDir(Ljava/io/File;)Z
    .registers 7

    const/4 v5, 0x5

    const/4 v0, 0x0

    const/4 v5, 0x6

    if-eqz p0, :cond_30

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v5, 0x7

    if-eqz v1, :cond_30

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_17
    const/4 v5, 0x4

    array-length v3, v1

    const/4 v5, 0x3

    if-ge v2, v3, :cond_30

    const/4 v5, 0x3

    new-instance v3, Ljava/io/File;

    aget-object v4, v1, v2

    const/4 v5, 0x5

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    move-result v3

    const/4 v5, 0x2

    if-nez v3, :cond_2d

    return v0

    :cond_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_30
    if-eqz p0, :cond_37

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_37
    return v0
.end method

.method private dismissExportDialog(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 4

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->isShowing()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    :try_start_9
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dismiss()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_c} :catch_c

    :catch_c
    :cond_c
    return-void
.end method

.method private dismissProgressDialog(Landroid/app/ProgressDialog;)V
    .registers 3

    const/4 v0, 0x2

    if-eqz p1, :cond_6

    :try_start_3
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_6} :catch_6

    :catch_6
    :cond_6
    return-void
.end method

.method private doneLoadingContent()V
    .registers 5

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    const/4 v3, 0x4

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadedContent:Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const/4 v3, 0x4

    const-string v1, "exitedByUser"

    const/4 v2, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method private doneSomething()Z
    .registers 3

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->hasHistory()Z

    move-result v0

    return v0
.end method

.method private expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v6, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v6, 0x6

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    const/4 v6, 0x6

    const v2, 0x7f01000c

    const v3, 0x7f01000d

    const/4 v6, 0x7

    const v4, 0x7f01000e

    const v5, 0x7f01000f

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/support/v4/app/FragmentTransaction;->setCustomAnimations(IIII)Landroid/support/v4/app/FragmentTransaction;

    const-string v2, "option_expand"

    const/4 v6, 0x7

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v3

    const/4 v6, 0x4

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v3, :cond_2a

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    :cond_2a
    const/4 v6, 0x3

    const-string v3, "trf_gbaloeotms"

    const-string v3, "fragment_tools"

    invoke-virtual {v0, v3}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    const/4 v6, 0x2

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_3c

    const/4 v6, 0x3

    invoke-virtual {v1, v0}, Landroid/support/v4/app/FragmentTransaction;->hide(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_3c
    const/4 v6, 0x0

    invoke-static {p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->newInstance(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    move-result-object p1

    const/4 v6, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    const/4 v6, 0x5

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const p2, 0x7f080219

    invoke-virtual {v1, p2, p1, v2}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    const/4 v6, 0x5

    const/4 p1, 0x0

    invoke-virtual {v1, p1}, Landroid/support/v4/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    :try_start_58
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_58 .. :try_end_5b} :catch_5c

    goto :goto_60

    :catch_5c
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_60
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizeLayers()V

    return-void
.end method

.method private getDate(J)Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p1

    const/4 v1, 0x4

    const/4 p2, 0x2

    const/4 v1, 0x2

    invoke-static {p2, p2, p1}, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x3

    return-object p1
.end method

.method private getState(Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 9

    const-string v0, "PixelLabState"

    const/4 v6, 0x6

    if-eqz p1, :cond_7d

    const-string v1, "persistedState"

    const/4 v6, 0x0

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x1

    if-nez v1, :cond_11

    const/4 v6, 0x5

    goto :goto_7d

    :cond_11
    const/4 v6, 0x5

    const/4 p1, 0x0

    :try_start_13
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v6, 0x5

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileInputStream;->available()I

    move-result v4

    new-array v4, v4, [B

    invoke-virtual {v3, v4}, Ljava/io/FileInputStream;->read([B)I

    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    array-length v3, v4

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5, v3}, Landroid/os/Parcel;->unmarshall([BII)V

    const/4 v6, 0x3

    invoke-virtual {v2, v5}, Landroid/os/Parcel;->setDataPosition(I)V

    invoke-virtual {v2}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object p1

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    const/4 v6, 0x6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getState: converted "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "ldn bttou "

    const-string v3, " to bundle"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x7

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_56} :catch_57

    goto :goto_7c

    :catch_57
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    const/4 v6, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ":tleee pg Stfti"

    const-string v3, "getState: file "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    const-string v1, " dlto nfcuel unrrnt, bdonenuniulg"

    const-string v1, " not found, returning null bundle"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x6

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7c
    return-object p1

    :cond_7d
    :goto_7d
    const-string v1, "s:sn eeivtroat outtstegep a"

    const-string v1, "getState: no previous state"

    const/4 v6, 0x6

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method

.method private handleImageReceiveFromOtherApp(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 14

    const-string v0, "android.intent.action.EDIT"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    const-string v0, "android.intent.action.VIEW"

    const/4 v10, 0x4

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v10, 0x7

    if-eqz v0, :cond_13

    goto :goto_28

    :cond_13
    const-string v0, "android.intent.action.SEND"

    const/4 v10, 0x7

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_25

    const-string p2, "android.intent.extra.STREAM"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    goto :goto_2d

    :cond_25
    const/4 p1, 0x0

    const/4 p1, 0x0

    goto :goto_2d

    :cond_28
    :goto_28
    const/4 v10, 0x2

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    :goto_2d
    :try_start_2d
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    const/4 v10, 0x3

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v10, 0x0

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    invoke-virtual {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v3, 0x0

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v10, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x7

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v0, p2

    move-object v1, p0

    const/4 v10, 0x3

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz v0, :cond_63

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v0

    const/4 v10, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v1

    invoke-virtual {p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setAspectAndLock(II)V

    :cond_63
    const/4 v10, 0x7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V
    :try_end_6f
    .catch Ljava/lang/Throwable; {:try_start_2d .. :try_end_6f} :catch_70

    goto :goto_85

    :catch_70
    move-exception p1

    const/4 v10, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f0c00d3

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_85
    return-void
.end method

.method private initBilling()V
    .registers 4

    invoke-static {p0}, Lcom/android/billingclient/api/BillingClient;->newBuilder(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    const/4 v2, 0x4

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$12;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient$Builder;->setListener(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    const/4 v2, 0x1

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$TGvja75tyRtsyD6Z7YUN7QyIB7g;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$TGvja75tyRtsyD6Z7YUN7QyIB7g;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient$Builder;->setListener(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient$Builder;->build()Lcom/android/billingclient/api/BillingClient;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryPurchasesRunnable:Ljava/lang/Runnable;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V

    const/4 v2, 0x4

    return-void
.end method

.method private isNetworkAvailable()Z
    .registers 3

    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    const/4 v1, 0x6

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method

.method private print(Ljava/lang/String;)V
    .registers 5

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x7

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 v2, 0x3

    return-void
.end method

.method private promptSaveProject()V
    .registers 9

    const/4 v7, 0x7

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v7, 0x6

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x7f0a0055

    invoke-virtual {v1, v3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v3, 0x7f08013a

    invoke-virtual {v1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/4 v7, 0x1

    check-cast v3, Landroid/widget/AutoCompleteTextView;

    new-instance v4, Ljava/io/File;

    const/4 v7, 0x4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v6

    const/4 v7, 0x3

    invoke-virtual {v6}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v6

    const/4 v7, 0x5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "/pixelLab/presets/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$28;

    const/4 v7, 0x6

    invoke-direct {v5, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$28;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v4, v5}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_58

    array-length v5, v4

    if-lez v5, :cond_58

    new-instance v5, Landroid/widget/ArrayAdapter;

    const v6, 0x1090003

    invoke-direct {v5, p0, v6, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    invoke-virtual {v3, v5}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_58
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v1, 0x104000a

    const/4 v7, 0x6

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;

    const/4 v7, 0x2

    invoke-direct {v4, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/widget/AutoCompleteTextView;)V

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v7, 0x7

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x5

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private putUiStateInBundle(Landroid/os/Bundle;)V
    .registers 8

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v5, 0x0

    const-string v1, "bgType"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v0

    const-string v1, "bgWidth"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v0

    const/4 v5, 0x5

    const-string v1, "bgHeight"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v0

    const-string v1, "bgColor"

    const/4 v5, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualWidth()I

    move-result v0

    const/4 v5, 0x2

    const-string v1, "WdamuAgciltbh"

    const-string v1, "bgActualWidth"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualHeight()I

    move-result v0

    const/4 v5, 0x1

    const-string v1, "bgActualHeight"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    const-string v1, "bgPhotoForcedDim"

    const/4 v5, 0x2

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v0

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v1

    const/4 v5, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x0

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v4

    const/4 v5, 0x7

    invoke-static {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->makeBundle(Landroid/graphics/RectF;IZZZ)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "bgPhotoCrop"

    const/4 v5, 0x5

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "Pthgooocrb"

    const-string v1, "bgPhotoSrc"

    const/4 v5, 0x3

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v0, 0x1

    const-string v1, "P2tbobVhg"

    const-string v1, "bgPhotoV2"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x3

    const-string v2, "bgGradientV2"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v5, 0x1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v1

    const-string v2, "bgRotation"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/4 v5, 0x6

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVisibility()I

    move-result v1

    const/4 v2, 0x5

    const/4 v2, 0x0

    if-nez v1, :cond_cc

    const/4 v1, 0x1

    goto :goto_cd

    :cond_cc
    const/4 v1, 0x0

    :goto_cd
    const-string v3, "effectVignetteEnabled"

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/4 v5, 0x2

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVignetteColor()I

    move-result v1

    const/4 v5, 0x2

    const-string v3, "effectVignetteColor"

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/4 v5, 0x0

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVignetteColorAlpha()I

    move-result v1

    const/4 v5, 0x1

    const-string v3, "effectVignetteAlpha"

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getVisibility()I

    move-result v1

    if-nez v1, :cond_f8

    const/4 v1, 0x1

    goto :goto_f9

    :cond_f8
    const/4 v1, 0x0

    :goto_f9
    const-string v3, "effectNoiseEnabled"

    const/4 v5, 0x3

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getNumberToRepeat()I

    move-result v1

    const/4 v5, 0x7

    const-string v3, "iffVottlNc2eeea"

    const-string v3, "effectNoiseVal2"

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    const/4 v5, 0x4

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getEffectAlpha()I

    move-result v1

    const/4 v5, 0x6

    const-string v3, "effectNoiseAlpha"

    const/4 v5, 0x6

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getVisibility()I

    move-result v1

    if-nez v1, :cond_124

    goto :goto_125

    :cond_124
    const/4 v0, 0x0

    :goto_125
    const-string v1, "effectStripesEnabled"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    const/4 v5, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getEffectAlpha()I

    move-result v0

    const/4 v5, 0x3

    const-string v1, "eSteflAprpfspchtei"

    const-string v1, "effectStripesAlpha"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getNumberToRepeat()I

    move-result v0

    const-string v1, "effectStripesVal2"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getBrightness()I

    move-result v0

    const-string v1, "BtnftliecsgcaehsfrV"

    const-string v1, "effectBrightnessVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContrast()I

    move-result v0

    const-string v1, "effectContrastVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getHue()I

    move-result v0

    const-string v1, "effectHueVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getSaturation()I

    move-result v0

    const-string v1, "effectSaturationVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v5, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const-string v1, "fragment_tools"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_187

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTab()I

    move-result v2

    :cond_187
    const/4 v5, 0x2

    const-string v0, "rbsaTcr"

    const-string v0, "currTab"

    const/4 v5, 0x1

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method private recycleFragments()V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v0

    const/4 v3, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x6

    if-eqz v2, :cond_2d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x5

    check-cast v2, Ljava/lang/ref/WeakReference;

    const/4 v3, 0x4

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    check-cast v2, Landroid/support/v4/app/Fragment;

    if-eqz v2, :cond_10

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentTransaction;->remove(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    const/4 v3, 0x6

    goto :goto_10

    :cond_2d
    :try_start_2d
    invoke-virtual {v0}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_30} :catch_30

    :catch_30
    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private removeObject()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeCurrentObject()V

    return-void
.end method

.method private requestNewInterstitial()V
    .registers 2

    return-void
.end method

.method private saveCurrentAsPresetOverwrite(Ljava/lang/String;)V
    .registers 10

    const/4 v7, 0x7

    new-instance v4, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v7, 0x7

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x3

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    const/4 v7, 0x1

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    const/4 v7, 0x6

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/pixelLab/presets/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x1

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x0

    new-instance v0, Ljava/io/File;

    const-string v1, "lbdma.pta"

    const-string v1, "data.plab"

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putStateInBundle(Landroid/os/Bundle;)V

    const/4 v7, 0x3

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    new-instance v5, Landroid/app/ProgressDialog;

    invoke-direct {v5, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0c014e

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x6

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v5}, Landroid/app/ProgressDialog;->show()V

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    move-object v0, v6

    move-object v1, p0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/File;Landroid/app/ProgressDialog;)V

    invoke-static {v6}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method

.method private saveState(Landroid/os/Bundle;Landroid/os/Bundle;)V
    .registers 8

    const/4 v4, 0x1

    const-string v0, "PibLoxaeSelta"

    const-string v0, "PixelLabState"

    const/4 v4, 0x6

    if-ne p1, p2, :cond_11

    const-string p1, "  sgebae a avtiatnsStisaet:ss"

    const-string p1, "saveState: saving state as is"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x5

    return-void

    :cond_11
    const/4 v4, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteAppFiles()V

    const/4 v1, 0x6

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getRandomString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    const/4 v4, 0x1

    const/4 p1, 0x0

    :try_start_24
    invoke-virtual {p0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p1

    invoke-virtual {v2}, Landroid/os/Parcel;->marshall()[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {p1, v3}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    const/4 v4, 0x3

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_37} :catch_39

    const/4 v4, 0x2

    goto :goto_3d

    :catch_39
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3d
    const/4 v4, 0x0

    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    const-string p1, "persistedState"

    invoke-virtual {p2, p1, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, " vvet teesd s:eaaaaastStst"

    const-string p2, "saveState: saved state as "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v4, 0x7

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x5

    return-void
.end method

.method private setProgressMessage(Landroid/app/ProgressDialog;Ljava/lang/String;)V
    .registers 4

    if-eqz p1, :cond_5

    :try_start_2
    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method private showCropForCurrentShape()V
    .registers 15

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v13, 0x6

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const/4 v13, 0x7

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v13, 0x1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v4

    const/4 v2, 0x6

    const/4 v2, 0x1

    const/4 v13, 0x4

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapPortion(Z)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapInRotation()I

    move-result v6

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isBitmapCircularCrop()Z

    move-result v7

    const/4 v8, 0x1

    const/4 v13, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isFlipHor()Z

    move-result v9

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isFlipVer()Z

    move-result v10

    const/4 v11, 0x0

    move-object v2, v12

    move-object v2, v12

    move-object v3, p0

    invoke-direct/range {v2 .. v11}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    const/4 v13, 0x1

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;I)V

    const/4 v13, 0x6

    invoke-virtual {v12, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    :cond_4f
    const/4 v13, 0x1

    return-void
.end method

.method private startAutoSave()V
    .registers 6

    const/4 v4, 0x4

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v4, 0x5

    return-void
.end method

.method private startBillingConnection(Ljava/lang/Runnable;Z)V
    .registers 6

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-eqz v0, :cond_15

    if-eqz p1, :cond_14

    const/4 v2, 0x4

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_14
    return-void

    :cond_15
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    const/4 v2, 0x5

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;Z)V

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    const/4 v2, 0x2

    return-void
.end method

.method private stopAutoSave()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private takeCameraImage()V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const/4 v4, 0x5

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    const/4 v4, 0x4

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_5c

    const/4 v1, 0x0

    :try_start_16
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createImageFile()Ljava/io/File;

    move-result-object v1
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1a} :catch_1a

    :catch_1a
    if-eqz v1, :cond_50

    const/4 v4, 0x4

    const-string v2, "com.imaginstudio.imagetools.pixellab.fileprovider"

    invoke-static {p0, v2, v1}, Landroid/support/v4/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const/high16 v2, 0x80000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v4, 0x7

    const-string v2, "output"

    const/4 v4, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    const/4 v4, 0x5

    if-gt v2, v3, :cond_4a

    const-string v2, ""

    const/4 v4, 0x2

    invoke-static {v2, v1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object v1

    const/4 v4, 0x7

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v4, 0x1

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_4a
    const/16 v1, 0x10

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_67

    :cond_50
    const/4 v4, 0x5

    const v0, 0x7f0c00d0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    goto :goto_67

    :cond_5c
    const v0, 0x7f0c00cf

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    :goto_67
    const/4 v4, 0x0

    return-void
.end method

.method private toggleFullscreen()V
    .registers 10

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v8, 0x3

    const/4 v5, 0x0

    const/4 v8, 0x1

    if-eqz v0, :cond_54

    const/4 v8, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    const/4 v8, 0x1

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V

    const/4 v8, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    const/4 v8, 0x1

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v8, 0x4

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v8, 0x3

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    goto/16 :goto_db

    :cond_54
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    mul-int/lit8 v6, v6, -0x1

    const/4 v8, 0x5

    int-to-float v6, v6

    const/4 v8, 0x7

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v8, 0x6

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v6, 0x96

    invoke-virtual {v0, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v8, 0x7

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    const/4 v8, 0x6

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v8, 0x5

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    const/4 v8, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    const/4 v8, 0x3

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/4 v8, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    const/4 v8, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    const/4 v8, 0x5

    int-to-float v3, v3

    const/4 v8, 0x4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v8, 0x0

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v4

    const/4 v8, 0x1

    int-to-float v4, v4

    const/4 v8, 0x1

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v8, 0x4

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setZoomLevel(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v8, 0x6

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v8, 0x1

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    :goto_db
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v8, 0x4

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    return-void
.end method

.method private toggleQuickActions(Z)V
    .registers 14

    const/4 v11, 0x5

    const v0, 0x7f08017a

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v11, 0x6

    const v1, 0x7f080179

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v11, 0x7

    const v2, 0x7f080178

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f080177

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/4 v11, 0x1

    const-wide/16 v4, 0x96

    const-wide/16 v4, 0x96

    const-wide/16 v6, 0xfa

    const/4 v11, 0x4

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz p1, :cond_6a

    if-eqz v0, :cond_6a

    if-eqz v1, :cond_6a

    if-eqz v2, :cond_6a

    const/4 v11, 0x0

    if-eqz v3, :cond_6a

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v11, 0x0

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v11, 0x0

    invoke-virtual {p1, v8}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v11, 0x1

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p1, 0x6

    const/4 p1, 0x1

    invoke-virtual {v2, p1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v3, p1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v11, 0x6

    goto :goto_a3

    :cond_6a
    const/4 v11, 0x7

    if-eqz v0, :cond_a3

    if-eqz v1, :cond_a3

    if-eqz v2, :cond_a3

    if-eqz v3, :cond_a3

    const/4 v11, 0x3

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v11, 0x7

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v11, 0x0

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p1, 0x0

    invoke-virtual {v2, p1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v3, p1}, Landroid/view/View;->setEnabled(Z)V

    :cond_a3
    :goto_a3
    const/4 v11, 0x2

    return-void
.end method

.method public static trimCache()V
    .registers 14

    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x0

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v13, 0x0

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/pixelLab/presets"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v13, 0x0

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/pixelLab/textstyles"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const/4 v13, 0x3

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/pixelLab/.cache"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x1

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v13, 0x5

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v13, 0x3

    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/lang/StringBuilder;

    const/4 v13, 0x7

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x5

    const-string v0, "leap/uspviteaoabLx"

    const-string v0, "/pixelLab/autosave"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$40;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$40;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x3

    const/4 v4, 0x0

    const/4 v13, 0x0

    if-eqz v0, :cond_a5

    array-length v7, v0

    const/4 v13, 0x0

    const/4 v8, 0x0

    :goto_7e
    if-ge v8, v7, :cond_a5

    const/4 v13, 0x7

    aget-object v9, v0, v8

    const/4 v13, 0x4

    new-instance v10, Ljava/io/File;

    const/4 v13, 0x2

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x3

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_7e

    :cond_a5
    const/4 v13, 0x2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$41;

    const/4 v13, 0x4

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$41;-><init>(Ljava/lang/String;)V

    const/4 v13, 0x5

    invoke-virtual {v5, v0}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x4

    if-eqz v0, :cond_e0

    const/4 v13, 0x1

    array-length v1, v0

    :goto_b6
    const/4 v13, 0x7

    if-ge v4, v1, :cond_e0

    aget-object v5, v0, v4

    new-instance v7, Ljava/io/File;

    const/4 v13, 0x1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    const/4 v13, 0x7

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v13, 0x4

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v13, 0x1

    invoke-direct {v7, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v13, 0x4

    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    add-int/lit8 v4, v4, 0x1

    const/4 v13, 0x7

    goto :goto_b6

    :cond_e0
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z
    :try_end_e6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e6} :catch_e7

    goto :goto_ec

    :catch_e7
    move-exception v0

    const/4 v13, 0x6

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_ec
    return-void
.end method


# virtual methods
.method public actionButtonClicked(Landroid/view/View;)V
    .registers 5

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_5a

    goto :goto_58

    :sswitch_8
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->undo(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    goto :goto_58

    :sswitch_c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showExportDialog()V

    goto :goto_58

    :sswitch_10
    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneSomething()Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    if-nez v1, :cond_1e

    goto :goto_20

    :cond_1e
    const/4 v1, 0x0

    goto :goto_22

    :cond_20
    :goto_20
    const/4 v2, 0x7

    const/4 v1, 0x1

    :goto_22
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->hideFirstItem(Z)V

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v2, 0x6

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->showAsDropDown(Landroid/view/View;)V

    goto :goto_58

    :sswitch_2d
    new-instance p1, Landroid/content/Intent;

    const/4 v2, 0x6

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0xc

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteOpened()V

    const/4 v2, 0x3

    goto :goto_58

    :sswitch_3f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v2, 0x0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->showAsDropDown(Landroid/view/View;)V

    const/4 v2, 0x3

    goto :goto_58

    :sswitch_47
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleLayers()V

    goto :goto_58

    :sswitch_4b
    const/4 v2, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v2, 0x3

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->toggle()V

    goto :goto_58

    :sswitch_53
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->showAsDropDown(Landroid/view/View;)V

    :goto_58
    return-void

    nop

    :sswitch_data_5a
    .sparse-switch
        0x7f08000f -> :sswitch_53
        0x7f08001d -> :sswitch_4b
        0x7f08001f -> :sswitch_47
        0x7f080020 -> :sswitch_3f
        0x7f080035 -> :sswitch_2d
        0x7f080037 -> :sswitch_10
        0x7f08003a -> :sswitch_c
        0x7f08003c -> :sswitch_8
    .end sparse-switch
.end method

.method activityResultLogic(IILandroid/content/Intent;)V
    .registers 16

    const/4 v0, 0x4

    const/4 v0, 0x1

    const/16 v1, 0xc

    if-eq p2, v1, :cond_7

    goto :goto_51

    :cond_7
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;

    invoke-direct {p2, p0, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/content/Intent;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v2, -0x7

    const/4 v2, -0x1

    if-eq v1, v2, :cond_4b

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0c004b

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v2, 0x7f0c0160

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v2, 0x1040013

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    invoke-direct {v3, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v2, 0x7f0c00b2

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;

    invoke-direct {v3, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_51

    :cond_4b
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :goto_51
    const/16 p2, 0xd

    if-eq p1, p2, :cond_1a9

    const/16 p2, 0x10

    if-eq p1, p2, :cond_164

    const/16 p2, 0x2d

    const/4 v1, 0x3

    const/4 v1, 0x0

    if-eq p1, p2, :cond_123

    const/high16 p2, 0x3f400000    # 0.75f

    packed-switch p1, :pswitch_data_1f0

    goto/16 :goto_1ef

    :pswitch_66
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v4, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    :try_start_7e
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object p1

    sget-object p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p3

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    invoke-static {p3, v2}, Ljava/lang/Math;->max(II)I

    move-result p3

    int-to-float p3, p3

    mul-float p3, p3, p2

    float-to-int p2, p3

    int-to-float p2, p2

    aget p3, p1, v1

    int-to-float p3, p3

    div-float p3, p2, p3

    aget v2, p1, v0

    int-to-float v2, v2

    div-float/2addr p2, v2

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p3

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrShapeState(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    const/4 v5, 0x2

    const/4 v5, 0x1

    aget p3, p1, v1

    int-to-float p3, p3

    mul-float p3, p3, p2

    float-to-int v6, p3

    aget p1, p1, v0

    int-to-float p1, p1

    mul-float p1, p1, p2

    float-to-int v7, p1

    invoke-virtual/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->editCurrShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZII)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showCropForCurrentShape()V
    :try_end_c5
    .catch Ljava/lang/Exception; {:try_start_7e .. :try_end_c5} :catch_c7

    goto/16 :goto_1ef

    :catch_c7
    move-exception p1

    goto/16 :goto_1ef

    :pswitch_ca
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    invoke-virtual {v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    :try_start_da
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object p1

    sget-object p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p3

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    invoke-static {p3, v2}, Ljava/lang/Math;->max(II)I

    move-result p3

    int-to-float p3, p3

    mul-float p3, p3, p2

    float-to-int p2, p3

    int-to-float p2, p2

    aget p3, p1, v1

    int-to-float p3, p3

    div-float p3, p2, p3

    aget v2, p1, v0

    int-to-float v2, v2

    div-float/2addr p2, v2

    invoke-static {p3, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    const/4 v5, 0x5

    const/4 v5, 0x1

    const/4 v6, 0x7

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v7, 0x0

    aget p3, p1, v1

    int-to-float p3, p3

    mul-float p3, p3, p2

    float-to-int p3, p3

    int-to-float v8, p3

    aget p1, p1, v0

    int-to-float p1, p1

    mul-float p1, p1, p2

    float-to-int p1, p1

    int-to-float v9, p1

    invoke-virtual/range {v2 .. v9}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showCropForCurrentShape()V
    :try_end_11e
    .catch Ljava/lang/Exception; {:try_start_da .. :try_end_11e} :catch_120

    goto/16 :goto_1ef

    :catch_120
    move-exception p1

    goto/16 :goto_1ef

    :cond_123
    :pswitch_123
    const/16 p2, 0x13

    if-ne p1, p2, :cond_128

    goto :goto_12a

    :cond_128
    const/4 v0, 0x3

    const/4 v0, 0x0

    :goto_12a
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    new-instance v5, Landroid/graphics/RectF;

    const/high16 p3, 0x42c80000    # 100.0f

    const/4 v2, 0x7

    const/4 v2, 0x0

    invoke-direct {v5, v2, v2, p3, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v6, 0x7

    const/4 v6, 0x0

    const/4 v7, 0x5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v9, 0x0

    const/4 v10, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x6

    const/4 v11, 0x0

    move-object v2, p2

    move-object v3, p0

    move-object v3, p0

    invoke-direct/range {v2 .. v11}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    invoke-virtual {p2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCircularSupported(Z)V

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;

    invoke-direct {p3, p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;ZLjava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    goto/16 :goto_1ef

    :cond_164
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    invoke-virtual {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v3, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v5, 0x0

    const/4 v6, 0x6

    const/4 v6, 0x0

    const/4 v7, 0x5

    const/4 v7, 0x0

    const/4 v8, 0x6

    const/4 v8, 0x0

    const/4 v9, 0x6

    const/4 v9, 0x1

    move-object v0, p2

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean p3, p3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz p3, :cond_19d

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result p3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v0

    invoke-virtual {p2, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setAspectAndLock(II)V

    :cond_19d
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;

    invoke-direct {p3, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    goto :goto_1ef

    :cond_1a9
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    invoke-virtual {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v3, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v4, 0x0

    const/4 v5, 0x7

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/4 v6, 0x0

    const/4 v7, 0x5

    const/4 v7, 0x0

    const/4 v8, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v9, 0x1

    move-object v0, p2

    move-object v1, p0

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean p3, p3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz p3, :cond_1e4

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result p3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v0

    invoke-virtual {p2, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setAspectAndLock(II)V

    :cond_1e4
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;

    invoke-direct {p3, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    :goto_1ef
    return-void

    :pswitch_data_1f0
    .packed-switch 0x13
        :pswitch_123
        :pswitch_ca
        :pswitch_66
    .end packed-switch
.end method

.method addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 7

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1e

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v2, :cond_1b

    const/4 v3, 0x3

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    const/4 v3, 0x5

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;

    invoke-direct {v2, p0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_1b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1e
    const/4 v3, 0x1

    return-void
.end method

.method public applyStyle(Ljava/lang/String;Z)V
    .registers 6

    const/4 v2, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    const/4 v2, 0x7

    if-eqz v0, :cond_50

    const-string v1, "al.ata/dcb"

    const-string v1, "/data.plab"

    if-eqz p2, :cond_27

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->assetJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    goto :goto_43

    :cond_27
    const/4 v2, 0x2

    new-instance p2, Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fileJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {p0, p2, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    move-result-object p1

    :goto_43
    const/4 v2, 0x3

    if-eqz p1, :cond_50

    const/4 v2, 0x6

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    const/4 p2, 0x7

    const/4 p2, 0x0

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyBundle(Landroid/os/Bundle;ZZ)V

    :cond_50
    const/4 v2, 0x6

    return-void
.end method

.method assetJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/4 v5, 0x1

    const/4 v1, 0x0

    :try_start_6
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    new-instance v0, Ljava/io/BufferedReader;

    const/4 v5, 0x7

    new-instance v2, Ljava/io/InputStreamReader;

    const/4 v5, 0x3

    invoke-direct {v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance p1, Ljava/lang/StringBuffer;

    const/4 v5, 0x7

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v2, 0x400

    new-array v2, v2, [C

    :goto_20
    invoke-virtual {v0, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    const/4 v5, 0x5

    if-lez v3, :cond_2e

    const/4 v5, 0x0

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v4, v3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_2c} :catch_3e

    const/4 v5, 0x6

    goto :goto_20

    :cond_2e
    :try_start_2e
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_37
    .catch Lorg/json/JSONException; {:try_start_2e .. :try_end_37} :catch_38
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_37} :catch_3e

    goto :goto_44

    :catch_38
    move-exception p1

    :try_start_39
    const/4 v5, 0x5

    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_3d} :catch_3e

    goto :goto_43

    :catch_3e
    move-exception p1

    const/4 v5, 0x7

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_43
    move-object v0, v1

    :goto_44
    :try_start_44
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object v1
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_48} :catch_48

    :catch_48
    return-object v1
.end method

.method checkPermissionsAndDo(Ljava/lang/Runnable;)V
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;

    const/4 v3, 0x2

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    new-instance p1, Lcom/gun0912/tedpermission/TedPermission;

    invoke-direct {p1, p0}, Lcom/gun0912/tedpermission/TedPermission;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    invoke-virtual {p1, v0}, Lcom/gun0912/tedpermission/TedPermission;->setPermissionListener(Lcom/gun0912/tedpermission/PermissionListener;)Lcom/gun0912/tedpermission/TedPermission;

    move-result-object p1

    const v0, 0x7f0c00ba

    invoke-virtual {p1, v0}, Lcom/gun0912/tedpermission/TedPermission;->setDeniedMessage(I)Lcom/gun0912/tedpermission/TedPermission;

    move-result-object p1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "android.permission.WRITE_EXTERNAL_STORAGE"

    aput-object v2, v0, v1

    invoke-virtual {p1, v0}, Lcom/gun0912/tedpermission/TedPermission;->setPermissions([Ljava/lang/String;)Lcom/gun0912/tedpermission/TedPermission;

    move-result-object p1

    invoke-virtual {p1}, Lcom/gun0912/tedpermission/TedPermission;->check()V

    return-void
.end method

.method public cleanMemory()V
    .registers 3

    const/4 v1, 0x3

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0}, Ljava/lang/Runtime;->gc()V

    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method public clickedQuickEditLayers(Landroid/view/View;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V
    .registers 10

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_19

    const/4 v5, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_19

    const/4 v5, 0x3

    invoke-virtual {p0, v0, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I

    move-result-object v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    aget v4, v0, v2

    aget v0, v0, v1

    invoke-virtual {v3, p1, v2, v4, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    :cond_19
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v5, 0x3

    if-ne p2, v0, :cond_31

    const/4 v5, 0x5

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    if-eqz p2, :cond_31

    invoke-virtual {p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I

    move-result-object p2

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    const/4 v5, 0x2

    aget v0, p2, v2

    aget p2, p2, v1

    invoke-virtual {p3, p1, v2, v0, p2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    :cond_31
    return-void
.end method

.method public copyDirectory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const-string v1, "Cannot create dir "

    const/4 v2, 0x0

    if-eqz v0, :cond_55

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v5, 0x5

    if-nez v0, :cond_35

    const/4 v5, 0x2

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_35

    :cond_18
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x7

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x4

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v5, 0x3

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v5, 0x4

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_35
    :goto_35
    const/4 v5, 0x3

    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    :goto_3a
    array-length v1, v0

    if-ge v2, v1, :cond_a6

    new-instance v1, Ljava/io/File;

    aget-object v3, v0, v2

    const/4 v5, 0x0

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    aget-object v4, v0, v2

    invoke-direct {v3, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v5, 0x1

    invoke-virtual {p0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->copyDirectory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    const/4 v5, 0x3

    add-int/lit8 v2, v2, 0x1

    const/4 v5, 0x5

    goto :goto_3a

    :cond_55
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    const/4 v5, 0x3

    if-eqz v0, :cond_86

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_86

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    const/4 v5, 0x1

    if-eqz v3, :cond_6a

    goto :goto_86

    :cond_6a
    new-instance p1, Ljava/io/IOException;

    const/4 v5, 0x7

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x4

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v5, 0x2

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_86
    :goto_86
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x400

    new-array v1, v1, [B

    :goto_94
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v5, 0x1

    if-lez v3, :cond_a0

    invoke-virtual {p1, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    const/4 v5, 0x0

    goto :goto_94

    :cond_a0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    :cond_a6
    const/4 v5, 0x6

    return-object p2
.end method

.method public countChange(I)V
    .registers 3

    if-lez p1, :cond_5

    const/4 p1, 0x1

    const/4 p1, 0x1

    goto :goto_7

    :cond_5
    const/4 p1, 0x4

    const/4 p1, 0x0

    :goto_7
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateUndoButtonEnabled(Ljava/lang/Boolean;)V

    return-void
.end method

.method createAddNewMenu()V
    .registers 5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v3, 0x3

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;

    const/4 v3, 0x5

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c002e

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v3, 0x4

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c002f

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v3, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$62;

    const/4 v3, 0x7

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$62;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v3, 0x0

    const v2, 0x7f0c002d

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$63;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$63;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v3, 0x0

    const v2, 0x7f0c019f

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$64;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$64;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v3, 0x5

    const v2, 0x7f0c002c

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c002b

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->done()V

    return-void
.end method

.method createMainMenu()V
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v4, 0x3

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$66;

    const/4 v4, 0x2

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$66;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0043

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v4, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$67;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$67;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c00f4

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$68;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$68;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v4, 0x6

    const v2, 0x7f0c0042

    const/4 v4, 0x3

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$69;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$69;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0038

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v4, 0x7

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$70;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$70;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0102

    const/4 v4, 0x7

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0048

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    sget-boolean v2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    const v3, 0x7f0c003b

    invoke-virtual {v0, v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$73;

    const/4 v4, 0x1

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$73;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0121

    const/4 v4, 0x4

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v4, 0x5

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;

    const/4 v4, 0x7

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v4, 0x5

    const v2, 0x7f0c0124

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v4, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$75;

    const/4 v4, 0x4

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$75;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0029

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0037

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->done()V

    return-void
.end method

.method createSaveMenu()V
    .registers 5

    const/4 v3, 0x7

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v3, 0x2

    const v2, 0x7f0c0178

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v3, 0x6

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;

    const/4 v3, 0x4

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v3, 0x1

    const v2, 0x7f0c0040

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v3, 0x6

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f0c0179

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->done()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v1, 0x5

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->hideFirstItem(Z)V

    return-void
.end method

.method public deleteAppFiles()V
    .registers 6

    const-string v0, "PixelLabState"

    const/4 v4, 0x4

    const-string v1, "dssFtApeeeilpl"

    const-string v1, "deleteAppFiles"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fileList()[Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x3

    array-length v1, v0

    const/4 v4, 0x1

    const/4 v2, 0x0

    :goto_12
    if-ge v2, v1, :cond_1e

    aget-object v3, v0, v2

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteFile(Ljava/lang/String;)Z

    const/4 v4, 0x1

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x4

    goto :goto_12

    :cond_1e
    const/4 v4, 0x7

    return-void
.end method

.method public doActionFor(I)V
    .registers 4

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    const/4 v1, 0x3

    return-void
.end method

.method public doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 5

    const/4 v0, 0x5

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    return-void
.end method

.method public doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
    .registers 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v10, p0

    move/from16 v11, p1

    move/from16 v11, p1

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    iput v11, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentAction:I

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v12, v0, :cond_13

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrBgState()V

    :cond_13
    const/16 v0, 0x4d

    const/4 v14, 0x0

    const/4 v14, 0x0

    if-ne v11, v0, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openAutoSaveDialog()V

    goto :goto_31

    :cond_1d
    const/16 v0, 0x4b

    if-ne v11, v0, :cond_25

    invoke-virtual {v10, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showProjectBrowser(Z)V

    goto :goto_31

    :cond_25
    const/16 v0, 0x4c

    if-ne v11, v0, :cond_31

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$20;

    invoke-direct {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$20;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v10, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    :cond_31
    :goto_31
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v15, 0x0

    const/4 v15, 0x1

    if-ne v12, v0, :cond_58

    const/16 v0, 0x47

    if-ne v11, v0, :cond_41

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, v13, v14}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideLockObjects(Ljava/util/ArrayList;Z)V

    goto :goto_4e

    :cond_41
    const/16 v0, 0x48

    if-ne v11, v0, :cond_4b

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, v13, v15}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideLockObjects(Ljava/util/ArrayList;Z)V

    goto :goto_4e

    :cond_4b
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    :goto_4e
    const v0, 0x7f080128

    invoke-virtual {v10, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_58
    const/16 v9, -0x3c

    const/16 v8, -0x54

    const/16 v7, -0x52

    const/16 v6, 0x14

    const/16 v5, 0xc

    const/16 v4, 0x15

    const/16 v3, 0xd

    if-ne v11, v15, :cond_83

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v1, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContrastColor()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewText(I)Ljava/lang/String;

    :goto_73
    const/16 v0, 0x15

    const/16 v1, 0xc

    const/16 v2, 0x14

    const/16 v3, -0x52

    const/16 v4, -0x54

    const/16 v5, -0x3c

    const/16 v6, 0xd

    goto/16 :goto_248

    :cond_83
    const/16 v0, 0x28

    if-eq v11, v0, :cond_237

    const/16 v0, 0x29

    if-eq v11, v0, :cond_237

    const/16 v0, 0x2a

    if-eq v11, v0, :cond_237

    const/16 v0, 0x35

    if-eq v11, v0, :cond_237

    const/16 v0, 0x36

    if-eq v11, v0, :cond_237

    const/16 v0, 0x37

    if-eq v11, v0, :cond_237

    const/16 v0, 0x38

    if-ne v11, v0, :cond_a1

    goto/16 :goto_237

    :cond_a1
    const/16 v0, 0x27

    if-ne v11, v0, :cond_ae

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotate90()V

    invoke-virtual {v10, v15}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    goto :goto_73

    :cond_ae
    const/16 v0, 0x42

    if-ne v11, v0, :cond_110

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v16

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0, v15}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion(Z)Landroid/graphics/RectF;

    move-result-object v17

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v18

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v19

    const/16 v20, 0x1

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v21

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v22

    const/16 v23, 0x0

    move-object v0, v2

    move-object v0, v2

    move-object/from16 v1, p0

    move-object/from16 v1, p0

    move-object v14, v2

    move-object/from16 v2, v16

    move-object/from16 v3, v17

    move/from16 v4, v18

    move/from16 v5, v19

    move/from16 v5, v19

    move/from16 v6, v20

    move/from16 v6, v20

    move/from16 v7, v21

    move/from16 v8, v22

    move/from16 v9, v23

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz v0, :cond_103

    invoke-virtual {v14, v15}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockAspect(Z)V

    :cond_103
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;

    invoke-direct {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v14, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    invoke-virtual {v14}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    goto/16 :goto_73

    :cond_110
    const/16 v0, 0x21

    if-eq v11, v0, :cond_225

    const/16 v0, 0x2b

    if-ne v11, v0, :cond_11a

    goto/16 :goto_225

    :cond_11a
    const/16 v0, 0x3a

    if-ne v11, v0, :cond_12a

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x4

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAsColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    goto/16 :goto_73

    :cond_12a
    const/16 v0, 0x1f

    if-ne v11, v0, :cond_141

    const/16 v6, 0xd

    invoke-virtual {v10, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    :goto_133
    const/16 v0, 0x15

    const/16 v1, 0xc

    :goto_137
    const/16 v2, 0x14

    :goto_139
    const/16 v3, -0x52

    const/16 v4, -0x54

    const/16 v5, -0x3c

    goto/16 :goto_248

    :cond_141
    const/16 v6, 0xd

    const/16 v0, 0x41

    if-ne v11, v0, :cond_1a1

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualWidth()I

    move-result v0

    iget-object v1, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualHeight()I

    move-result v1

    iget-object v2, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v2, v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-nez v2, :cond_180

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v0

    iget-object v1, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    mul-int v2, v2, v0

    int-to-float v2, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    float-to-int v2, v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    mul-int v3, v3, v1

    int-to-float v3, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v3, v0

    float-to-int v0, v3

    move v4, v0

    move v3, v2

    goto :goto_183

    :cond_180
    move v3, v0

    move v3, v0

    move v4, v1

    :goto_183
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getUsedBitmapBg()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_190

    const/4 v2, 0x3

    const/4 v2, 0x1

    goto :goto_192

    :cond_190
    const/4 v2, 0x4

    const/4 v2, 0x0

    :goto_192
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;

    invoke-direct {v5, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    move-object v0, v7

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;)V

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->show()V

    goto :goto_133

    :cond_1a1
    const/16 v0, 0x20

    if-ne v11, v0, :cond_1ae

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$23;

    invoke-direct {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$23;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v10, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    goto :goto_133

    :cond_1ae
    const/4 v0, 0x1

    const/4 v0, 0x2

    if-ne v11, v0, :cond_1c5

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {v0, v10, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0xc

    invoke-virtual {v10, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteOpened()V

    const/16 v0, 0x15

    goto/16 :goto_137

    :cond_1c5
    const/16 v0, 0x15

    const/16 v1, 0xc

    if-ne v11, v0, :cond_1fd

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    const-string v3, "misc/empty"

    invoke-virtual {v2, v3, v15}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setAssetsPath(Ljava/lang/String;Z)V

    iget-object v3, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    sget v17, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    const/16 v19, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v4, 0x3c

    invoke-virtual {v10, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v10, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v4

    int-to-float v4, v4

    move-object/from16 v16, v3

    move-object/from16 v18, v2

    move-object/from16 v18, v2

    move/from16 v22, v5

    move/from16 v23, v4

    invoke-virtual/range {v16 .. v23}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;

    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto/16 :goto_137

    :cond_1fd
    const/16 v2, 0x1d

    if-ne v11, v2, :cond_208

    const/16 v2, 0x14

    invoke-virtual {v10, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    goto/16 :goto_139

    :cond_208
    const/16 v2, 0x14

    const/16 v3, -0x1e

    if-eq v11, v3, :cond_21b

    const/16 v3, -0x52

    if-eq v11, v3, :cond_21d

    const/16 v4, -0x54

    if-eq v11, v4, :cond_21f

    const/16 v5, -0x3c

    if-ne v11, v5, :cond_248

    goto :goto_221

    :cond_21b
    const/16 v3, -0x52

    :cond_21d
    const/16 v4, -0x54

    :cond_21f
    const/16 v5, -0x3c

    :goto_221
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto :goto_248

    :cond_225
    :goto_225
    const/16 v0, 0x15

    const/16 v1, 0xc

    const/16 v2, 0x14

    const/16 v3, -0x52

    const/16 v4, -0x54

    const/16 v5, -0x3c

    const/16 v6, 0xd

    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto :goto_248

    :cond_237
    :goto_237
    const/16 v0, 0x15

    const/16 v1, 0xc

    const/16 v2, 0x14

    const/16 v3, -0x52

    const/16 v4, -0x54

    const/16 v5, -0x3c

    const/16 v6, 0xd

    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    :cond_248
    :goto_248
    iget-object v7, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v7, v7, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/16 v8, 0x25

    const/16 v9, 0x24

    const/4 v14, -0x7

    const/4 v14, -0x1

    if-eq v7, v14, :cond_3a2

    const/16 v7, 0x26

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x19

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x2e

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x3f

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x3d

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x1b

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x3e

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x23

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x34

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x55

    if-eq v11, v7, :cond_39f

    if-eq v11, v9, :cond_39f

    const/16 v7, 0x39

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x5b

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x3b

    if-eq v11, v7, :cond_39f

    if-eq v11, v8, :cond_39f

    const/16 v7, -0x53

    if-eq v11, v7, :cond_39f

    const/16 v7, 0x16

    if-ne v11, v7, :cond_2b0

    iget-object v15, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v15, v15, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget-object v8, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v8, v8, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v15, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v8

    sget v15, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    if-ne v8, v15, :cond_2b0

    goto/16 :goto_39f

    :cond_2b0
    const/16 v8, 0x33

    if-ne v11, v8, :cond_2b9

    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto/16 :goto_3a2

    :cond_2b9
    if-ne v11, v7, :cond_2da

    iget-object v7, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v7, v7, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget-object v8, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v8, v8, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v7

    sget v8, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    if-ne v7, v8, :cond_2da

    invoke-virtual {v10, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    goto/16 :goto_3a2

    :cond_2da
    const/16 v0, -0x58

    if-ne v11, v0, :cond_308

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget-object v7, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v7, v7, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    sget v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_BEZIER:I

    if-ne v0, v7, :cond_308

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iget-object v4, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    invoke-direct {v10, v3, v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto/16 :goto_3a2

    :cond_308
    const/16 v0, -0x5a

    if-ne v11, v0, :cond_32a

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_ARROW:I

    if-ne v0, v3, :cond_32a

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v3, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    invoke-direct {v10, v4, v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto/16 :goto_3a2

    :cond_32a
    const/16 v0, -0x59

    if-ne v11, v0, :cond_34b

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_SHAPE:I

    if-ne v0, v3, :cond_34b

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    iget-object v3, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    invoke-direct {v10, v5, v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto :goto_3a2

    :cond_34b
    const/16 v0, 0x43

    if-ne v11, v0, :cond_353

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showCropForCurrentShape()V

    goto :goto_3a2

    :cond_353
    const/16 v0, 0x17

    if-ne v11, v0, :cond_35b

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removeObject()V

    goto :goto_3a2

    :cond_35b
    const/16 v0, 0x18

    if-ne v11, v0, :cond_365

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->copyCurrentShape()V

    goto :goto_3a2

    :cond_365
    const/16 v0, 0x1c

    if-ne v11, v0, :cond_36f

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrShapeToFront()V

    goto :goto_3a2

    :cond_36f
    const/16 v0, 0x2d

    if-ne v11, v0, :cond_379

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrShapeToBack()V

    goto :goto_3a2

    :cond_379
    const/16 v0, 0x51

    if-ne v11, v0, :cond_3a2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog;

    iget-object v3, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBmpPathMasks()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    move-result-object v3

    iget-object v4, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;

    invoke-direct {v5, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct {v0, v10, v3, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;Landroid/graphics/Bitmap;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog$EraseBitmapInterface;)V

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog;->show()V

    goto :goto_3a2

    :cond_39f
    :goto_39f
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    :cond_3a2
    :goto_3a2
    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-eq v0, v14, :cond_4e0

    const/4 v0, 0x7

    const/4 v0, 0x3

    if-ne v11, v0, :cond_3d1

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v1, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;

    invoke-direct {v2, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct {v1, v10, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->show()V

    goto/16 :goto_4e0

    :cond_3d1
    if-nez v11, :cond_3d8

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removeObject()V

    goto/16 :goto_4e0

    :cond_3d8
    const/16 v0, 0x8

    if-ne v11, v0, :cond_427

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;-><init>()V

    iget-object v1, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v2, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v1

    iget-object v2, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v3, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->setInitParams(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;

    invoke-direct {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->setInterface(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    const-string v2, "item_font_dialog"

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->show(Landroid/support/v4/app/FragmentManager;Ljava/lang/String;)V

    goto/16 :goto_4e0

    :cond_427
    const/16 v0, 0xe

    if-ne v11, v0, :cond_432

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->copyCurrentText()V

    goto/16 :goto_4e0

    :cond_432
    const/16 v0, 0x1a

    if-ne v11, v0, :cond_43d

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrTextToFront()V

    goto/16 :goto_4e0

    :cond_43d
    const/16 v0, 0x2c

    if-ne v11, v0, :cond_448

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrTextToBack()V

    goto/16 :goto_4e0

    :cond_448
    const/4 v0, 0x7

    const/4 v0, 0x5

    if-eq v11, v0, :cond_4dd

    const/4 v0, 0x4

    const/4 v0, 0x6

    if-eq v11, v0, :cond_4dd

    const/4 v0, 0x0

    const/4 v0, 0x4

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x31

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x32

    if-eq v11, v0, :cond_4dd

    const/4 v0, 0x6

    const/4 v0, 0x7

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x9

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0xa

    if-eq v11, v0, :cond_4dd

    if-eq v11, v2, :cond_4dd

    const/16 v0, 0xb

    if-eq v11, v0, :cond_4dd

    if-eq v11, v1, :cond_4dd

    if-eq v11, v6, :cond_4dd

    const/16 v0, 0x2f

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x5c

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x30

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x40

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0xf

    if-eq v11, v0, :cond_4dd

    const/16 v0, -0x10

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x11

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x12

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x13

    if-eq v11, v0, :cond_4dd

    const/16 v0, 0x56

    if-eq v11, v0, :cond_4dd

    if-eq v11, v9, :cond_4dd

    const/16 v0, 0x25

    if-ne v11, v0, :cond_4a1

    goto :goto_4dd

    :cond_4a1
    const/16 v0, 0x4e

    if-ne v11, v0, :cond_4c3

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_4e0

    iget-object v0, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getTextStylesButtonRegion()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v10, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I

    move-result-object v0

    iget-object v1, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    iget-object v2, v10, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v3, 0x1

    const/4 v3, 0x0

    aget v4, v0, v3

    const/4 v5, 0x5

    const/4 v5, 0x1

    aget v0, v0, v5

    invoke-virtual {v1, v2, v3, v4, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    goto :goto_4e0

    :cond_4c3
    const/16 v0, 0x50

    if-ne v11, v0, :cond_4cb

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentTextAsStyle()V

    goto :goto_4e0

    :cond_4cb
    const/16 v0, 0x4f

    if-ne v11, v0, :cond_4e0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;

    invoke-direct {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct {v0, v10, v1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;)V

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->show()V

    goto :goto_4e0

    :cond_4dd
    :goto_4dd
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    :cond_4e0
    :goto_4e0
    if-gez v11, :cond_4e7

    const/4 v0, 0x1

    const/4 v0, 0x0

    invoke-virtual {v10, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls(Z)V

    :cond_4e7
    return-void
.end method

.method doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;
    .registers 12

    if-nez p1, :cond_5

    const/4 v7, 0x3

    const/4 p1, 0x0

    return-object p1

    :cond_5
    const-string v0, "/autosave/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    return-object p1

    :cond_e
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_107

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Landroid/os/Bundle;

    if-eqz v2, :cond_33

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    const/4 v7, 0x6

    goto :goto_16

    :cond_33
    const-string v2, "imgSrcPath"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "textsIntervalsFont"

    if-nez v3, :cond_44

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v7, 0x5

    if-eqz v3, :cond_16

    :cond_44
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    if-eqz v3, :cond_16

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v7, 0x1

    if-nez v5, :cond_16

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "res"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    const/4 v7, 0x5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v7, 0x7

    if-eqz v2, :cond_96

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v2, :cond_8b

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->name()Ljava/lang/String;

    move-result-object v2

    const-string v6, "imgSrcSourceType"

    const/4 v7, 0x5

    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v7, 0x0

    if-nez v2, :cond_b3

    :cond_8b
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v7, 0x0

    if-ne p3, v2, :cond_96

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b3

    :cond_96
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v2, :cond_a6

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_b3

    :cond_a6
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v2, :cond_16

    const-string v2, "fonts"

    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v7, 0x4

    if-nez v2, :cond_16

    :cond_b3
    const/4 v7, 0x4

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_b9
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v7, 0x6

    if-ne p3, v3, :cond_e4

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v7, 0x2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->generateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x0

    invoke-virtual {p0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->copyDirectory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const/4 v7, 0x1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    goto :goto_fb

    :cond_e4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v7, 0x0

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_fb
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_fe
    .catch Ljava/lang/Exception; {:try_start_b9 .. :try_end_fe} :catch_101

    const/4 v7, 0x1

    goto/16 :goto_16

    :catch_101
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_16

    :cond_107
    return-object p1
.end method

.method doPickGalleryImage(I)V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const/4 v2, 0x3

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "image/*"

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x2

    const-string v1, "TCOm_cdniENriGaotniNtteEdTnTan.o."

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "eSP ortcuteicl"

    const-string v1, "Select Picture"

    const/4 v2, 0x2

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public doneEditing()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v3, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getSelectedComponent()Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    move-result-object v0

    const/4 v3, 0x3

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v3, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getSelectedComponent()Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->clearListeners()V

    :cond_15
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->clearMe()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->clearMe()V

    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->clearMe()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->clearMe()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->disable()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    const/4 v3, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->disable()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v3, 0x4

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v1

    :try_start_54
    const/4 v3, 0x1

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->popBackStackImmediate()Z
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_58} :catch_5a

    const/4 v3, 0x6

    goto :goto_5e

    :catch_5a
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    :goto_5e
    const-string v2, "rfontbagemo_st"

    const-string v2, "fragment_tools"

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v2, :cond_6d

    invoke-virtual {v1, v2}, Landroid/support/v4/app/FragmentTransaction;->show(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_6d
    const-string v2, "ixptaetopo_nn"

    const-string v2, "option_expand"

    invoke-virtual {v0, v2}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    const/4 v3, 0x2

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v0, :cond_7d

    invoke-virtual {v1, v0}, Landroid/support/v4/app/FragmentTransaction;->remove(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_7d
    :try_start_7d
    invoke-virtual {v1}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_7d .. :try_end_80} :catch_81

    goto :goto_86

    :catch_81
    move-exception v0

    const/4 v3, 0x5

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_86
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->recycleFragments()V

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    if-eqz v0, :cond_91

    const/4 v3, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->maximizeLayers()V

    :cond_91
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    if-eqz v0, :cond_99

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls(Z)V

    :cond_99
    return-void
.end method

.method donePressed()V
    .registers 2

    const/4 v0, 0x6

    return-void
.end method

.method dpToPixels(I)I
    .registers 5

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    const/4 v2, 0x6

    float-to-int p1, p1

    return p1
.end method

.method enableLayers(Z)V
    .registers 5

    const v0, 0x7f08001f

    const/4 v2, 0x4

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    const/4 v2, 0x6

    const v0, 0x7f080124

    const/4 v2, 0x5

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x6

    const/16 v1, 0x8

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080125

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x0

    const v0, 0x7f080127

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f080128

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x2

    check-cast v0, Landroid/widget/ImageButton;

    const/4 v2, 0x2

    const v1, 0x7f070153

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    const/4 v2, 0x0

    if-eqz p1, :cond_6b

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x7

    const/high16 v0, -0x40800000    # -1.0f

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    mul-float v1, v1, v0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setX(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v2, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    const/4 v2, 0x4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->enable()V

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->maximizeLayers()V

    const/4 v2, 0x4

    goto :goto_6e

    :cond_6b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hideLayers()V

    :goto_6e
    const/4 v2, 0x6

    return-void
.end method

.method public exportImage(IILandroid/graphics/Bitmap$CompressFormat;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;ZLjava/lang/String;)V
    .registers 20

    move-object v11, p0

    move-object v11, p0

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move v9, p1

    int-to-float v3, v9

    int-to-float v0, v0

    div-float/2addr v3, v0

    move v10, p2

    int-to-float v4, v10

    int-to-float v1, v1

    div-float/2addr v4, v1

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v5, v11, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v6, 0x7

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v5, 0x2

    const/4 v5, 0x1

    invoke-virtual {p0, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setRenderMode(ZF)V

    mul-float v0, v0, v3

    float-to-int v0, v0

    mul-float v1, v1, v3

    float-to-int v1, v1

    const/4 v5, 0x2

    const/4 v5, 0x0

    :try_start_36
    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_3a
    .catch Ljava/lang/Throwable; {:try_start_36 .. :try_end_3a} :catch_3c

    move-object v6, v0

    goto :goto_3e

    :catch_3c
    move-object v6, v5

    move-object v6, v5

    :goto_3e
    const/4 v0, 0x2

    const/4 v0, 0x0

    if-nez v6, :cond_6d

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0c00da

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x104000a

    invoke-virtual {v1, v2, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    invoke-virtual {p0, v0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setRenderMode(ZF)V

    iget-object v1, v11, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    iget-object v0, v11, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->redrawAll()V

    return-void

    :cond_6d
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v3, v3}, Landroid/graphics/Canvas;->scale(FF)V

    new-instance v3, Landroid/app/ProgressDialog;

    invoke-direct {v3, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0c00ff

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v3, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    invoke-virtual {v3}, Landroid/app/ProgressDialog;->show()V

    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    move-object v0, v12

    move-object v0, v12

    move-object v1, p0

    move-object v4, v6

    move-object/from16 v5, p4

    move-object/from16 v6, p3

    move-object/from16 v6, p3

    move/from16 v7, p5

    move-object/from16 v8, p6

    move v9, p1

    move v10, p2

    invoke-direct/range {v0 .. v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/graphics/Canvas;Landroid/app/ProgressDialog;Landroid/graphics/Bitmap;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;Landroid/graphics/Bitmap$CompressFormat;ZLjava/lang/String;II)V

    invoke-static {v12}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method

.method fileJsonToBundle(Ljava/io/FileInputStream;)Landroid/os/Bundle;
    .registers 8

    const/4 v0, 0x3

    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/4 v5, 0x7

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v2, 0x400

    new-array v2, v2, [C

    :goto_16
    invoke-virtual {v1, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    if-lez v3, :cond_23

    const/4 v5, 0x6

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-virtual {p1, v2, v4, v3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_22} :catch_33

    goto :goto_16

    :cond_23
    :try_start_23
    new-instance v1, Lorg/json/JSONObject;

    const/4 v5, 0x2

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2d
    .catch Lorg/json/JSONException; {:try_start_23 .. :try_end_2d} :catch_2e
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_2d} :catch_33

    goto :goto_39

    :catch_2e
    move-exception p1

    :try_start_2f
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_32} :catch_33

    goto :goto_37

    :catch_33
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_37
    move-object v1, v0

    move-object v1, v0

    :goto_39
    :try_start_39
    const/4 v5, 0x5

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_3e} :catch_3e

    :catch_3e
    const/4 v5, 0x3

    return-object v0
.end method

.method fileJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 4

    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x6

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fileJsonToBundle(Ljava/io/FileInputStream;)Landroid/os/Bundle;

    move-result-object p1
    :try_end_a
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_a} :catch_c

    const/4 v1, 0x4

    return-object p1

    :catch_c
    const/4 v1, 0x2

    const/4 p1, 0x0

    return-object p1
.end method

.method fontApplied()V
    .registers 2

    return-void
.end method

.method getAvailableAutosaves()[Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x7

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "tlL/pebpixuosaa/ae"

    const-string v1, "/pixelLab/autosave"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_1d
    new-instance v1, Ljava/io/File;

    const/4 v3, 0x6

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    const/4 v3, 0x4

    invoke-virtual {v1, v2}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_2d} :catch_2f

    const/4 v3, 0x5

    goto :goto_31

    :catch_2f
    const/4 v3, 0x4

    const/4 v0, 0x0

    :goto_31
    if-eqz v0, :cond_3e

    array-length v1, v0

    if-lez v1, :cond_3e

    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v1

    const/4 v3, 0x5

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    :cond_3e
    return-object v0
.end method

.method public getDeviceName()Ljava/lang/String;
    .registers 5

    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const/4 v3, 0x2

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v3, 0x3

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " | "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " |  , Android "

    const/4 v3, 0x4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x6

    const-string v0, ", Screen : "

    const/4 v3, 0x6

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    const/4 v3, 0x2

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v3, 0x4

    const-string v0, "x"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v3, 0x0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x2

    return-object v0
.end method

.method getHeightFromMenu(Landroid/widget/PopupWindow;)I
    .registers 6

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x6

    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    const/4 v3, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/view/View;->measure(II)V

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    const/4 v3, 0x7

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    return p1
.end method

.method getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I
    .registers 8

    if-nez p2, :cond_8

    const/4 v4, 0x1

    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    :cond_8
    const/4 v4, 0x1

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget v1, p2, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v4, 0x3

    const/4 v1, 0x1

    aput v2, v0, v1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getHeightFromMenu(Landroid/widget/PopupWindow;)I

    move-result p1

    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    const/4 v4, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, p1

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-gt v3, v2, :cond_36

    iget p1, p2, Landroid/graphics/Rect;->bottom:I

    aput p1, v0, v1

    goto :goto_3c

    :cond_36
    iget p2, p2, Landroid/graphics/Rect;->top:I

    const/4 v4, 0x3

    sub-int/2addr p2, p1

    aput p2, v0, v1

    :goto_3c
    const/4 v4, 0x4

    return-object v0
.end method

.method getTextStylesButtonRegion()Landroid/graphics/Rect;
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v2, 0x0

    const-string v1, "fragment_tools"

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextStylesButtonRegion()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0

    :cond_15
    const/4 v2, 0x7

    const/4 v0, 0x0

    return-object v0
.end method

.method public gridOptionsClick(Landroid/view/View;)V
    .registers 4

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_3e

    :pswitch_7
    const/4 v1, 0x1

    goto :goto_3b

    :pswitch_9
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v1, 0x3

    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    const/4 v1, 0x6

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setSnap(Z)V

    goto :goto_3b

    :pswitch_15
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->toggleSelection(Z)V

    const/4 v1, 0x3

    goto :goto_3b

    :pswitch_20
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->askResetGrid()V

    goto :goto_3b

    :pswitch_24
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remMarker()V

    const/4 v1, 0x2

    goto :goto_3b

    :pswitch_2b
    const/4 v1, 0x7

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->askPositionGrid()V

    goto :goto_3b

    :pswitch_30
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->addVertical()V

    goto :goto_3b

    :pswitch_36
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->addHorizontal()V

    :goto_3b
    const/4 v1, 0x2

    return-void

    nop

    :pswitch_data_3e
    .packed-switch 0x7f0800f0
        :pswitch_36
        :pswitch_30
        :pswitch_7
        :pswitch_2b
        :pswitch_24
        :pswitch_20
        :pswitch_7
        :pswitch_15
        :pswitch_9
    .end packed-switch
.end method

.method public gridSelectionToggled(Z)V
    .registers 5

    const/4 v2, 0x7

    const v0, 0x7f0800f6

    const/4 v2, 0x6

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_e

    const/4 v2, 0x4

    const/4 v1, 0x0

    goto :goto_11

    :cond_e
    const/4 v2, 0x4

    const/16 v1, 0x8

    :goto_11
    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0800f7

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method public gridSnapToggled(Z)V
    .registers 4

    const v0, 0x7f0800f8

    const/4 v1, 0x2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    const/4 v1, 0x4

    return-void
.end method

.method public gridToggled(Z)V
    .registers 4

    const v0, 0x7f08001d

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    const v0, 0x7f0800f2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_17

    const/4 v1, 0x2

    const/4 p1, 0x0

    goto :goto_19

    :cond_17
    const/16 p1, 0x8

    :goto_19
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    const/4 v1, 0x0

    return-void
.end method

.method handlePurchases(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    const/4 v3, 0x3

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v1, "Ax3Rf3"

    const/4 v3, 0x6

    if-eqz v0, :cond_32

    const/4 v3, 0x1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x5

    check-cast v0, Lcom/android/billingclient/api/Purchase;

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase;->getSku()Ljava/lang/String;

    move-result-object v0

    const v2, 0x7f0c015d

    const/4 v3, 0x6

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->makePremium(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    return-void

    :cond_32
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->makePremium(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    const/4 v3, 0x3

    return-void
.end method

.method public hasBitmapBg()Z
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x1

    const/4 v1, 0x4

    const/4 v2, 0x6

    if-ne v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_10

    :cond_e
    const/4 v2, 0x5

    const/4 v0, 0x0

    :goto_10
    return v0
.end method

.method hideLayers()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v3, 0x3

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    const/4 v3, 0x0

    const/high16 v2, -0x40800000    # -1.0f

    mul-float v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x2

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x6

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v3, 0x3

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v3, 0x6

    return-void
.end method

.method public isOptionExpandOpen()Z
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_18

    const-string v1, "inopnde_caotp"

    const-string v1, "option_expand"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method

.method public synthetic lambda$initBilling$1$MainActivity(ILjava/util/List;)V
    .registers 4

    if-nez p1, :cond_7

    if-eqz p2, :cond_7

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->handlePurchases(Ljava/util/List;)V

    :cond_7
    return-void
.end method

.method public synthetic lambda$new$0$MainActivity()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    const-string v1, "inapp"

    const/4 v2, 0x6

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->queryPurchases(Ljava/lang/String;)Lcom/android/billingclient/api/Purchase$PurchasesResult;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/android/billingclient/api/Purchase$PurchasesResult;->getPurchasesList()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->handlePurchases(Ljava/util/List;)V

    :cond_13
    const/4 v2, 0x0

    return-void
.end method

.method public synthetic lambda$unlockPremium$2$MainActivity(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 5

    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    const v1, 0x7f0c015d

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setSku(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    const/4 v2, 0x6

    const-string v1, "pnsap"

    const-string v1, "inapp"

    const/4 v2, 0x0

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setType(Ljava/lang/String;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v1, p1, v0}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)I

    const/4 v2, 0x2

    return-void
.end method

.method public layersSelectClick(Landroid/view/View;)V
    .registers 8

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v5, 0x1

    const v1, 0x7f080128

    const/4 v2, 0x0

    const/4 v5, 0x0

    if-ne v0, v1, :cond_73

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->toggleSelectionMode()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->isSelectionMode()Z

    move-result p1

    const v0, 0x7f080127

    const v3, 0x7f080125

    const v4, 0x7f080124

    if-eqz p1, :cond_4b

    const/4 v5, 0x3

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v5, 0x7

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v5, 0x2

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v5, 0x4

    check-cast p1, Landroid/widget/ImageButton;

    const/4 v5, 0x1

    const v0, 0x7f070150

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    const/4 v5, 0x7

    goto/16 :goto_110

    :cond_4b
    const/4 v5, 0x1

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v5, 0x6

    const/16 v2, 0x8

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v5, 0x3

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    const v0, 0x7f070153

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    goto/16 :goto_110

    :cond_73
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    const/4 v5, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getSelectedReferences()Ljava/util/ArrayList;

    move-result-object v0

    const/4 v5, 0x2

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_100

    const/4 v5, 0x1

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v1

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_112

    :pswitch_8a
    goto/16 :goto_110

    :pswitch_8c
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v5, 0x1

    if-le p1, v3, :cond_c4

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f0c007c

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0c0111

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x1040013

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;

    const/4 v5, 0x0

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/util/ArrayList;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v5, 0x6

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 v5, 0x2

    goto :goto_110

    :cond_c4
    const/4 v5, 0x2

    const p1, 0x7f0c0112

    const/4 v5, 0x5

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    const/4 v5, 0x0

    goto :goto_110

    :pswitch_d2
    const/4 v0, 0x2

    const/4 v5, 0x4

    new-array v0, v0, [I

    const/4 v5, 0x7

    fill-array-data v0, :array_11e

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    const/4 v5, 0x6

    aget v4, v0, v2

    aget v0, v0, v3

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getHeightFromMenu(Landroid/widget/PopupWindow;)I

    move-result v3

    sub-int/2addr v0, v3

    const/4 v5, 0x6

    invoke-virtual {v1, p1, v2, v4, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    const/4 v5, 0x0

    goto :goto_110

    :pswitch_ef
    const/4 v5, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->startGrouping()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectsByReferences(Ljava/util/ArrayList;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->endGrouping()V

    goto :goto_110

    :cond_100
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0c011d

    const/4 v5, 0x1

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    const/4 v5, 0x4

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_110
    return-void

    nop

    :pswitch_data_112
    .packed-switch 0x7f080124
        :pswitch_ef
        :pswitch_d2
        :pswitch_8a
        :pswitch_8c
    .end packed-switch

    :array_11e
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public loadPresetFromAsset(Ljava/lang/String;)V
    .registers 6

    const/4 v3, 0x6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneSomething()Z

    move-result p1

    const/4 v3, 0x7

    if-eqz p1, :cond_55

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x5

    const v1, 0x7f0c0126

    const/4 v3, 0x1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x4

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x0

    const v1, 0x7f0c0080

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v3, 0x6

    const v2, 0x1040013

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;

    const/4 v3, 0x3

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x1040009

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x5

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x7

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_59

    :cond_55
    const/4 v3, 0x2

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_59
    return-void
.end method

.method public loadPresetFromFile(Ljava/lang/String;Z)V
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    const/4 v2, 0x4

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    const/4 v2, 0x3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneSomething()Z

    move-result p1

    if-eqz p1, :cond_56

    if-eqz p2, :cond_56

    const/4 v2, 0x6

    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p2, 0x7f0c0126

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x0

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p2, 0x7f0c0080

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const v1, 0x1040013

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x2

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const/4 v2, 0x4

    const v0, 0x1040009

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v2, 0x5

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_59

    :cond_56
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :goto_59
    return-void
.end method

.method loadQuickMenus()V
    .registers 8

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V

    const/4 v6, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createSaveMenu()V

    const/4 v6, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v6, 0x7

    const/4 v1, 0x0

    const v2, 0x7f0a005c

    const/4 v6, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    new-instance v2, Landroid/widget/PopupWindow;

    invoke-direct {v2, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v2, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x3

    const/4 v2, -0x2

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setWidth(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x5

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setHeight(I)V

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const/4 v6, 0x5

    const v4, 0x7f070184

    const/4 v6, 0x7

    invoke-static {v3, v4}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x1

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0a005b

    const/4 v6, 0x6

    invoke-virtual {v0, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v6, 0x4

    invoke-virtual {p0, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    new-instance v5, Landroid/widget/PopupWindow;

    invoke-direct {v5, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x4

    invoke-virtual {v5, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x6

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setWidth(I)V

    const/4 v6, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setHeight(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const/4 v6, 0x0

    invoke-static {v5, v4}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    const/4 v6, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0a005a

    invoke-virtual {v0, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v6, 0x5

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v6, 0x4

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    new-instance v5, Landroid/widget/PopupWindow;

    invoke-direct {v5, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v5, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setWidth(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setHeight(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const/4 v6, 0x5

    invoke-static {v5, v4}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const/4 v6, 0x4

    const v5, 0x7f0a0072

    invoke-virtual {v0, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const/4 v6, 0x4

    check-cast v0, Landroid/view/ViewGroup;

    const/4 v6, 0x6

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v6, 0x5

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    new-instance v1, Landroid/widget/PopupWindow;

    invoke-direct {v1, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    const/4 v6, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setWidth(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v2}, Landroid/widget/PopupWindow;->setHeight(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4}, Landroid/support/v4/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    return-void
.end method

.method makePremium(Z)V
    .registers 4

    sput-boolean p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->toggleProItems(Z)V

    return-void
.end method

.method maximizeLayers()V
    .registers 5

    const/4 v0, 0x0

    const/4 v3, 0x5

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v3, 0x3

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    const/4 v3, 0x6

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v3, 0x1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_31
    return-void
.end method

.method minimizeLayers()V
    .registers 6

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v4, 0x2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_40

    const/4 v4, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v4, 0x7

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHandle:Landroid/widget/ImageButton;

    invoke-virtual {v3}, Landroid/widget/ImageButton;->getWidth()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    mul-float v2, v2, v1

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v4, 0x7

    const/4 v1, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v4, 0x4

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    :cond_40
    const/4 v4, 0x1

    return-void
.end method

.method public msg(I)V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    const/4 v2, 0x4

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public msg(Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 v2, 0x2

    return-void
.end method

.method public objectTouch()V
    .registers 2

    const/4 v0, 0x1

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    invoke-super {p0, p1, p2, p3}, Landroid/support/v7/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    if-eqz p2, :cond_1c

    const/4 v2, 0x0

    if-nez p3, :cond_12

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    if-eqz v0, :cond_1c

    const/4 v2, 0x1

    const/16 v0, 0x10

    const/4 v2, 0x5

    if-ne p1, v0, :cond_1c

    :cond_12
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;IILandroid/content/Intent;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->post(Ljava/lang/Runnable;)Z

    :cond_1c
    return-void
.end method

.method public onBackPressed()V
    .registers 7

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    const v1, 0x1040013

    const/4 v5, 0x4

    const/4 v2, 0x0

    const v3, 0x1040009

    const/4 v5, 0x5

    if-eqz v0, :cond_58

    const/4 v5, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentAction:I

    const/4 v5, 0x1

    if-gez v0, :cond_53

    const/4 v5, 0x5

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f0c0126

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v4, 0x7f0c007f

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;

    const/4 v5, 0x3

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const/4 v5, 0x3

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_7f

    :cond_53
    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onBackPressed()V

    const/4 v5, 0x0

    goto :goto_7f

    :cond_58
    const/4 v5, 0x6

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v5, 0x2

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f0c00df

    const/4 v5, 0x6

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v4, 0x7f0c007c

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v5, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :goto_7f
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 12

    const/4 v9, 0x6

    const/4 v0, 0x1

    :try_start_2
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->supportRequestWindowFeature(I)Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    const/4 v9, 0x4

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_f} :catch_f

    :catch_f
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getState(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    const/4 v9, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteAppFiles()V

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 v9, 0x7

    if-eqz p1, :cond_27

    const-string v1, "currPath"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    :cond_27
    const/4 v3, 0x0

    const/4 v9, 0x6

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v9, 0x6

    invoke-direct {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const-string v2, "etdmiyexUrsB"

    const-string v2, "exitedByUser"

    invoke-virtual {v1, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    const/4 v9, 0x4

    if-eqz p1, :cond_54

    const/4 v9, 0x3

    const-string v1, "invalidBundle"

    const/4 v9, 0x5

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const/4 v9, 0x2

    if-eqz v1, :cond_50

    goto :goto_54

    :cond_50
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    const/4 v9, 0x7

    goto :goto_62

    :cond_54
    :goto_54
    const/4 v9, 0x0

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    if-eqz v1, :cond_62

    const/4 v9, 0x3

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    :cond_62
    :goto_62
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const/4 v9, 0x5

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->rsc:Landroid/content/res/Resources;

    const v1, 0x7f0a001e

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setContentView(I)V

    const/4 v1, 0x3

    const v1, 0x7f080219

    const/4 v9, 0x0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x3

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    const/4 v9, 0x3

    const v2, 0x7f080134

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    const v2, 0x7f0800d9

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x6

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    const/4 v9, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    const/4 v9, 0x6

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$6;

    const/4 v9, 0x7

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v9, 0x5

    const v2, 0x7f080177

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x1

    check-cast v2, Landroid/widget/ImageButton;

    const v4, 0x7f080178

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const/4 v9, 0x2

    check-cast v4, Landroid/widget/ImageButton;

    const/4 v9, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const/4 v9, 0x1

    const v6, 0x7f05001a

    const/4 v9, 0x0

    invoke-static {v5, v6}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    const/4 v9, 0x4

    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setColorFilter(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const/4 v9, 0x1

    invoke-static {v5, v6}, Landroid/support/v4/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setColorFilter(I)V

    const/4 v9, 0x2

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$7;

    const/4 v9, 0x3

    invoke-direct {v5, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadQuickMenus()V

    const/4 v9, 0x7

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v4, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v2, 0x7f0800a0

    const/4 v9, 0x4

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x7

    check-cast v2, Landroid/widget/LinearLayout;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    const v2, 0x7f08027f

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x6

    check-cast v2, Landroid/widget/FrameLayout;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v9, 0x3

    const v2, 0x7f08016d

    const/4 v9, 0x0

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewPanel:Landroid/widget/RelativeLayout;

    const v2, 0x7f08016c

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewContainer:Landroid/view/View;

    const v2, 0x7f080076

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x5

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v4, -0x1

    invoke-direct {v2, v0, v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;-><init>(III)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    const/4 v9, 0x0

    invoke-direct {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/textContainer;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v9, 0x1

    const v2, 0x7f080282

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x7

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v2, :cond_153

    const/4 v9, 0x5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setChild(Landroid/view/View;)V

    :cond_153
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateUndoButtonEnabled(Ljava/lang/Boolean;)V

    const v2, 0x7f080281

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setNotifyOnChange(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;

    const/4 v9, 0x0

    invoke-direct {v5, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v9, 0x6

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->setZoomListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;)V

    const/4 v9, 0x3

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v9, 0x1

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/4 v9, 0x3

    invoke-direct {v2, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;-><init>(Landroid/widget/FrameLayout;Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    sput-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const v5, 0x7f080122

    const/4 v9, 0x6

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const/4 v9, 0x3

    check-cast v5, Landroid/widget/ScrollView;

    const/4 v9, 0x2

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setLayerHolderScroll(Landroid/widget/ScrollView;)V

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v9, 0x4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v9, 0x6

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setTextContain(Lcom/imaginstudio/imagetools/pixellab/textContainer;)V

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setBgLayout(Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;)V

    const v2, 0x7f080121

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x6

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setButtonsListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setLayersListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;)V

    const v2, 0x7f080123

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    const/4 v9, 0x3

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const v2, 0x7f080126

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageButton;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHandle:Landroid/widget/ImageButton;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHandle:Landroid/widget/ImageButton;

    if-eqz v2, :cond_1df

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layerHandleListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v2, v5}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_1df
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v9, 0x2

    const v5, 0x7f060071

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v2

    const/4 v9, 0x5

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    const/4 v9, 0x5

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v9, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x4

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v9, 0x6

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->addListener(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v9, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setControlsListener(Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;)V

    const/4 v9, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v9, 0x5

    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setVisibility(I)V

    const/4 v9, 0x7

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v9, 0x3

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v9, 0x4

    invoke-virtual {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setGridPanel(Lcom/imaginstudio/imagetools/pixellab/GridPanel;)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const/4 v9, 0x5

    const/high16 v7, -0x1000000

    const/4 v9, 0x5

    const/16 v8, 0xa

    invoke-direct {v2, v6, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;-><init>(Landroid/content/Context;II)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const/4 v9, 0x2

    invoke-direct {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const/4 v9, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const/4 v9, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    const/4 v9, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    const/4 v9, 0x2

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    const/4 v9, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setVisibility(I)V

    const/4 v9, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setVisibility(I)V

    const/4 v9, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->disable()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->disable()V

    const/4 v9, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v9, 0x3

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v9, 0x7

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    const/4 v9, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v9, 0x3

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    const/4 v9, 0x1

    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const/4 v9, 0x3

    invoke-direct {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/4 v9, 0x3

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVisibility(I)V

    const v2, 0x7f080149

    const/4 v9, 0x1

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x5

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    const v2, 0x7f0801df

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const/4 v9, 0x0

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    const/4 v9, 0x1

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    const/4 v9, 0x7

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v2

    const/4 v9, 0x4

    invoke-virtual {v2}, Landroid/support/v4/app/FragmentManager;->beginTransaction()Landroid/support/v4/app/FragmentTransaction;

    move-result-object v4

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-direct {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;-><init>()V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    new-instance v5, Landroid/os/Bundle;

    const/4 v9, 0x3

    invoke-direct {v5, v0}, Landroid/os/Bundle;-><init>(I)V

    if-eqz p1, :cond_331

    const-string v6, "rTrcoau"

    const-string v6, "currTab"

    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v5, v6, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    :cond_331
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v9, 0x6

    invoke-virtual {p1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->setArguments(Landroid/os/Bundle;)V

    const/4 v9, 0x2

    const-string p1, "fragment_tools"

    invoke-virtual {v2, p1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v5

    const/4 v9, 0x7

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    const/4 v9, 0x5

    const-string v6, "odniobtnppe_x"

    const-string v6, "option_expand"

    invoke-virtual {v2, v6}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v2

    const/4 v9, 0x4

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v5, :cond_353

    const/4 v9, 0x5

    invoke-virtual {v4, v5}, Landroid/support/v4/app/FragmentTransaction;->remove(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_353
    const/4 v9, 0x0

    if-eqz v2, :cond_359

    invoke-virtual {v4, v2}, Landroid/support/v4/app/FragmentTransaction;->remove(Landroid/support/v4/app/Fragment;)Landroid/support/v4/app/FragmentTransaction;

    :cond_359
    const/4 v9, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-virtual {v4, v1, v2, p1}, Landroid/support/v4/app/FragmentTransaction;->add(ILandroid/support/v4/app/Fragment;Ljava/lang/String;)Landroid/support/v4/app/FragmentTransaction;

    :try_start_35f
    invoke-virtual {v4}, Landroid/support/v4/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_362
    .catch Ljava/lang/Exception; {:try_start_35f .. :try_end_362} :catch_364

    const/4 v9, 0x4

    goto :goto_368

    :catch_364
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_368
    const/4 v9, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$10;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v9, 0x4

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setChangeListener(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setSelectionListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    const/4 v9, 0x6

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    const/4 v9, 0x6

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank;

    const/4 v9, 0x5

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v9, 0x7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->makePremium(Z)V

    if-nez v0, :cond_3d4

    const/4 v9, 0x7

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->initBilling()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "android_id"

    const/4 v9, 0x0

    invoke-static {p1, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v9, 0x5

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;

    const/4 v1, 0x5

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;)V

    const/4 v9, 0x4

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

    new-instance v0, Lcom/google/android/vending/licensing/LicenseChecker;

    new-instance v1, Lcom/google/android/vending/licensing/ServerManagedPolicy;

    const/4 v9, 0x4

    new-instance v2, Lcom/google/android/vending/licensing/AESObfuscator;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->SALT:[B

    const/4 v9, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, p1}, Lcom/google/android/vending/licensing/AESObfuscator;-><init>([BLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, p0, v2}, Lcom/google/android/vending/licensing/ServerManagedPolicy;-><init>(Landroid/content/Context;Lcom/google/android/vending/licensing/Obfuscator;)V

    const-string p1, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhhFt48jv897bNBrpZNrTWyO28s4XGWL+DRoKlpd7CfUu4r228P6d5RR8tyoU0PJqil2PjJS+5Sic/NOqFrfY2kby9D4gsKPxotNSQLVt1HVUQuMY1dfpbU3vUVwMsVHKmAJ+0tSDg0KBkEihD+kFoAC1iWhF0HMSWZXvJJhNuSCzuy6BzwnJNvTJPOqebSWqfTjGHCujxEncj2xazL5vYmlUllYzWKEDffuXeJtu9gT51QpM4QQuI1eW0KN5pmh0cXzlomb691Myue08XUCvmZ6qsbyMSK6HJoVpVUxXKFwpcCIXSYSEfkwioGTrMlysXavTu/3Xft2+hfcwkT5qYQIDAQAB"

    const/4 v9, 0x4

    invoke-direct {v0, p0, v1, p1}, Lcom/google/android/vending/licensing/LicenseChecker;-><init>(Landroid/content/Context;Lcom/google/android/vending/licensing/Policy;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    const/4 v9, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    const/4 v9, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

    const/4 v9, 0x6

    invoke-virtual {p1, v0}, Lcom/google/android/vending/licensing/LicenseChecker;->checkAccess(Lcom/google/android/vending/licensing/LicenseCheckerCallback;)V

    :cond_3d4
    iput-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mContext:Landroid/content/Context;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0b0003

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .registers 3

    const/4 v1, 0x5

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onDestroy()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    const/16 v0, 0x52

    if-eq p1, v0, :cond_9

    invoke-super {p0, p1, p2}, Landroid/support/v7/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_9
    const/4 v1, 0x6

    const p1, 0x7f080020

    const/4 v1, 0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 v1, 0x7

    if-eqz p1, :cond_1c

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    if-nez p2, :cond_1c

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_1c
    const/4 p1, 0x1

    const/4 v1, 0x5

    return p1
.end method

.method public onObjectZChanged(Ljava/lang/String;I)V
    .registers 4

    return-void
.end method

.method protected onPause()V
    .registers 2

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onPause()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .registers 4

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onResume()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startAutoSave()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 6

    const/4 v3, 0x2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v3, 0x6

    if-lt v0, v1, :cond_f

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v3, 0x0

    goto :goto_10

    :cond_f
    move-object v0, p1

    :goto_10
    const/4 v3, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    if-eqz v1, :cond_19

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    goto :goto_43

    :cond_19
    const/4 v3, 0x0

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadedContent:Z

    if-eqz v1, :cond_3b

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putStateInBundle(Landroid/os/Bundle;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    const/4 v3, 0x4

    const-string v2, "currPath"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v3, 0x6

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->saveToBundle()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "oiytortdnsh"

    const-string v2, "historyUndo"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_43

    :cond_3b
    const/4 v3, 0x7

    const/4 v1, 0x1

    const/4 v3, 0x7

    const-string v2, "invalidBundle"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :goto_43
    const/4 v3, 0x2

    invoke-direct {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveState(Landroid/os/Bundle;Landroid/os/Bundle;)V

    invoke-super {p0, p1}, Landroid/support/v7/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onShapeCreate(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v2, 0x5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectCreation(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    const/4 v2, 0x7

    return-void
.end method

.method public onShapeDelete(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectDeletion(Landroid/os/Bundle;ILjava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public onShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 6

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v0, p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    return-void
.end method

.method public onShapeSelectionChanged(ZI)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->informShapeSelectionChanged(ZI)V

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    const/4 v1, 0x6

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleQuickActions(Z)V

    return-void
.end method

.method public onStart()V
    .registers 2

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onStart()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startAutoSave()V

    return-void
.end method

.method public onStop()V
    .registers 2

    invoke-super {p0}, Landroid/support/v7/app/AppCompatActivity;->onStop()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    return-void
.end method

.method public onTextCreate(Ljava/lang/String;)V
    .registers 5

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectCreation(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public onTextDelete(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 7

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectDeletion(Landroid/os/Bundle;ILjava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public onTextDoubleTap()V
    .registers 3

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

.method public onTextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x5

    invoke-virtual {v0, p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    const/4 v2, 0x2

    return-void
.end method

.method public onTextSelectionChanged(Z)V
    .registers 4

    const/4 v1, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->informTextSelectionChanged(Z)V

    const/4 v1, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleQuickActions(Z)V

    return-void
.end method

.method openAutoSaveDialog()V
    .registers 10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v8, 0x1

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v1

    const/4 v8, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/4 v8, 0x4

    const-string v1, "/pixelLab/autosave"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;

    const/4 v8, 0x7

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_77

    array-length v2, v1

    if-nez v2, :cond_32

    goto :goto_77

    :cond_32
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v2

    const/4 v8, 0x4

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    const/4 v8, 0x7

    array-length v2, v1

    const/4 v8, 0x6

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_40
    const/4 v8, 0x7

    array-length v4, v1

    const/4 v8, 0x4

    if-ge v3, v4, :cond_59

    const/4 v8, 0x1

    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long v4, v4, v6

    invoke-direct {p0, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getDate(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_40

    :cond_59
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f0c0056

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const/4 v8, 0x0

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;

    const/4 v8, 0x5

    invoke-direct {v4, p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    const/4 v8, 0x3

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void

    :cond_77
    :goto_77
    const v0, 0x7f0c011b

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    return-void
.end method

.method public optionExpandCancelAction()V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const/4 v2, 0x2

    const-string v1, "option_expand"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->doCancelAction()V

    :cond_12
    return-void
.end method

.method pickGalleryImage(I)V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    return-void
.end method

.method public pickNewTexture(Z)V
    .registers 3

    if-eqz p1, :cond_6

    const/4 v0, 0x7

    const/16 p1, 0x2d

    goto :goto_8

    :cond_6
    const/16 p1, 0x13

    :goto_8
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    return-void
.end method

.method public presetsChanged()V
    .registers 4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    const-string v1, "eoln_afpmrotsg"

    const-string v1, "fragment_tools"

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroid/support/v4/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->informPresetsChanged()V

    :cond_13
    return-void
.end method

.method public putStateInBundle(Landroid/os/Bundle;)V
    .registers 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v2, 0x1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->bundleObjects(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getSelectedReference()Ljava/lang/String;

    move-result-object v0

    const-string v1, "objectsSelectedReference"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method quoteOpened()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    :cond_7
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    return-void
.end method

.method public recreatePreview(Landroid/os/Bundle;)V
    .registers 6

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const-string v1, "objectsBundle"

    const/4 v3, 0x6

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "objectsIds"

    const/4 v3, 0x6

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->recreateObjects(Landroid/os/Bundle;Ljava/util/ArrayList;)V

    const-string v0, "objectsSelectedReference"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_3a

    const-string p1, "0"

    const/4 v3, 0x3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2c

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectByReference(Ljava/lang/String;)V

    goto :goto_67

    :cond_2c
    const/4 v3, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v3, 0x4

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v3, 0x6

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    goto :goto_67

    :cond_3a
    const-string v0, "shapesSelectedId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x5

    const-string v2, "eStecltxcdeedts"

    const-string v2, "textsSelectedId"

    const/4 v3, 0x2

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-nez v0, :cond_5c

    const/4 v3, 0x2

    if-nez p1, :cond_5c

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v3, 0x0

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    const/4 v3, 0x7

    goto :goto_67

    :cond_5c
    const/4 v3, 0x2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    :goto_67
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-ne p1, v1, :cond_77

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq p1, v1, :cond_74

    goto :goto_77

    :cond_74
    const/4 p1, 0x2

    const/4 p1, 0x0

    goto :goto_79

    :cond_77
    :goto_77
    const/4 v3, 0x5

    const/4 p1, 0x1

    :goto_79
    const/4 v3, 0x3

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleQuickActions(Z)V

    const/4 v3, 0x2

    return-void
.end method

.method public recreatePreviewBg(Landroid/os/Bundle;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_157

    const/4 v2, 0x3

    const/4 v2, 0x1

    const-string v3, "bgType"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    const-string v3, "bgWidth"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    const-string v3, "bgHeight"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    const/4 v3, -0x1

    const/4 v3, -0x1

    const-string v4, "bgColor"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const-string v3, "bgGradientV2"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_49

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v4, "bgGradientType"

    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    const v4, -0x333334

    const-string v5, "bgGradientStart"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const v5, -0xbbbbbc

    const-string v7, "bgGradientEnd"

    invoke-virtual {v1, v7, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-direct {v3, v2, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    move-object v7, v3

    goto :goto_50

    :cond_49
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    move-object v7, v2

    move-object v7, v2

    :goto_50
    const/4 v2, 0x4

    const/4 v2, 0x0

    const-string v3, "iasRntbotg"

    const-string v3, "bgRotation"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    const-string v3, "obgm2Poth"

    const-string v3, "bgPhotoV2"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_72

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const-string v3, "bgPhotoPath"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move v11, v14

    move v11, v14

    invoke-virtual/range {v4 .. v11}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setOptions(Ljava/lang/String;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIII)V

    goto :goto_b1

    :cond_72
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const-string v3, "bgPhotoSrc"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    invoke-direct {v5, v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Landroid/os/Bundle;)V

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;

    const-string v4, "bgPhotoCrop"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;-><init>(Landroid/os/Bundle;)V

    const-string v4, "coiootDordPFmehg"

    const-string v4, "bgPhotoForcedDim"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    const-string v4, "bgActualWidth"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v11

    const-string v4, "bgActualHeight"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v12

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getPortion()Landroid/graphics/RectF;

    move-result-object v15

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isCircular()Z

    move-result v16

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipH()Z

    move-result v17

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipV()Z

    move-result v18

    invoke-virtual/range {v4 .. v18}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setOptions(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIIIIZILandroid/graphics/RectF;ZZZ)V

    :goto_b1
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/high16 v4, -0x1000000

    const-string v5, "effectVignetteColor"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVignetteColor(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/16 v4, 0xaa

    const-string v5, "effectVignetteAlpha"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVignetteAlpha(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    const/4 v4, 0x5

    const/4 v4, 0x7

    const-string v5, "ftVlNbefee2caos"

    const-string v5, "effectNoiseVal2"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setNumberToRepeat(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    const/16 v4, 0x32

    const-string v5, "hoeieatlsteNcfpf"

    const-string v5, "effectNoiseAlpha"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setEffectAlpha(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    const/16 v4, 0x5a

    const-string v5, "effectStripesAlpha"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->setEffectAlpha(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    const/16 v4, 0xa

    const-string v5, "effectStripesVal2"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->setNumberToRepeat(I)V

    const-string v3, "effectVignetteEnabled"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "effectNoiseEnabled"

    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const-string v5, "effectStripesEnabled"

    invoke-virtual {v1, v5, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/16 v7, 0x8

    if-eqz v3, :cond_11e

    const/4 v3, 0x7

    const/4 v3, 0x0

    goto :goto_120

    :cond_11e
    const/16 v3, 0x8

    :goto_120
    invoke-virtual {v6, v3}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVisibility(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    if-eqz v4, :cond_12a

    const/4 v4, 0x5

    const/4 v4, 0x0

    goto :goto_12c

    :cond_12a
    const/16 v4, 0x8

    :goto_12c
    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setVisibility(I)V

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    if-eqz v5, :cond_135

    const/4 v7, 0x0

    const/4 v7, 0x0

    :cond_135
    invoke-virtual {v3, v7}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->setVisibility(I)V

    const-string v3, "effectBrightnessVal"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "fVlrnaopecsfatetC"

    const-string v4, "effectContrastVal"

    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "effectHueVal"

    invoke-virtual {v1, v5, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "effectSaturationVal"

    invoke-virtual {v1, v6, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v2, v3, v4, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setEffectsNoUpdate(IIII)V

    :cond_157
    return-void
.end method

.method public removePreset(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const-string p1, "deleted"

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putEmptyFileHere(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public saveAPreview()Landroid/graphics/Bitmap;
    .registers 7

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->safetyCheck()Z

    move-result v0

    const/4 v5, 0x2

    const/4 v1, 0x1

    const/4 v5, 0x7

    if-nez v0, :cond_15

    const/4 v5, 0x3

    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/4 v5, 0x5

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v5, 0x0

    return-object v0

    :cond_15
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v5, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v5, 0x6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    const/4 v5, 0x7

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v5, 0x5

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v5, 0x1

    new-instance v2, Landroid/graphics/Canvas;

    const/4 v5, 0x7

    invoke-direct {v2}, Landroid/graphics/Canvas;-><init>()V

    const/4 v5, 0x2

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    const/high16 v2, 0x43800000    # 256.0f

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/4 v5, 0x4

    div-float v3, v2, v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v2, v4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    const/4 v5, 0x7

    mul-float v3, v3, v2

    float-to-int v3, v3

    const/4 v5, 0x4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v5, 0x6

    int-to-float v4, v4

    mul-float v2, v2, v4

    float-to-int v2, v2

    invoke-static {v0, v3, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v5, 0x0

    return-object v0
.end method

.method public saveCurrBgState()V
    .registers 6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v3, ""

    const/4 v4, 0x4

    invoke-virtual {v1, v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    const/4 v4, 0x4

    return-void
.end method

.method public saveCurrShapeState(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 6

    const/4 v3, 0x7

    if-eqz p1, :cond_15

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v3, 0x3

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v1

    const/4 v3, 0x6

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v3, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const/4 v3, 0x7

    invoke-virtual {v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    :cond_15
    return-void
.end method

.method saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V
    .registers 6

    const/4 v3, 0x3

    if-eqz p1, :cond_12

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v1

    const/4 v3, 0x4

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    :cond_12
    return-void
.end method

.method public saveCurrentAsPreset(Ljava/lang/String;)V
    .registers 6

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "aex/p/eLcsitpl/ebs"

    const-string v2, "/pixelLab/presets/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_55

    const/4 v3, 0x2

    new-instance v0, Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x3

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x6

    const v1, 0x7f0c007c

    const/4 v3, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f0c0158

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const/4 v3, 0x7

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v1, 0x104000a

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;

    invoke-direct {v2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_58

    :cond_55
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPresetOverwrite(Ljava/lang/String;)V

    :goto_58
    const/4 v3, 0x4

    return-void
.end method

.method saveCurrentTextAsStyle()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    const/4 v4, 0x6

    if-eqz v0, :cond_32

    new-instance v1, Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x0

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0c007c

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const/4 v4, 0x1

    const v2, 0x7f0c017a

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const/high16 v2, 0x1040000

    const/4 v3, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v2, 0x1040013

    const/4 v4, 0x4

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    invoke-direct {v3, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_32
    return-void
.end method

.method public saveJson(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v6, 0x2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    const/4 v6, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "risble/Lxtsp/ape/s"

    const-string v2, "/pixelLab/presets/"

    const/4 v6, 0x6

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x4

    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x7

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    const/4 v6, 0x1

    invoke-virtual {v4}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/data.plab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x2

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/res"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x5

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    new-instance p2, Ljava/io/File;

    const/4 v6, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x7

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/pixelLab/presets"

    const/4 v6, 0x6

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putNoMediaHere(Ljava/io/File;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    const/4 v6, 0x6

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    move-result-object p1

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToJSON(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_cc

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    :try_start_b3
    const/4 v6, 0x2

    new-instance p2, Ljava/io/FileWriter;

    invoke-direct {p2, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    new-instance v0, Ljava/io/BufferedWriter;

    invoke-direct {v0, p2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    const/4 v6, 0x2

    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_c5
    .catch Ljava/io/IOException; {:try_start_b3 .. :try_end_c5} :catch_c7

    const/4 v6, 0x6

    goto :goto_cc

    :catch_c7
    move-exception p1

    const/4 v6, 0x4

    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_cc
    :goto_cc
    return-void
.end method

.method public saveStatesForReferences(Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->startGrouping()V

    const/4 v4, 0x3

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    const/4 v4, 0x2

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getObjectByRef(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x0

    if-eqz v1, :cond_35

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    const/4 v4, 0x7

    goto :goto_a

    :cond_35
    const/4 v4, 0x1

    instance-of v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v4, 0x1

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v4, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const/4 v4, 0x7

    invoke-virtual {v1, v2, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    goto :goto_a

    :cond_4e
    const/4 v4, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v4, 0x4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->endGrouping()V

    return-void
.end method

.method saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;
    .registers 10

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v7, 0x0

    const-string v1, "imported"

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->generateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getCacheFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/4 v7, 0x1

    const/4 v2, 0x0

    :try_start_11
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v7, 0x5

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_1a} :catch_79
    .catchall {:try_start_11 .. :try_end_1a} :catchall_72

    const/4 v7, 0x7

    if-eqz p1, :cond_2f

    :try_start_1d
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_22} :catch_29
    .catchall {:try_start_1d .. :try_end_22} :catchall_23

    goto :goto_31

    :catchall_23
    move-exception v0

    move-object v1, v0

    move-object v0, v2

    const/4 v7, 0x0

    goto/16 :goto_a9

    :catch_29
    move-exception v0

    move-object v1, v0

    move-object v1, v0

    move-object v0, v2

    const/4 v7, 0x6

    goto :goto_7e

    :cond_2f
    move-object v0, v2

    move-object v0, v2

    :goto_31
    :try_start_31
    const/4 v7, 0x6

    new-instance v3, Ljava/io/BufferedOutputStream;

    const/4 v7, 0x4

    new-instance v4, Ljava/io/FileOutputStream;

    const/4 v7, 0x1

    const/4 v5, 0x0

    invoke-direct {v4, v1, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/4 v7, 0x6

    invoke-direct {v3, v4}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_40} :catch_6d
    .catchall {:try_start_31 .. :try_end_40} :catchall_6a

    const/16 v4, 0x400

    :try_start_42
    new-array v4, v4, [B

    if-eqz v0, :cond_56

    invoke-virtual {v0, v4}, Ljava/io/BufferedInputStream;->read([B)I

    :cond_49
    invoke-virtual {v3, v4}, Ljava/io/BufferedOutputStream;->write([B)V

    invoke-virtual {v0, v4}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v5
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_42 .. :try_end_50} :catch_68
    .catchall {:try_start_42 .. :try_end_50} :catchall_a6

    const/4 v6, 0x0

    const/4 v6, -0x1

    const/4 v7, 0x7

    if-ne v5, v6, :cond_49

    goto :goto_58

    :cond_56
    move-object v1, v2

    move-object v1, v2

    :goto_58
    if-eqz v0, :cond_5e

    :try_start_5a
    const/4 v7, 0x6

    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V

    :cond_5e
    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    const/4 v7, 0x0

    if-eqz p1, :cond_9e

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_67
    .catch Ljava/io/IOException; {:try_start_5a .. :try_end_67} :catch_8a

    goto :goto_9e

    :catch_68
    move-exception v1

    goto :goto_7f

    :catchall_6a
    move-exception v1

    const/4 v7, 0x2

    goto :goto_a9

    :catch_6d
    move-exception v1

    move-object v3, v2

    move-object v3, v2

    const/4 v7, 0x0

    goto :goto_7f

    :catchall_72
    move-exception v0

    move-object v1, v0

    move-object v1, v0

    move-object p1, v2

    move-object v0, p1

    const/4 v7, 0x4

    goto :goto_a9

    :catch_79
    move-exception v0

    move-object v1, v0

    move-object p1, v2

    move-object p1, v2

    move-object v0, p1

    :goto_7e
    move-object v3, v0

    :goto_7f
    :try_start_7f
    const/4 v7, 0x7

    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_83
    .catchall {:try_start_7f .. :try_end_83} :catchall_a6

    const/4 v7, 0x1

    if-eqz v0, :cond_8d

    :try_start_86
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V

    goto :goto_8d

    :catch_8a
    move-exception p1

    const/4 v7, 0x5

    goto :goto_9a

    :cond_8d
    :goto_8d
    const/4 v7, 0x1

    if-eqz v3, :cond_94

    const/4 v7, 0x1

    invoke-virtual {v3}, Ljava/io/BufferedOutputStream;->close()V

    :cond_94
    if-eqz p1, :cond_9d

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_99
    .catch Ljava/io/IOException; {:try_start_86 .. :try_end_99} :catch_8a

    goto :goto_9d

    :goto_9a
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_9d
    :goto_9d
    move-object v1, v2

    :cond_9e
    :goto_9e
    if-eqz v1, :cond_a5

    const/4 v7, 0x7

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    :cond_a5
    return-object v2

    :catchall_a6
    move-exception v1

    move-object v2, v3

    move-object v2, v3

    :goto_a9
    const/4 v7, 0x4

    if-eqz v0, :cond_b2

    :try_start_ac
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V

    goto :goto_b2

    :catch_b0
    move-exception p1

    goto :goto_bf

    :cond_b2
    :goto_b2
    const/4 v7, 0x0

    if-eqz v2, :cond_b9

    const/4 v7, 0x3

    invoke-virtual {v2}, Ljava/io/BufferedOutputStream;->close()V

    :cond_b9
    if-eqz p1, :cond_c2

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_be
    .catch Ljava/io/IOException; {:try_start_ac .. :try_end_be} :catch_b0

    goto :goto_c2

    :goto_bf
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_c2
    :goto_c2
    goto :goto_c4

    :goto_c3
    throw v1

    :goto_c4
    goto :goto_c3
.end method

.method public setBgFillOptions(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 6

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFillOptionsNoUpdate(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setRenderMode(ZF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setRenderMode(ZF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->cleanMemory()V

    return-void
.end method

.method public setScreenContent(Landroid/os/Bundle;)V
    .registers 6

    if-nez p1, :cond_5

    const/4 v3, 0x0

    const/4 v0, 0x0

    goto :goto_d

    :cond_5
    const-string v0, "rijmtDcrop"

    const-string v0, "projectDir"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_d
    const/4 v3, 0x4

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->recreatePreviewBg(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewPanel:Landroid/widget/RelativeLayout;

    const/4 v3, 0x6

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v0

    const/4 v3, 0x1

    int-to-float v0, v0

    const/4 v3, 0x6

    goto :goto_24

    :cond_22
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_24
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewPanel:Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_2d

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    :cond_2d
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v2

    const/4 v3, 0x4

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/4 v3, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float v0, v0, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v3, 0x0

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const/4 v3, 0x4

    float-to-int v1, v1

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v3, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const/4 v3, 0x2

    float-to-int v0, v0

    const/4 v3, 0x6

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayHeight:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayWidth:I

    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;

    const/4 v3, 0x2

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    const/4 v3, 0x1

    return-void
.end method

.method public setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V
    .registers 4

    const/4 v0, 0x5

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    const/4 v1, 0x7

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V

    return-void
.end method

.method showExportDialog()V
    .registers 11

    const/4 v9, 0x7

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v9, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    const/4 v9, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v4, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualWidth()I

    move-result v5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualHeight()I

    move-result v6

    const/4 v9, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hasTransparency()Z

    move-result v7

    move-object v0, v8

    move-object v1, p0

    const/4 v9, 0x3

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;-><init>(Landroid/content/Context;IIZIIZ)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;

    invoke-direct {v0, p0, v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    const/4 v9, 0x6

    invoke-virtual {v8, v0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setOnGalleryButtonClicked(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;

    invoke-direct {v0, p0, v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    invoke-virtual {v8, v0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setOnShareButtonClicked(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;

    invoke-direct {v0, p0, v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    invoke-virtual {v8, v0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setOnSocialMediaShare(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->show()V

    return-void
.end method

.method showInterstitial()V
    .registers 3

    const/4 v1, 0x7

    return-void
.end method

.method showProjectBrowser(Z)V
    .registers 6

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    const/4 v3, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v1

    const/4 v3, 0x0

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;

    invoke-direct {v2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Z)V

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;-><init>(Landroid/content/Context;ZLandroid/support/v4/app/FragmentManager;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;)V

    const/4 v3, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->show()V

    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .registers 5

    const-string v0, "requestCode"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-super {p0, p1, p2}, Landroid/support/v7/app/AppCompatActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method toggleLayers()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, 0x1

    const/4 v1, 0x5

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->enableLayers(Z)V

    goto :goto_15

    :cond_f
    const/4 v1, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->enableLayers(Z)V

    :goto_15
    return-void
.end method

.method toggleNonModalControls(Z)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls_r(ZLandroid/view/View;)V

    const/4 v1, 0x7

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    const/4 v1, 0x0

    return-void
.end method

.method toggleNonModalControls_r(ZLandroid/view/View;)V
    .registers 8

    if-nez p2, :cond_3

    return-void

    :cond_3
    instance-of v0, p2, Landroid/view/ViewGroup;

    const/4 v4, 0x1

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_3d

    const/4 v4, 0x6

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    const v3, 0x7f08021d

    if-ne v0, v3, :cond_1d

    const/4 v4, 0x4

    if-eqz p1, :cond_19

    const/4 v1, 0x0

    :cond_19
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_4d

    :cond_1d
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v4, 0x1

    const v1, 0x7f080281

    if-eq v0, v1, :cond_4d

    const/4 v4, 0x4

    check-cast p2, Landroid/view/ViewGroup;

    :goto_2a
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v4, 0x0

    if-ge v2, v0, :cond_4d

    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x2

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls_r(ZLandroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v4, 0x0

    goto :goto_2a

    :cond_3d
    const/4 v4, 0x0

    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    const v3, 0x7f08001d

    if-eq v0, v3, :cond_4d

    if-eqz p1, :cond_4a

    const/4 v1, 0x0

    :cond_4a
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_4d
    :goto_4d
    return-void
.end method

.method public undoAddLastHistory()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoAddLastStep()V

    const/4 v1, 0x0

    return-void
.end method

.method public unlockPremium()V
    .registers 4

    const/4 v2, 0x0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA;

    invoke-direct {v0, p0, p0}, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v1, 0x4

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V

    const/4 v2, 0x2

    return-void
.end method

.method public updateBackground()V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->invalidate()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewContainer:Landroid/view/View;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrastColorIsDark()Z

    move-result v1

    if-eqz v1, :cond_16

    const/4 v2, 0x3

    const-string v1, "#121o22"

    const-string v1, "#212121"

    const/4 v2, 0x1

    goto :goto_19

    :cond_16
    const/4 v2, 0x0

    const-string v1, "#fafafa"

    :goto_19
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public updateBackground(Z)V
    .registers 4

    const/4 v1, 0x4

    if-eqz p1, :cond_f

    const/4 v1, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v0, 0x5

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->willResize:Z

    const/4 p1, 0x0

    const/4 v1, 0x3

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setScreenContent(Landroid/os/Bundle;)V

    :cond_f
    const/4 v1, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    const/4 v1, 0x4

    return-void
.end method

.method updateUndoButtonEnabled(Ljava/lang/Boolean;)V
    .registers 7

    const v0, 0x7f08003c

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v4, 0x5

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v4, 0x5

    const/4 v1, 0x0

    const/4 v4, 0x6

    const-wide/16 v2, 0x64

    const/4 v4, 0x4

    if-eqz p1, :cond_33

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    const/4 v4, 0x4

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v4, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v4, 0x5

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v4, 0x3

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v4, 0x1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_4f

    :cond_33
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v4, 0x2

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v4, 0x4

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v4, 0x3

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :goto_4f
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field dX:F

.field minX:F

.field previousX:F

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p1, -0x3ee00000    # -10.0f

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->minX:F

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    const/4 v0, 0x1

    const/4 v0, 0x0

    if-eqz p2, :cond_5c

    const/4 v1, 0x2

    if-eq p2, v1, :cond_12

    goto :goto_79

    :cond_12
    const/4 v2, 0x5

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->previousX:F

    sub-float p2, p1, p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->dX:F

    const/4 v2, 0x7

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->previousX:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->minX:F

    const/4 v2, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x2

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getX()F

    move-result p2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->dX:F

    add-float/2addr p2, v1

    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setX(F)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v2, 0x3

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getAlpha()F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_79

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$100(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Z

    move-result p1

    const/4 v2, 0x2

    if-eqz p1, :cond_79

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x0

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    goto :goto_79

    :cond_5c
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->previousX:F

    const/4 v2, 0x6

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->dX:F

    const/high16 p1, -0x40800000    # -1.0f

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)F

    move-result p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHandle:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/4 v2, 0x0

    sub-float/2addr p2, v0

    mul-float p2, p2, p1

    const/4 v2, 0x4

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;->minX:F

    :cond_79
    :goto_79
    const/4 p1, 0x1

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass10 (com.imaginstudio.imagetools.pixellab.MainActivity$10)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$10;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public typeChanged(I)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$10;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    move-result-object v0

    const/4 v1, 0x4

    if-ne p1, v1, :cond_f

    const/4 v2, 0x1

    const/4 p1, 0x1

    goto :goto_10

    :cond_f
    const/4 p1, 0x0

    :goto_10
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->informBgTypeChanged(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass11 (com.imaginstudio.imagetools.pixellab.MainActivity$11)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x2

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    if-nez v0, :cond_54

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x5

    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x7

    const-string v3, "c.sna.onnttnirdSiD.otdEeaN"

    const-string v3, "android.intent.action.SEND"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_39

    const/4 v4, 0x5

    const-string v3, "android.intent.action.EDIT"

    const/4 v4, 0x3

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x2

    if-nez v3, :cond_39

    const-string v3, "tWcmirdI.aoadin..nitEVneno"

    const-string v3, "android.intent.action.VIEW"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4e

    :cond_39
    if-eqz v2, :cond_4e

    const-string v3, "image/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4e

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/content/Intent;Ljava/lang/String;)V

    goto :goto_76

    :cond_4e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    goto :goto_76

    :cond_54
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    const/4 v4, 0x2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setScreenContent(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v4, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    const/4 v4, 0x5

    const-string v2, "historyUndo"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->fromBundle(Landroid/os/Bundle;)V

    :goto_76
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x3

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11$1;

    const/4 v4, 0x6

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;)V

    const/4 v4, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass11.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$11$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$11$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v1, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass12 (com.imaginstudio.imagetools.pixellab.MainActivity$12)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$12;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/android/billingclient/api/PurchasesUpdatedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->initBilling()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$12;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPurchasesUpdated(ILjava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass13 (com.imaginstudio.imagetools.pixellab.MainActivity$13)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/android/billingclient/api/BillingClientStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$notifyIfFail:Z

.field final synthetic val$successAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;Z)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->val$successAction:Ljava/lang/Runnable;

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->val$notifyIfFail:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBillingServiceDisconnected()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->val$notifyIfFail:Z

    const/4 v3, 0x3

    const/4 v1, 0x0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "GasonProetlrgcain goyo l tcr"

    const-string v2, "Error contacting Google Play"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_19
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x1

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    return-void
.end method

.method public onBillingSetupFinished(I)V
    .registers 4

    const/4 v1, 0x5

    if-nez p1, :cond_11

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x3

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->val$successAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_11

    const/4 v1, 0x4

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_11
    const/4 v1, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass14 (com.imaginstudio.imagetools.pixellab.MainActivity$14)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSave()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_16

    const/4 v0, 0x5

    const-string p1, "omsden.a"

    const-string p1, ".nomedia"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    const/4 v0, 0x3

    const/4 p1, 0x1

    goto :goto_18

    :cond_16
    const/4 v0, 0x3

    const/4 p1, 0x0

    :goto_18
    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass15 (com.imaginstudio.imagetools.pixellab.MainActivity$15)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 10

    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const/4 v0, 0x1

    :try_start_3
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v8, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->hasHistory()Z

    move-result v1

    if-eqz v1, :cond_2d

    const/4 v8, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v8, 0x6

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->shouldAutoSave()Z

    move-result v1

    const/4 v8, 0x4

    if-eqz v1, :cond_2d

    const/4 v8, 0x0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_24} :catch_29
    .catchall {:try_start_3 .. :try_end_24} :catchall_27

    const/4 v0, 0x4

    const/4 v0, 0x2

    goto :goto_2d

    :catchall_27
    move-exception v1

    goto :goto_47

    :catch_29
    move-exception v1

    :try_start_2a
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_27

    :cond_2d
    :goto_2d
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    const/4 v8, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)J

    move-result-wide v3

    const/4 v8, 0x7

    int-to-long v5, v0

    const/4 v8, 0x1

    mul-long v3, v3, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :goto_47
    const/4 v8, 0x4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    const/4 v8, 0x5

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)J

    move-result-wide v4

    const/4 v8, 0x0

    int-to-long v6, v0

    mul-long v4, v4, v6

    const/4 v8, 0x1

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    throw v1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass15.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$15$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$15$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 3

    :try_start_0
    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x5

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->autoSaveDone()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_13} :catch_14

    goto :goto_18

    :catch_14
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_18
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass16 (com.imaginstudio.imagetools.pixellab.MainActivity$16)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->handleImageReceiveFromOtherApp(Landroid/content/Intent;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$selectedBGImagePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->val$selectedBGImagePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cropDone(Landroid/graphics/RectF;IZZZ[I)V
    .registers 9

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipH(Z)V

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x3

    invoke-virtual {p4, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipV(Z)V

    const/4 v1, 0x3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p4, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setCircular(Z)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x3

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x6

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->val$selectedBGImagePath:Ljava/lang/String;

    invoke-virtual {p3, p4, p5, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAsBitmap(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/RectF;I)V

    const/4 p1, 0x1

    if-eqz p6, :cond_46

    const/4 v1, 0x5

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x7

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x1

    const/4 p3, 0x0

    aget p3, p6, p3

    const/4 v1, 0x6

    aget p4, p6, p1

    const/4 v1, 0x3

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p5

    const/4 v1, 0x0

    invoke-virtual {p2, p3, p4, p1, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setForcedDims(IIZLandroid/content/Context;)V

    :cond_46
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    const/4 v1, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass17 (com.imaginstudio.imagetools.pixellab.MainActivity$17)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyDefaultPreset()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$autoSavePath:Ljava/lang/String;

.field final synthetic val$autoSaves:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->val$autoSavePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->val$autoSaves:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    :try_start_0
    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->val$autoSavePath:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->val$autoSaves:[Ljava/lang/String;

    const/4 v1, 0x4

    const/4 v1, 0x0

    aget-object v0, v0, v1

    const/4 v2, 0x0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromFile(Ljava/lang/String;Z)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_25} :catch_25

    :catch_25
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass18 (com.imaginstudio.imagetools.pixellab.MainActivity$18)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAvailableAutosaves()[Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$autoSavePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;->val$autoSavePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_32

    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;->val$autoSavePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x3

    const-string v0, "vlsid"

    const-string v0, "valid"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 v2, 0x4

    if-eqz p1, :cond_32

    const/4 p1, 0x1

    goto :goto_34

    :cond_32
    const/4 p1, 0x4

    const/4 p1, 0x0

    :goto_34
    const/4 v2, 0x1

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass19 (com.imaginstudio.imagetools.pixellab.MainActivity$19)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$19;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteCurrObject()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$19;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$19;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.MainActivity$2)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onBackPressed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$201(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass20 (com.imaginstudio.imagetools.pixellab.MainActivity$20)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$20;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$20;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$20;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v1, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass21 (com.imaginstudio.imagetools.pixellab.MainActivity$21)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cropDone(Landroid/graphics/RectF;IZZZ[I)V
    .registers 8

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p6, p6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p6, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipH(Z)V

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p4, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipV(Z)V

    const/4 v0, 0x3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v0, 0x5

    invoke-virtual {p4, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setCircular(Z)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    const/4 v0, 0x2

    invoke-virtual {p3, p1, p2, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V

    const/4 v0, 0x4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 p2, 0x5

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    const/4 v0, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass22 (com.imaginstudio.imagetools.pixellab.MainActivity$22)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSizePicked(IIZ)V
    .registers 7

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setForcedDims(IIZLandroid/content/Context;)V

    const/4 v2, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    const/4 v2, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass23 (com.imaginstudio.imagetools.pixellab.MainActivity$23)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$23;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$23;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$23;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass24 (com.imaginstudio.imagetools.pixellab.MainActivity$24)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog$EraseBitmapInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public OnDoneErase(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    const/4 v2, 0x3

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x1

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrShapeState(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v2, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    const/4 v2, 0x2

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setBmpPathMasks(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;)V

    :cond_27
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass25 (com.imaginstudio.imagetools.pixellab.MainActivity$25)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onTextDone(Ljava/lang/String;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x3

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->editCurrentText(Ljava/lang/String;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass26 (com.imaginstudio.imagetools.pixellab.MainActivity$26)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onOkButton(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v2, 0x1

    const/4 v1, -0x1

    if-eq v0, v1, :cond_38

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x6

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x6

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextFont(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x3

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fontApplied()V

    :cond_38
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass27 (com.imaginstudio.imagetools.pixellab.MainActivity$27)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadStyle(Ljava/lang/String;Z)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyStyle(Ljava/lang/String;Z)V

    return-void
.end method

.method public removeStyle(Ljava/lang/String;)V
    .registers 4

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removePreset(Ljava/lang/String;)V

    const/4 v1, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass28 (com.imaginstudio.imagetools.pixellab.MainActivity$28)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$28;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->promptSaveProject()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$28;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-string p1, ".nomedia"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass29 (com.imaginstudio.imagetools.pixellab.MainActivity$29)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->promptSaveProject()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$nameField:Landroid/widget/AutoCompleteTextView;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/widget/AutoCompleteTextView;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;->val$nameField:Landroid/widget/AutoCompleteTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;->val$nameField:Landroid/widget/AutoCompleteTextView;

    invoke-virtual {p1}, Landroid/widget/AutoCompleteTextView;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    const/4 v1, 0x1

    if-nez p2, :cond_27

    const-string p2, "atsuvsoe"

    const-string p2, "autosave"

    const/4 v1, 0x3

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v1, 0x7

    if-nez p2, :cond_27

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPreset(Ljava/lang/String;)V

    const/4 v1, 0x1

    goto :goto_3b

    :cond_27
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x4

    const p2, 0x7f0c010a

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x6

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    const/4 v1, 0x6

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_3b
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.MainActivity$3)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onBackPressed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x3

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const-string p2, "exitedByUser"

    const/4 v0, 0x5

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    const/4 v1, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x0

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$301(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass30 (com.imaginstudio.imagetools.pixellab.MainActivity$30)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentTextAsStyle()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$text:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->val$text:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 10

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x3e8

    const/4 v6, 0x5

    div-long/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object p1

    new-instance v3, Ljava/io/File;

    const/4 v6, 0x6

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x0

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    const/4 v6, 0x2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, "/pixelLab/textstyles/"

    const/4 v6, 0x4

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    const-string p2, "apsa.tdba"

    const-string p2, "data.plab"

    invoke-direct {v4, v3, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p2, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v6, 0x0

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    const/4 v6, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/res"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v6, 0x4

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->val$text:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v6, 0x7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    new-instance v5, Landroid/app/ProgressDialog;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v6, 0x3

    invoke-direct {v5, p1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const p2, 0x7f0c014e

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    invoke-virtual {v5}, Landroid/app/ProgressDialog;->show()V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    move-object v0, p1

    move-object v1, p0

    const/4 v6, 0x3

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;Landroid/os/Bundle;Ljava/io/File;Ljava/io/File;Landroid/app/ProgressDialog;)V

    invoke-static {p1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass30.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$30$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

.field final synthetic val$bundleSave:Landroid/os/Bundle;

.field final synthetic val$pr:Landroid/app/ProgressDialog;

.field final synthetic val$whereToSaveStyleData:Ljava/io/File;

.field final synthetic val$whereToSaveStyleDir:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;Landroid/os/Bundle;Ljava/io/File;Ljava/io/File;Landroid/app/ProgressDialog;)V
    .registers 6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$bundleSave:Landroid/os/Bundle;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$whereToSaveStyleDir:Ljava/io/File;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$whereToSaveStyleData:Ljava/io/File;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$pr:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 6

    :try_start_0
    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    const/4 v4, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$bundleSave:Landroid/os/Bundle;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$whereToSaveStyleDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x7

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v4, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$whereToSaveStyleDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    const/4 v4, 0x0

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v4, 0x1

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/pixelLab/textstyles"

    const/4 v4, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putNoMediaHere(Ljava/io/File;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$bundleSave:Landroid/os/Bundle;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToJSON(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_64

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x2

    new-instance v1, Ljava/io/FileWriter;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$whereToSaveStyleData:Ljava/io/File;

    const/4 v4, 0x6

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    new-instance v2, Ljava/io/BufferedWriter;

    invoke-direct {v2, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    const/4 v4, 0x4

    invoke-virtual {v2, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_64} :catch_67

    :cond_64
    const/4 v4, 0x1

    const/4 v0, 0x1

    goto :goto_68

    :catch_67
    const/4 v0, 0x0

    :goto_68
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$1;

    const/4 v4, 0x7

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    const/4 v4, 0x3

    if-nez v0, :cond_79

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$whereToSaveStyleDir:Ljava/io/File;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    :cond_79
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;Z)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass30.AnonymousClass1.C00061 (com.imaginstudio.imagetools.pixellab.MainActivity$30$1$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 6

    :try_start_0
    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Ljava/io/FileOutputStream;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$whereToSaveStyleDir:Ljava/io/File;

    const-string v3, "thumb"

    const/4 v4, 0x6

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->val$text:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v1

    const/4 v4, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    const/4 v4, 0x7

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x5

    const/16 v3, 0x19

    const/4 v4, 0x2

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v3

    invoke-static {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->renderPreview(Landroid/os/Bundle;Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/4 v4, 0x1

    const/16 v3, 0x64

    invoke-virtual {v1, v2, v3, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_39} :catch_3a

    goto :goto_3e

    :catch_3a
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3e
    const/4 v4, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass30.AnonymousClass1.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.MainActivity$30$1$2)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

.field final synthetic val$finalDone:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;Z)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->val$finalDone:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    const/4 v2, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_4e

    const/4 v2, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->val$finalDone:Z

    const/4 v2, 0x4

    if-nez v0, :cond_25

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    const/4 v2, 0x3

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f0c00dd

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(I)V

    goto :goto_34

    :cond_25
    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    const/4 v2, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f0c0108

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(I)V

    :goto_34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$pr:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_4e

    const/4 v2, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    const/4 v2, 0x4

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$pr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    const/4 v2, 0x3

    if-eqz v0, :cond_4e

    :try_start_47
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30$1;->val$pr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_4e} :catch_4e

    :catch_4e
    :cond_4e
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass31 (com.imaginstudio.imagetools.pixellab.MainActivity$31)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$requestCode:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;->val$requestCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;->val$requestCode:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doPickGalleryImage(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass32 (com.imaginstudio.imagetools.pixellab.MainActivity$32)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->activityResultLogic(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$data:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/content/Intent;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->val$data:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_60

    const/4 v3, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x4

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->val$data:Landroid/content/Intent;

    const/4 v3, 0x0

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "ersepqoxotdtu"

    const-string v2, "quoteExported"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;Z)V

    const/high16 v1, 0x3f400000    # 0.75f

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v2

    const/4 v3, 0x3

    int-to-float v2, v2

    mul-float v2, v2, v1

    const/4 v3, 0x1

    float-to-int v1, v2

    const/4 v3, 0x1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setMax(F)V

    const/4 v3, 0x6

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTextAlign(I)V

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;

    const/4 v3, 0x3

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->post(Ljava/lang/Runnable;)Z

    :cond_60
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass32.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$32$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;

.field final synthetic val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    const/4 v4, 0x0

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    const/4 v4, 0x4

    div-float/2addr v1, v2

    const/4 v4, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v4, 0x2

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v3, v3

    const/4 v4, 0x7

    div-float/2addr v3, v2

    const/4 v4, 0x5

    sub-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v4, 0x7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v4, 0x5

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v3, v3

    const/4 v4, 0x0

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass33 (com.imaginstudio.imagetools.pixellab.MainActivity$33)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->activityResultLogic(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$quoteAdd:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->val$quoteAdd:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->val$quoteAdd:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass34 (com.imaginstudio.imagetools.pixellab.MainActivity$34)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->activityResultLogic(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$quoteAdd:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->val$quoteAdd:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 p2, 0x5

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->val$quoteAdd:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass35 (com.imaginstudio.imagetools.pixellab.MainActivity$35)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->activityResultLogic(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$forText:Z

.field final synthetic val$textureImagePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;ZLjava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->val$forText:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->val$textureImagePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cropDone(Landroid/graphics/RectF;IZZZ[I)V
    .registers 14

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->val$forText:Z

    const/4 p6, -0x1

    if-eqz p3, :cond_55

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v6, 0x1

    iget p3, p3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v6, 0x6

    if-eq p3, p6, :cond_a0

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p6, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p6}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object p6

    const/4 v6, 0x3

    invoke-virtual {p3, p6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v6, 0x7

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v6, 0x6

    iget-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v6, 0x4

    iget-object p6, p6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v6, 0x0

    iget p6, p6, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v6, 0x5

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    const/4 v6, 0x5

    invoke-interface {p3, p6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    const/4 v6, 0x3

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->val$textureImagePath:Ljava/lang/String;

    const/4 v6, 0x6

    invoke-direct {v1, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    move v2, p2

    move-object v3, p1

    move-object v3, p1

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setNewTextureSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILandroid/graphics/RectF;ZZ)V

    const/4 v6, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 p2, 0x31

    const/4 v6, 0x2

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    goto :goto_a0

    :cond_55
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget p3, p3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq p3, p6, :cond_a0

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p6, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v6, 0x6

    invoke-virtual {p6}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p6

    const/4 v6, 0x5

    invoke-virtual {p3, p6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrShapeState(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v6, 0x6

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v6, 0x2

    iget-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v6, 0x7

    iget-object p6, p6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget p6, p6, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    const/4 v6, 0x2

    invoke-interface {p3, p6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    move-object v0, p3

    const/4 v6, 0x6

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->val$textureImagePath:Ljava/lang/String;

    invoke-direct {v1, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    move v2, p2

    move v2, p2

    move-object v3, p1

    move-object v3, p1

    move v4, p4

    move v5, p5

    move v5, p5

    const/4 v6, 0x2

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewTextureSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILandroid/graphics/RectF;ZZ)V

    const/4 v6, 0x0

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 p2, 0x55

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    :cond_a0
    :goto_a0
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass36 (com.imaginstudio.imagetools.pixellab.MainActivity$36)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->activityResultLogic(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$selectedBGImagePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->val$selectedBGImagePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cropDone(Landroid/graphics/RectF;IZZZ[I)V
    .registers 9

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setCircular(Z)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x6

    invoke-virtual {p3, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipH(Z)V

    const/4 v1, 0x1

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x1

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x4

    invoke-virtual {p3, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipV(Z)V

    const/4 v1, 0x7

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    const/4 v1, 0x3

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->val$selectedBGImagePath:Ljava/lang/String;

    invoke-virtual {p3, p4, p5, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAsBitmap(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/RectF;I)V

    const/4 v1, 0x0

    const/4 p1, 0x1

    if-eqz p6, :cond_44

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x0

    const/4 p3, 0x0

    const/4 v1, 0x0

    aget p3, p6, p3

    aget p4, p6, p1

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p5

    invoke-virtual {p2, p3, p4, p1, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setForcedDims(IIZLandroid/content/Context;)V

    :cond_44
    const/4 v1, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass37 (com.imaginstudio.imagetools.pixellab.MainActivity$37)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->activityResultLogic(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$selectedBGImagePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->val$selectedBGImagePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cropDone(Landroid/graphics/RectF;IZZZ[I)V
    .registers 9

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setCircular(Z)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x6

    invoke-virtual {p3, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipH(Z)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x2

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x4

    invoke-virtual {p3, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipV(Z)V

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->val$selectedBGImagePath:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {p3, p4, p5, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAsBitmap(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/RectF;I)V

    const/4 p1, 0x2

    const/4 p1, 0x1

    const/4 v1, 0x0

    if-eqz p6, :cond_41

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 p3, 0x0

    aget p3, p6, p3

    aget p4, p6, p1

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p5

    invoke-virtual {p2, p3, p4, p1, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setForcedDims(IIZLandroid/content/Context;)V

    :cond_41
    const/4 v1, 0x4

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass38 (com.imaginstudio.imagetools.pixellab.MainActivity$38)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showCropForCurrentShape()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$selectedShapeId:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;->val$selectedShapeId:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cropDone(Landroid/graphics/RectF;IZZZ[I)V
    .registers 14

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v6, 0x5

    iget-object p6, p6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v6, 0x4

    iget-object p6, p6, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;->val$selectedShapeId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v6, 0x1

    invoke-interface {p6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p6

    const/4 v6, 0x2

    check-cast p6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz p6, :cond_3b

    move-object v0, p6

    move-object v0, p6

    move-object v1, p1

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->compareCrop(Landroid/graphics/RectF;IZZZ)Z

    move-result v0

    const/4 v6, 0x4

    if-nez v0, :cond_3b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v6, 0x6

    invoke-virtual {v0, p6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrShapeState(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    move-object v0, p6

    move-object v1, p1

    const/4 v6, 0x3

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setCrop(Landroid/graphics/RectF;IZZZ)V

    :cond_3b
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass39 (com.imaginstudio.imagetools.pixellab.MainActivity$39)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$data:Landroid/content/Intent;

.field final synthetic val$requestCode:I

.field final synthetic val$resultCode:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;IILandroid/content/Intent;)V
    .registers 5

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->val$requestCode:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->val$resultCode:I

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->val$data:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->val$requestCode:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->val$resultCode:I

    const/4 v4, 0x7

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;->val$data:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->activityResultLogic(IILandroid/content/Intent;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass4 (com.imaginstudio.imagetools.pixellab.MainActivity$4)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/gun0912/tedpermission/PermissionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$doOnGranted:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;->val$doOnGranted:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPermissionDenied(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x3

    const v0, 0x7f0c014f

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    const/4 v2, 0x1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 v2, 0x6

    return-void
.end method

.method public onPermissionGranted()V
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;->val$doOnGranted:Ljava/lang/Runnable;

    if-eqz v0, :cond_8

    const/4 v1, 0x7

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    :cond_8
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass40 (com.imaginstudio.imagetools.pixellab.MainActivity$40)
.class final Lcom/imaginstudio/imagetools/pixellab/MainActivity$40;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->trimCache()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$presetsDir:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$40;->val$presetsDir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    const/4 v2, 0x6

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$40;->val$presetsDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x6

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x3

    const-string v0, "deleted"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass41 (com.imaginstudio.imagetools.pixellab.MainActivity$41)
.class final Lcom/imaginstudio/imagetools/pixellab/MainActivity$41;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->trimCache()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$stylesDir:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$41;->val$stylesDir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Ljava/io/File;

    const/4 v2, 0x0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$41;->val$stylesDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x2

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x5

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x5

    const-string v0, "deleted"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x4

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    const/4 v2, 0x0

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass42 (com.imaginstudio.imagetools.pixellab.MainActivity$42)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->askResetGrid()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$l:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/widget/LinearLayout;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;->val$l:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;->val$l:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    const v0, 0x7f0800fa

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/4 v2, 0x7

    check-cast p2, Landroid/widget/EditText;

    check-cast p2, Landroid/widget/EditText;

    const/4 v2, 0x0

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    const/4 v2, 0x5

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;->val$l:Landroid/widget/LinearLayout;

    const v1, 0x7f0800fb

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v2, 0x1

    check-cast v0, Landroid/widget/EditText;

    check-cast v0, Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    const/4 v2, 0x3

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->startNewFromDialog(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass43 (com.imaginstudio.imagetools.pixellab.MainActivity$43)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->askPositionGrid()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;->val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;->val$label:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    const/4 v0, 0x5

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    const/4 v0, 0x3

    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    const/4 v0, 0x5

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass44 (com.imaginstudio.imagetools.pixellab.MainActivity$44)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->askPositionGrid()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$slider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;->val$slider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/4 v1, 0x2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;->val$slider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p2

    const/4 v1, 0x5

    int-to-float p2, p2

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setCurrentMarkerPosition(F)V

    const/4 v1, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass45 (com.imaginstudio.imagetools.pixellab.MainActivity$45)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/FilenameFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openAutoSaveDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$autoSavePath:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;->val$autoSavePath:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;Ljava/lang/String;)Z
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_31

    new-instance p1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;->val$autoSavePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x7

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x3

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    const-string v0, "valid"

    invoke-direct {p1, p2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_31

    const/4 p1, 0x1

    const/4 v2, 0x2

    goto :goto_32

    :cond_31
    const/4 p1, 0x0

    :goto_32
    const/4 v2, 0x5

    return p1
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass46 (com.imaginstudio.imagetools.pixellab.MainActivity$46)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openAutoSaveDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$autoSavePath:Ljava/lang/String;

.field final synthetic val$autoSaves:[Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;[Ljava/lang/String;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->val$autoSavePath:Ljava/lang/String;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->val$autoSaves:[Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v0, 0x7f0c007c

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x6

    const v0, 0x7f0c007d

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;

    invoke-direct {v0, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;I)V

    const p2, 0x1040013

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const p2, 0x1040009

    const/4 v0, 0x2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass46.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$46$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;

.field final synthetic val$item:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;->val$item:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 6

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->val$autoSavePath:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    const/4 v2, 0x7

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;->val$autoSaves:[Ljava/lang/String;

    const/4 v2, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46$1;->val$item:I

    aget-object v0, v0, v1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v2, 0x1

    const/4 v0, 0x0

    const/4 v2, 0x6

    invoke-virtual {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromFile(Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass47 (com.imaginstudio.imagetools.pixellab.MainActivity$47)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setScreenContent(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$savedInstanceState:Landroid/os/Bundle;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/os/Bundle;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;->val$savedInstanceState:Landroid/os/Bundle;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;->val$savedInstanceState:Landroid/os/Bundle;

    if-eqz v0, :cond_c

    const/4 v2, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->recreatePreview(Landroid/os/Bundle;)V

    :cond_c
    const/4 v2, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass48 (com.imaginstudio.imagetools.pixellab.MainActivity$48)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hideLayers()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 4

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v1, 0x4

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v1, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    const/4 v1, 0x5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->disable()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 3

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass49 (com.imaginstudio.imagetools.pixellab.MainActivity$49)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exportImage(IILandroid/graphics/Bitmap$CompressFormat;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$canvas:Landroid/graphics/Canvas;

.field final synthetic val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

.field final synthetic val$finalTextLayer:Landroid/graphics/Bitmap;

.field final synthetic val$format:Landroid/graphics/Bitmap$CompressFormat;

.field final synthetic val$pr:Landroid/app/ProgressDialog;

.field final synthetic val$share:Z

.field final synthetic val$shareTo:Ljava/lang/String;

.field final synthetic val$wantedOutputHeight:I

.field final synthetic val$wantedOutputWidth:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/graphics/Canvas;Landroid/app/ProgressDialog;Landroid/graphics/Bitmap;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;Landroid/graphics/Bitmap$CompressFormat;ZLjava/lang/String;II)V
    .registers 11

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$canvas:Landroid/graphics/Canvas;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$pr:Landroid/app/ProgressDialog;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$finalTextLayer:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    iput-boolean p7, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$share:Z

    iput-object p8, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$shareTo:Ljava/lang/String;

    iput p9, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$wantedOutputWidth:I

    iput p10, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$wantedOutputHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$1800(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;)V
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->doAfterDone()V

    const/4 v0, 0x4

    return-void
.end method

.method static synthetic access$2100(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;Ljava/io/File;)V
    .registers 3

    const/4 v0, 0x2

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->putInGalleryAndShare(Ljava/io/File;)V

    return-void
.end method

.method private doAfterDone()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$pr:Landroid/app/ProgressDialog;

    const/4 v3, 0x0

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x4

    const/4 v1, 0x0

    const/4 v3, 0x7

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setRenderMode(ZF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x5

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->redrawAll()V

    const/4 v3, 0x0

    return-void
.end method

.method private getWhereToSave()Ljava/io/File;
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v4, 0x6

    new-instance v1, Ljava/text/SimpleDateFormat;

    const/4 v4, 0x2

    const-string v2, "yssdy_MsMmyHyHd"

    const-string v2, "yyyyMMdd_HHmmss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/Date;

    const/4 v4, 0x1

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    const/4 v4, 0x2

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/4 v4, 0x5

    if-ne v1, v2, :cond_28

    const-string v1, ".png"

    goto :goto_2b

    :cond_28
    const/4 v4, 0x0

    const-string v1, ".jpg"

    :goto_2b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    const/4 v4, 0x4

    new-instance v2, Ljava/lang/StringBuilder;

    const/4 v4, 0x7

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    const/4 v4, 0x7

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "iplmLxba"

    const-string v3, "pixelLab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x4

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v2
.end method

.method private putInGalleryAndShare(Ljava/io/File;)V
    .registers 11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "image/"

    const/4 v8, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v8, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/4 v8, 0x0

    if-ne v1, v2, :cond_17

    const-string v1, "png"

    const/4 v8, 0x0

    goto :goto_1a

    :cond_17
    const/4 v8, 0x0

    const-string v1, "jpg"

    :goto_1a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v8, 0x1

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    new-array v4, v2, [Ljava/lang/String;

    aput-object v0, v4, v5

    const/4 v5, 0x0

    const/4 v8, 0x1

    invoke-static {v1, v3, v4, v5}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    const/4 v8, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const-string v3, "com.imaginstudio.imagetools.pixellab.fileprovider"

    const/4 v8, 0x1

    invoke-static {v1, v3, p1}, Landroid/support/v4/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    const/4 v8, 0x4

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$share:Z

    const/4 v3, 0x3

    const-string v4, ""

    const-string v4, ""

    const/16 v5, 0x15

    const-string v6, "android.intent.extra.STREAM"

    const-string v7, "android.intent.action.SEND"

    const/4 v8, 0x4

    if-eqz v1, :cond_91

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$shareTo:Ljava/lang/String;

    if-nez v1, :cond_91

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x2

    const/high16 v7, 0x80000

    const/4 v8, 0x7

    invoke-virtual {v1, v7}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v6, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v8, 0x7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v0, v5, :cond_79

    invoke-static {v4, p1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    const/4 v8, 0x0

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_79
    const/4 v8, 0x0

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/4 v8, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v8, 0x3

    const v0, 0x7f0c0101

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/4 v8, 0x6

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_d6

    :cond_91
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$share:Z

    const/4 v8, 0x6

    if-eqz v1, :cond_d6

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v7}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v8, 0x5

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.TEXT"

    const-string v7, "made using PixelLab"

    invoke-virtual {v1, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v6, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v8, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$shareTo:Ljava/lang/String;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-gt v0, v5, :cond_c1

    const/4 v8, 0x4

    invoke-static {v4, p1}, Landroid/content/ClipData;->newRawUri(Ljava/lang/CharSequence;Landroid/net/Uri;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :cond_c1
    :try_start_c1
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v8, 0x5

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_c7
    .catch Landroid/content/ActivityNotFoundException; {:try_start_c1 .. :try_end_c7} :catch_c8

    goto :goto_d6

    :catch_c8
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v0, 0x7f0c00d2

    const/4 v8, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v8, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    :cond_d6
    :goto_d6
    return-void
.end method

.method private saveBitmapToStorage(Landroid/graphics/Bitmap;Ljava/io/File;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    const/16 v0, 0x64

    :try_start_2
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$wantedOutputWidth:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$wantedOutputHeight:I

    const/4 v4, 0x1

    const/4 v4, 0x1

    invoke-static {p1, v2, v3, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v2

    const/4 v5, 0x5

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v2, v3, v0, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_17
    .catch Ljava/lang/Throwable; {:try_start_2 .. :try_end_17} :catch_18

    goto :goto_24

    :catch_18
    const/4 v5, 0x3

    new-instance v1, Ljava/io/FileOutputStream;

    const/4 v5, 0x5

    invoke-direct {v1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, p2, v0, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    :goto_24
    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 5

    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    const/4 v3, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->draw(Landroid/graphics/Canvas;)V

    :cond_1e
    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getVisibility()I

    move-result v0

    if-nez v0, :cond_34

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x2

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$canvas:Landroid/graphics/Canvas;

    const/4 v3, 0x5

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->draw(Landroid/graphics/Canvas;)V

    :cond_34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVisibility()I

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->draw(Landroid/graphics/Canvas;)V
    :try_end_50
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_50} :catch_72

    :cond_50
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$2;

    const/4 v3, 0x1

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    const/4 v0, 0x1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->getWhereToSave()Ljava/io/File;

    move-result-object v1

    :try_start_5e
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$finalTextLayer:Landroid/graphics/Bitmap;

    const/4 v3, 0x3

    invoke-direct {p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->saveBitmapToStorage(Landroid/graphics/Bitmap;Ljava/io/File;)V
    :try_end_64
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_64} :catch_66

    const/4 v3, 0x1

    goto :goto_69

    :catch_66
    move-exception v0

    const/4 v3, 0x1

    const/4 v0, 0x0

    :goto_69
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;

    invoke-direct {v2, p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;ZLjava/io/File;)V

    invoke-static {v2}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void

    :catch_72
    move-exception v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;)V

    const/4 v3, 0x7

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass49.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$49$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    const/4 v3, 0x0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    const/4 v3, 0x1

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f0c0168

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x7

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->access$1800(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass49.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.MainActivity$49$2)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    const/4 v4, 0x4

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$pr:Landroid/app/ProgressDialog;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f0c0057

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;Ljava/lang/String;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass49.AnonymousClass3 (com.imaginstudio.imagetools.pixellab.MainActivity$49$3)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

.field final synthetic val$finalSavingDone:Z

.field final synthetic val$whereToSave:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;ZLjava/io/File;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->val$finalSavingDone:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->val$whereToSave:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->access$1800(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;)V

    const/4 v3, 0x0

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->val$finalSavingDone:Z

    const/4 v3, 0x7

    if-eqz v0, :cond_3f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    const/4 v3, 0x7

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    const/4 v3, 0x1

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x7

    const v2, 0x7f0c0100

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    const/4 v3, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->val$whereToSave:Ljava/io/File;

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->access$2100(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;Ljava/io/File;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    const/4 v3, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    goto :goto_53

    :cond_3f
    const/4 v3, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f0c00db

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    :goto_53
    const/4 v3, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass5 (com.imaginstudio.imagetools.pixellab.MainActivity$5)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$5;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 2

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->trimCache()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass50 (com.imaginstudio.imagetools.pixellab.MainActivity$50)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromAsset(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$presetDir:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->val$presetDir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    const-string v6, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x3

    const/4 v2, 0x0

    :try_start_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v6, 0x2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->val$presetDir:Ljava/lang/String;

    const/4 v6, 0x7

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x4

    const-string v4, "/data.plab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v6, 0x7

    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/4 v6, 0x5

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v4, 0x400

    new-array v4, v4, [C

    :goto_3a
    invoke-virtual {v3, v4}, Ljava/io/BufferedReader;->read([C)I

    move-result v5

    if-lez v5, :cond_44

    invoke-virtual {v0, v4, v1, v5}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;
    :try_end_43
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_43} :catch_56

    goto :goto_3a

    :cond_44
    :try_start_44
    const/4 v6, 0x2

    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x1

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_4f
    .catch Lorg/json/JSONException; {:try_start_44 .. :try_end_4f} :catch_51
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_4f} :catch_56

    move-object v2, v3

    goto :goto_5b

    :catch_51
    move-exception v0

    :try_start_52
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_55
    .catch Ljava/io/IOException; {:try_start_52 .. :try_end_55} :catch_56

    goto :goto_5b

    :catch_56
    move-exception v0

    const/4 v6, 0x0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_5b
    :try_start_5b
    const/4 v6, 0x2

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_60
    .catch Lorg/json/JSONException; {:try_start_5b .. :try_end_60} :catch_9a

    if-eqz v0, :cond_98

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v6, 0x7

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    const/4 v6, 0x4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->disable()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v6, 0x0

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->enableLayers(Z)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->resetAll()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v6, 0x0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setScreenContent(Landroid/os/Bundle;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v0, :cond_98

    const/4 v6, 0x6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/4 v6, 0x4

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V

    :cond_98
    const/4 v6, 0x6

    return-void

    :catch_9a
    move-exception v0

    const/4 v6, 0x1

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass51 (com.imaginstudio.imagetools.pixellab.MainActivity$51)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromAsset(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$doAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;->val$doAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;->val$doAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass52 (com.imaginstudio.imagetools.pixellab.MainActivity$52)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromFile(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$presetDir:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$presetDir:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$presetDir:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x3

    const-string v2, "/data.plab"

    const/4 v4, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fileJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    const/4 v4, 0x7

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$presetDir:Ljava/lang/String;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    move-result-object v0

    const/4 v4, 0x7

    if-eqz v0, :cond_78

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x2

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->disable()V

    const/4 v4, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x0

    const/4 v4, 0x5

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->enableLayers(Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v4, 0x0

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->resetAll()V

    const/4 v4, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$presetDir:Ljava/lang/String;

    const-string v3, "/autosave/"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v4, 0x7

    if-nez v1, :cond_5c

    const/4 v4, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$presetDir:Ljava/lang/String;

    const-string v3, "projectDir"

    invoke-virtual {v0, v3, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setScreenContent(Landroid/os/Bundle;)V

    const/4 v4, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x6

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v0, :cond_78

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x1

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/4 v1, 0x5

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V

    :cond_78
    const/4 v4, 0x0

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass53 (com.imaginstudio.imagetools.pixellab.MainActivity$53)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromFile(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$doAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;->val$doAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;->val$doAction:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass54 (com.imaginstudio.imagetools.pixellab.MainActivity$54)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPresetOverwrite(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$bundleSave:Landroid/os/Bundle;

.field final synthetic val$chosenName:Ljava/lang/String;

.field final synthetic val$pr:Landroid/app/ProgressDialog;

.field final synthetic val$whereToSavePresetDir:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/File;Landroid/app/ProgressDialog;)V
    .registers 6

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$bundleSave:Landroid/os/Bundle;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$chosenName:Ljava/lang/String;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$whereToSavePresetDir:Ljava/io/File;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$pr:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 5

    :try_start_0
    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$bundleSave:Landroid/os/Bundle;

    const/4 v3, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$chosenName:Ljava/lang/String;

    const/4 v3, 0x6

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveJson(Landroid/os/Bundle;Ljava/lang/String;)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_d} :catch_f

    const/4 v0, 0x1

    goto :goto_10

    :catch_f
    const/4 v0, 0x0

    :goto_10
    const/4 v3, 0x0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$1;

    const/4 v3, 0x1

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    const/4 v3, 0x6

    if-nez v0, :cond_22

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$whereToSavePresetDir:Ljava/io/File;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    :cond_22
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;Z)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass54.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$54$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    const/4 v4, 0x3

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x7

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    const/4 v4, 0x5

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    const/4 v4, 0x6

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    const/4 v4, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/pixelLab/presets/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$chosenName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :try_start_37
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const/4 v4, 0x0

    const-string v3, "bhsmu"

    const-string v3, "thumb"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 v4, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveAPreview()Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v4, 0x4

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_57
    .catch Ljava/io/FileNotFoundException; {:try_start_37 .. :try_end_57} :catch_58

    goto :goto_5d

    :catch_58
    move-exception v0

    const/4 v4, 0x1

    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_5d
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass54.AnonymousClass2 (com.imaginstudio.imagetools.pixellab.MainActivity$54$2)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

.field final synthetic val$finalDone:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;Z)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->val$finalDone:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_86

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->val$finalDone:Z

    const/4 v4, 0x1

    const/4 v1, 0x0

    if-nez v0, :cond_2f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f0c00dd

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    const/4 v4, 0x4

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_4c

    :cond_2f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    const/4 v4, 0x0

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f0c0108

    const/4 v4, 0x5

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x4

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_4c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->presetsChanged()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v4, 0x0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;)V

    const/4 v4, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$pr:Landroid/app/ProgressDialog;

    const/4 v4, 0x3

    if-eqz v0, :cond_7e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$pr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_7e

    :try_start_75
    const/4 v4, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->val$pr:Landroid/app/ProgressDialog;

    const/4 v4, 0x6

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_7e} :catch_7e

    :catch_7e
    :cond_7e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    :cond_86
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass54.AnonymousClass2.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$54$2$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->doInUIThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    const/4 v1, 0x2

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v1, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->redrawAll()V

    const/4 v1, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass55 (com.imaginstudio.imagetools.pixellab.MainActivity$55)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPreset(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$chosenName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;->val$chosenName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x0

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;->val$chosenName:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass56 (com.imaginstudio.imagetools.pixellab.MainActivity$56)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showProjectBrowser(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$pickPLP:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Z)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;->val$pickPLP:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadProject(Ljava/lang/String;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x4

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromFile(Ljava/lang/String;Z)V

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;->val$pickPLP:Z

    if-eqz p1, :cond_12

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->presetsChanged()V

    :cond_12
    return-void
.end method

.method public removeProject(Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removePreset(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->presetsChanged()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass57 (com.imaginstudio.imagetools.pixellab.MainActivity$57)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createSaveMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v4, 0x3

    if-nez v0, :cond_37

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x6

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    const-string v3, "/"

    const/4 v4, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    const/4 v4, 0x1

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    :cond_37
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass58 (com.imaginstudio.imagetools.pixellab.MainActivity$58)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createSaveMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 v1, 0x4c

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass59 (com.imaginstudio.imagetools.pixellab.MainActivity$59)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createSaveMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showExportDialog()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass6 (com.imaginstudio.imagetools.pixellab.MainActivity$6)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x0

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass60 (com.imaginstudio.imagetools.pixellab.MainActivity$60)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass61 (com.imaginstudio.imagetools.pixellab.MainActivity$61)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const-string v4, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x6

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v4, 0x5

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v4, 0x4

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x4

    invoke-static {v3}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object v3

    const/4 v4, 0x7

    invoke-virtual {v3, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass62 (com.imaginstudio.imagetools.pixellab.MainActivity$62)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$62;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$62;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$62;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 v1, 0x15

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass63 (com.imaginstudio.imagetools.pixellab.MainActivity$63)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$63;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$63;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$63;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 v1, -0x3c

    const/4 v2, 0x3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    const/4 v2, 0x3

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass64 (com.imaginstudio.imagetools.pixellab.MainActivity$64)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$64;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$64;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$64;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x5

    const/16 v1, 0x1d

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass65 (com.imaginstudio.imagetools.pixellab.MainActivity$65)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 v1, -0x1e

    const/4 v2, 0x5

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    const/4 v2, 0x2

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass66 (com.imaginstudio.imagetools.pixellab.MainActivity$66)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$66;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$66;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$66;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 v1, 0x1f

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    const/4 v2, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass67 (com.imaginstudio.imagetools.pixellab.MainActivity$67)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$67;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$67;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$67;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass68 (com.imaginstudio.imagetools.pixellab.MainActivity$68)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$68;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$68;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$68;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x2

    const/16 v1, 0x20

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    const/4 v2, 0x6

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass69 (com.imaginstudio.imagetools.pixellab.MainActivity$69)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$69;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$69;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$69;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showExportDialog()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass7 (com.imaginstudio.imagetools.pixellab.MainActivity$7)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$7;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x2

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass70 (com.imaginstudio.imagetools.pixellab.MainActivity$70)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$70;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$70;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$70;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 v1, 0x41

    const/4 v2, 0x7

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass71 (com.imaginstudio.imagetools.pixellab.MainActivity$71)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$71;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$71;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$71;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_1a

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$71;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x6

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->show()V

    goto :goto_27

    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$71;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f0c00d8

    const/4 v3, 0x2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    :goto_27
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass72 (com.imaginstudio.imagetools.pixellab.MainActivity$72)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 7

    :try_start_0
    const-string v5, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f0c01c5

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x7

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/4 v5, 0x3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1d} :catch_1d

    :catch_1d
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass73 (com.imaginstudio.imagetools.pixellab.MainActivity$73)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$73;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$73;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$73;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openAutoSaveDialog()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass74 (com.imaginstudio.imagetools.pixellab.MainActivity$74)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showProjectBrowser(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass75 (com.imaginstudio.imagetools.pixellab.MainActivity$75)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$75;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$75;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$75;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass76 (com.imaginstudio.imagetools.pixellab.MainActivity$76)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x6

    const v1, 0x7f0c00df

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v3, 0x7

    const v1, 0x7f0c007c

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x1040009

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;)V

    const v2, 0x1040013

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass76.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$76$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$76$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const-string p2, "exitedByUser"

    const/4 v1, 0x5

    const/4 v0, 0x1

    const/4 v1, 0x4

    invoke-virtual {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    const/4 v1, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->finish()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass77 (com.imaginstudio.imagetools.pixellab.MainActivity$77)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

.field final synthetic val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V
    .registers 4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_1e

    const/4 v3, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    const/4 v3, 0x2

    if-eqz p1, :cond_1e

    const/4 v3, 0x7

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_1e
    const/4 v3, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_39

    const/4 v3, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    const/4 v3, 0x3

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_39

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_39
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_53

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_53

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_53
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x7

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    const/4 v3, 0x0

    if-eqz p1, :cond_6d

    const/4 v3, 0x5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_6d

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    :cond_6d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v3, 0x1

    if-ne p1, v0, :cond_7f

    const/4 v3, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v3, 0x6

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getSelectedReferences()Ljava/util/ArrayList;

    move-result-object p1

    goto :goto_81

    :cond_7f
    const/4 v3, 0x5

    const/4 p1, 0x0

    :goto_81
    const/4 v3, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->actionDo:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;->val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass78 (com.imaginstudio.imagetools.pixellab.MainActivity$78)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersSelectClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$references:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/util/ArrayList;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->val$references:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v0, 0x0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->startGrouping()V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x5

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v0, 0x5

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->val$references:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mergeObjects(Ljava/util/ArrayList;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->endGrouping()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass79 (com.imaginstudio.imagetools.pixellab.MainActivity$79)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showExportDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 11

    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    const/4 v8, 0x5

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v8, 0x4

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->strToInt(Ljava/lang/String;I)I

    move-result v2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    const/4 v8, 0x0

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    const/4 v8, 0x6

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v8, 0x3

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->strToInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v8, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getSelectedFormat()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v4

    const/4 v8, 0x7

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exportImage(IILandroid/graphics/Bitmap$CompressFormat;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;ZLjava/lang/String;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass8 (com.imaginstudio.imagetools.pixellab.MainActivity$8)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentSelectedType()Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    move-result-object v0

    if-nez v0, :cond_e

    return-void

    :cond_e
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_21

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    if-eqz v1, :cond_21

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;)V

    const/4 v2, 0x5

    goto :goto_33

    :cond_21
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_33

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x6

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, p1}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;)V

    :cond_33
    :goto_33
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass80 (com.imaginstudio.imagetools.pixellab.MainActivity$80)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showExportDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 11

    const-string v8, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    const/4 v8, 0x7

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v8, 0x4

    const/4 v0, 0x1

    const/4 v8, 0x7

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->strToInt(Ljava/lang/String;I)I

    move-result v2

    const/4 v8, 0x1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->strToInt(Ljava/lang/String;I)I

    move-result v3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getSelectedFormat()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v6, 0x1

    const/4 v8, 0x2

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exportImage(IILandroid/graphics/Bitmap$CompressFormat;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;ZLjava/lang/String;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass81 (com.imaginstudio.imagetools.pixellab.MainActivity$81)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showExportDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 10

    const-string v7, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_b8

    const-string p1, ""

    :goto_b
    move-object v6, p1

    const/4 v7, 0x4

    goto :goto_2a

    :pswitch_e
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_whatsapp:Ljava/lang/String;

    const/4 v7, 0x0

    goto :goto_b

    :pswitch_12
    const/4 v7, 0x6

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_twitter:Ljava/lang/String;

    const/4 v7, 0x3

    goto :goto_b

    :pswitch_17
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_tumblr:Ljava/lang/String;

    goto :goto_b

    :pswitch_1a
    const/4 v7, 0x4

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_instagram:Ljava/lang/String;

    const/4 v7, 0x3

    goto :goto_b

    :pswitch_1f
    const/4 v7, 0x0

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_gplus:Ljava/lang/String;

    const/4 v7, 0x1

    goto :goto_b

    :pswitch_24
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_facebook:Ljava/lang/String;

    goto :goto_b

    :pswitch_27
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->packageName_dropbox:Ljava/lang/String;

    goto :goto_b

    :goto_2a
    const/4 p1, 0x0

    const/4 v0, 0x1

    :try_start_2c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v7, 0x2

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const/4 v7, 0x3

    invoke-virtual {v1, v6, p1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_37
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2c .. :try_end_37} :catch_38

    const/4 p1, 0x1

    :catch_38
    if-nez p1, :cond_83

    const/4 v7, 0x5

    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p1, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f0c00d6

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f0c0183

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f0c00dc

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;)V

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v7, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v7, 0x6

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 v7, 0x2

    goto :goto_b6

    :cond_83
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v7, 0x2

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    const/4 v7, 0x3

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v7, 0x7

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->strToInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v7, 0x2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->strToInt(Ljava/lang/String;I)I

    move-result v2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v7, 0x6

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getSelectedFormat()Landroid/graphics/Bitmap$CompressFormat;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    const/4 v5, 0x1

    invoke-virtual/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exportImage(IILandroid/graphics/Bitmap$CompressFormat;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;ZLjava/lang/String;)V

    :goto_b6
    return-void

    nop

    :pswitch_data_b8
    .packed-switch 0x7f0801bd
        :pswitch_27
        :pswitch_24
        :pswitch_1f
        :pswitch_1a
        :pswitch_17
        :pswitch_12
        :pswitch_e
    .end packed-switch
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass81.AnonymousClass1 (com.imaginstudio.imagetools.pixellab.MainActivity$81$1)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$81$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->gallerySaveButton:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    const/4 v0, 0x5

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.AnonymousClass9 (com.imaginstudio.imagetools.pixellab.MainActivity$9)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public zoomReset()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/4 v1, 0x0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V

    return-void
.end method

.method public zoomToggle(Z)V
    .registers 4

    const/4 v1, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/4 v1, 0x6

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toggleZoom(Z)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.MyLicenseCheckerCallback (com.imaginstudio.imagetools.pixellab.MainActivity$MyLicenseCheckerCallback)
.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/vending/licensing/LicenseCheckerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyLicenseCheckerCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method


# virtual methods
.method public allow(I)V
    .registers 3

    const-string v0, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    return-void
.end method

.method public applicationError(I)V
    .registers 3

    const/4 v0, 0x0

    return-void
.end method

.method public dontAllow(I)V
    .registers 4

    const/4 v1, 0x5

    const/16 v0, 0x123

    const/4 v1, 0x1

    if-eq p1, v0, :cond_1e

    const/4 v1, 0x6

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Lcom/google/android/vending/licensing/LicenseChecker;

    move-result-object p1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {p1, v0}, Lcom/google/android/vending/licensing/LicenseChecker;->followLastLicensingUrl(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->finish()V

    :cond_1e
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.MainActivity.ResOp (com.imaginstudio.imagetools.pixellab.MainActivity$ResOp)
.class final enum Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ResOp"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

.field public static final enum fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

.field public static final enum persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v1, 0x0

    const-string v2, "persist"

    invoke-direct {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v2, 0x1

    const-string v3, "fixAbsolute"

    invoke-direct {v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    aput-object v3, v0, v1

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    aput-object v1, v0, v2

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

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

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v1, 0x0

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    const/4 v1, 0x2

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v1, 0x6

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
    .registers 2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v1, 0x3

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank (com.imaginstudio.imagetools.pixellab.-$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->presetsChanged()V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.$$Lambda$MainActivity$TGvja75tyRtsyD6Z7YUN7QyIB7g (com.imaginstudio.imagetools.pixellab.-$$Lambda$MainActivity$TGvja75tyRtsyD6Z7YUN7QyIB7g)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$TGvja75tyRtsyD6Z7YUN7QyIB7g;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/android/billingclient/api/PurchasesUpdatedListener;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$TGvja75tyRtsyD6Z7YUN7QyIB7g;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-void
.end method


# virtual methods
.method public final onPurchasesUpdated(ILjava/util/List;)V
    .registers 5

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$TGvja75tyRtsyD6Z7YUN7QyIB7g;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->lambda$initBilling$1$MainActivity(ILjava/util/List;)V

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.$$Lambda$MainActivity$UOi8kbavHrZUP9dY0nyxTVluDA (com.imaginstudio.imagetools.pixellab.-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field private final synthetic f$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA;->f$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$UOi8kbavHrZUP9d-Y0nyxTVluDA;->f$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->lambda$unlockPremium$2$MainActivity(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v2, 0x1

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.$$Lambda$MainActivity$poEcNELPUyJx6SeogQcB4rtf2xc (com.imaginstudio.imagetools.pixellab.-$$Lambda$MainActivity$poEcNELPUyJx6SeogQcB4rtf2xc)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$poEcNELPUyJx6SeogQcB4rtf2xc;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$poEcNELPUyJx6SeogQcB4rtf2xc;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$MainActivity$poEcNELPUyJx6SeogQcB4rtf2xc;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->lambda$new$0$MainActivity()V

    const/4 v1, 0x7

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw (com.imaginstudio.imagetools.pixellab.-$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw)
.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/-$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw;->f$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->unlockPremium()V

    const/4 v1, 0x4

    return-void
.end method
