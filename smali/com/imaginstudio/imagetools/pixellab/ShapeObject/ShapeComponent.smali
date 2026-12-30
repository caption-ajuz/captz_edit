###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent (com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
.super Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;
    }
.end annotation


# static fields
.field private static final DRAGGING_HANDLE_HEIGHTOR:I = 0x3

.field private static final DRAGGING_HANDLE_RESIZOR:I = 0x0

.field private static final DRAGGING_HANDLE_ROTATE:I = 0x5

.field private static final DRAGGING_HANDLE_WIDTHOR:I = 0x2

.field private static final DRAGGING_WHOLE:I = 0x4

.field public static final FILL_TYPE_COLOR:I = 0x1

.field public static final FILL_TYPE_GRADIENT:I = 0x2

.field public static SHAPE_TYPE_ARROW:I = 0x6

.field public static SHAPE_TYPE_BEZIER:I = 0x4

.field public static SHAPE_TYPE_DRAWING:I = 0x3

.field public static SHAPE_TYPE_GALLERY:I = 0x2

.field public static SHAPE_TYPE_SHAPE:I = 0x5

.field public static SHAPE_TYPE_STICKER:I = 0x1

.field public static final threeD_TYPE_OBLIQUE:I = 0x3

.field public static final threeD_TYPE_PERSPECTIVE:I = 0x1


# instance fields
.field private EmbossAmbient:I

.field private EmbossBevel:I

.field private EmbossEnabled:Z

.field private EmbossHardness:I

.field private EmbossIntensity:I

.field private EmbossLightAngle:I

.field private RotationX:I

.field private RotationY:I

.field SelectListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;

.field absoluteRegion:Landroid/graphics/Rect;

.field public angle:I

.field public arrowDataBundle:Landroid/os/Bundle;

.field public assigned_id_shape:I

.field public bezierMaskBundle:Landroid/os/Bundle;

.field public bezierMaskEnabled:Z

.field public bezierMaskIn:Z

.field private bezierMaskPath:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private bezierMaskRect:Landroid/graphics/RectF;

.field public bezierShapeBundle:Landroid/os/Bundle;

.field bigBallRadius:F

.field private bitmapInRotation:I

.field private bitmapPortion:Landroid/graphics/RectF;

.field private bitmap_3d_cache:Landroid/graphics/Bitmap;

.field private bitmap_cache:Landroid/graphics/Bitmap;

.field private bitmap_emboss:Landroid/graphics/Bitmap;

.field private bitmap_inner_shadow:Landroid/graphics/Bitmap;

.field private bitmap_shadow:Landroid/graphics/Bitmap;

.field private bitmap_stroke:Landroid/graphics/Bitmap;

.field private bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

.field bmpRegion:Landroid/graphics/RectF;

.field boundsToDraw:Landroid/graphics/RectF;

.field brightness:I

.field private circularCrop:Z

.field colorOverlayColor:I

.field colorOverlayEnabled:Z

.field colorOverlayFillType:I

.field colorOverlayGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field contrast:I

.field currBitmap:Landroid/graphics/Bitmap;

.field private currColorFilter:Landroid/graphics/ColorFilter;

.field dX:F

.field dY:F

.field private dragID:I

.field private flipHor:Z

.field private flipVer:Z

.field private final floatPrecision:F

.field private frozen:Z

.field public height_f:F

.field heightor:Landroid/graphics/PointF;

.field private hidden:Z

.field hue:I

.field imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

.field private isSelected:Z

.field private layersListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;

.field private locked:Z

.field private mMatrix:Landroid/graphics/Matrix;

.field private min_height:I

.field private min_width:I

.field private need_redraw:Z

.field oldAngle:I

.field oldHeight:F

.field oldPosX:F

.field oldPosY:F

.field oldWidth:F

.field paint:Landroid/graphics/Paint;

.field paintHandleRotate:Landroid/graphics/Paint;

.field paintHandleRotateBorder:Landroid/graphics/Paint;

.field paintHandles:Landroid/graphics/Paint;

.field paintHandlesBorder:Landroid/graphics/Paint;

.field paintHandlesHighlight:Landroid/graphics/Paint;

.field paintSelected:Landroid/graphics/Paint;

.field paintSelectedBorder:Landroid/graphics/Paint;

.field private perspectiveEnabled:Z

.field public perspectivePoint1:Landroid/graphics/PointF;

.field public perspectivePoint2:Landroid/graphics/PointF;

.field public perspectivePoint3:Landroid/graphics/PointF;

.field public perspectivePoint4:Landroid/graphics/PointF;

.field previousX:F

.field previousY:F

.field public reference:Ljava/lang/String;

.field private removeColorBlur:I

.field private removeColorColors:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;",
            ">;"
        }
    .end annotation
.end field

.field private removeColorEnabled:Z

.field renderMode:Z

.field renderScaleF:F

.field resizor:Landroid/graphics/PointF;

.field rotator:Landroid/graphics/PointF;

.field saturation:I

.field private shadow_color:I

.field private shadow_dx:I

.field private shadow_dy:I

.field private shadow_enabled:Ljava/lang/Boolean;

.field private shadow_inner_color:I

.field private shadow_inner_dx:I

.field private shadow_inner_dy:I

.field private shadow_inner_enabled:Ljava/lang/Boolean;

.field private shadow_inner_radius:I

.field private shadow_padding:I

.field private shadow_radius:F

.field public shapeDataBundle:Landroid/os/Bundle;

.field private shapeOpacity:I

.field private shapeOpacityShadowInclude:Z

.field shapeType:I

.field smallBallRadius:F

.field private strokeColor:I

.field private strokeEnabled:Z

.field private strokeRadius:I

.field private tempDisable3DRots:Z

.field private tempDisablePerspective:Z

.field private tempDisableRot:Z

.field private textureBmb:Landroid/graphics/Bitmap;

.field textureFlipH:Z

.field textureFlipV:Z

.field textureInRot:I

.field private textureMaintainAspect:Z

.field texturePortion:Landroid/graphics/RectF;

.field private textureScale:I

.field private textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

.field threeDDepth:I

.field threeDDepthColorAutomatic:Z

.field threeDDepthColorFill:I

.field threeDDepthDarken:I

.field threeDDepthFillType:I

.field threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field threeDEnabled:Z

.field threeDLightingEnabled:Z

.field threeDLightingIntensity:I

.field threeDLightingShadow:I

.field threeDLightingSpecularHardness:I

.field threeDObliqueAngle:I

.field threeDQuality:I

.field threeDStokeInclude:Z

.field threeDViewType:I

.field tmpCanvas:Landroid/graphics/Canvas;

.field private tmpHidden:Z

.field tmpPointPost:[F

.field tmpPointPre:[F

.field public width_f:F

.field widthor:Landroid/graphics/PointF;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;FFLjava/lang/String;)V
    .registers 15

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->brightness:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->contrast:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saturation:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hue:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v4, 0x0

    invoke-direct {v2, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->texturePortion:Landroid/graphics/RectF;

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureInRot:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipH:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipV:Z

    const/16 v2, 0xa

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureScale:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureMaintainAspect:Z

    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskIn:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeDataBundle:Landroid/os/Bundle;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderScaleF:F

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->circularCrop:Z

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/16 v3, 0x64

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacity:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacityShadowInclude:Z

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationX:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationY:I

    const/high16 v3, 0x447a0000    # 1000.0f

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->floatPrecision:F

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayEnabled:Z

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayFillType:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/high16 v3, -0x10000

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayColor:I

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->mMatrix:Landroid/graphics/Matrix;

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3}, Landroid/graphics/Canvas;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    const/high16 v3, 0x43960000    # 300.0f

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v3, 0x4

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->smallBallRadius:F

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bigBallRadius:F

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_shadow:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_inner_shadow:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_emboss:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossEnabled:Z

    const/16 v3, 0x5a

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossLightAngle:I

    const/16 v3, 0x50

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossIntensity:I

    const/16 v7, 0x46

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossAmbient:I

    const/16 v7, 0x14

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossHardness:I

    const/16 v7, 0x28

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossBevel:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDViewType:I

    const/16 v7, 0x19

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepth:I

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthFillType:I

    const v7, -0xffff01

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorFill:I

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorAutomatic:Z

    const/16 v7, 0x1e

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthDarken:I

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDQuality:I

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDStokeInclude:Z

    const/16 v7, 0x2d

    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingEnabled:Z

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingIntensity:I

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingSpecularHardness:I

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingShadow:I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_enabled:Ljava/lang/Boolean;

    const/high16 v3, 0x41200000    # 10.0f

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_radius:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dx:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dy:I

    const/high16 v3, -0x1000000

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_color:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_enabled:Ljava/lang/Boolean;

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_radius:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dx:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dy:I

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelected:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandles:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectiveEnabled:Z

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v4, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v6, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v6, v6}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v4, v6}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorBlur:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    const-string v2, "0"

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpHidden:Z

    new-array v2, v0, [F

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPre:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPost:[F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->init()V

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setWillNotDraw(Z)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setDrawingCacheEnabled(Z)V

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V
    .registers 13

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->brightness:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->contrast:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saturation:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hue:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x42c80000    # 100.0f

    const/4 v4, 0x0

    invoke-direct {v2, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->texturePortion:Landroid/graphics/RectF;

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureInRot:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipH:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipV:Z

    const/16 v2, 0xa

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureScale:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureMaintainAspect:Z

    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskIn:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeDataBundle:Landroid/os/Bundle;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    const/high16 v6, 0x3f800000    # 1.0f

    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderScaleF:F

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->circularCrop:Z

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/16 v3, 0x64

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacity:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacityShadowInclude:Z

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationX:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationY:I

    const/high16 v3, 0x447a0000    # 1000.0f

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->floatPrecision:F

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayEnabled:Z

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayFillType:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/high16 v3, -0x10000

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayColor:I

    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->mMatrix:Landroid/graphics/Matrix;

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3}, Landroid/graphics/Canvas;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    const/high16 v3, 0x43960000    # 300.0f

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v3, 0x4

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->smallBallRadius:F

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bigBallRadius:F

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_shadow:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_inner_shadow:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_emboss:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossEnabled:Z

    const/16 v1, 0x5a

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossLightAngle:I

    const/16 v1, 0x50

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossIntensity:I

    const/16 v3, 0x46

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossAmbient:I

    const/16 v3, 0x14

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossHardness:I

    const/16 v3, 0x28

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossBevel:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDViewType:I

    const/16 v3, 0x19

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepth:I

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthFillType:I

    const v3, -0xffff01

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorFill:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorAutomatic:Z

    const/16 v3, 0x1e

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthDarken:I

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDQuality:I

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDStokeInclude:Z

    const/16 v3, 0x2d

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingEnabled:Z

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingIntensity:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingSpecularHardness:I

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingShadow:I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_enabled:Ljava/lang/Boolean;

    const/high16 v1, 0x41200000    # 10.0f

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_radius:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dx:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dy:I

    const/high16 v1, -0x1000000

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_color:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_enabled:Ljava/lang/Boolean;

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_radius:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dx:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dy:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelected:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandles:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v5}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    iput-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectiveEnabled:Z

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v4, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v6, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v6, v6}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v4, v6}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorBlur:I

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    const/4 v0, 0x2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    const-string v1, "0"

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpHidden:Z

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPre:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPost:[F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->init()V

    if-nez p3, :cond_1c2

    const-string v0, "shapeReference"

    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1bb

    goto :goto_1c2

    :cond_1bb
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    goto :goto_1c4

    :cond_1c2
    :goto_1c2
    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    :goto_1c4
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setWillNotDraw(Z)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setDrawingCacheEnabled(Z)V

    new-instance p1, Landroid/graphics/Matrix;

    invoke-direct {p1}, Landroid/graphics/Matrix;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyBundle(Landroid/os/Bundle;Z)V

    return-void
.end method

.method private MakeTransparent(Landroid/graphics/Bitmap;)V
    .registers 23

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    mul-int v0, v8, v9

    new-array v10, v0, [I

    const/4 v2, 0x2

    const/4 v2, 0x0

    const/4 v4, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v5, 0x0

    move-object/from16 v0, p1

    move-object/from16 v0, p1

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 v1, 0x3

    const/4 v1, 0x0

    :goto_1f
    if-ge v1, v9, :cond_a4

    const/4 v2, 0x5

    const/4 v2, 0x0

    :goto_23
    if-ge v2, v8, :cond_a0

    mul-int v3, v1, v8

    add-int/2addr v3, v2

    aget v4, v10, v3

    move-object/from16 v7, p0

    iget-object v5, v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_32
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    invoke-static {v4}, Landroid/graphics/Color;->red(I)I

    move-result v15

    invoke-static {v4}, Landroid/graphics/Color;->green(I)I

    move-result v14

    invoke-static {v4}, Landroid/graphics/Color;->blue(I)I

    move-result v13

    invoke-static {v4}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    iget v11, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    invoke-static {v11}, Landroid/graphics/Color;->red(I)I

    move-result v16

    iget v11, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v17

    iget v11, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v18

    iget v11, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    iget v6, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    mul-int v6, v6, v11

    move-object/from16 v11, p0

    move v0, v12

    move v12, v15

    move v12, v15

    move/from16 v19, v13

    move v13, v14

    move-object/from16 v20, v5

    move v5, v14

    move/from16 v14, v19

    move v7, v15

    move v7, v15

    move/from16 v15, v16

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    invoke-direct/range {v11 .. v17}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorDist2(IIIIII)I

    move-result v11

    if-gt v11, v6, :cond_96

    int-to-float v4, v11

    int-to-float v6, v6

    div-float/2addr v4, v6

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float v4, v4, v6

    float-to-int v4, v4

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    move/from16 v4, v19

    invoke-static {v0, v7, v5, v4}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    move v4, v0

    :cond_96
    move-object/from16 v7, p0

    move-object/from16 v5, v20

    goto :goto_32

    :cond_9b
    aput v4, v10, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_23

    :cond_a0
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1f

    :cond_a4
    const/4 v2, 0x3

    const/4 v2, 0x0

    const/4 v4, 0x5

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v5, 0x0

    move-object/from16 v0, p1

    move-object v1, v10

    move v3, v8

    move v6, v8

    move v7, v9

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-void
.end method

.method private applyAlphaToPaint(Landroid/graphics/Paint;)V
    .registers 5

    const-string v2, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacity:I

    const/16 v1, 0x64

    if-eq v0, v1, :cond_17

    const/4 v2, 0x5

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    const/4 v2, 0x2

    div-float/2addr v0, v1

    const/high16 v1, 0x437f0000    # 255.0f

    const/4 v2, 0x4

    mul-float v0, v0, v1

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_17
    return-void
.end method

.method private clipAngle(IZ)I
    .registers 8

    const/4 v0, 0x0

    if-eqz p2, :cond_8

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisable3DRots:Z

    const/4 v4, 0x1

    if-nez v1, :cond_f

    :cond_8
    if-nez p2, :cond_10

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRot:Z

    const/4 v4, 0x1

    if-eqz p2, :cond_10

    :cond_f
    return v0

    :cond_10
    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    if-eqz p2, :cond_2e

    const/16 p2, 0x50

    const/4 v4, 0x5

    const/16 v1, -0x50

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDViewType:I

    const/4 v3, 0x3

    const/4 v4, 0x6

    if-ne v2, v3, :cond_20

    return v0

    :cond_20
    const/4 v0, 0x1

    const/4 v0, 0x1

    if-ne v2, v0, :cond_2e

    if-le p1, p2, :cond_29

    const/16 p1, 0x50

    goto :goto_2e

    :cond_29
    if-ge p1, v1, :cond_2e

    const/4 v4, 0x0

    const/16 p1, -0x50

    :cond_2e
    :goto_2e
    return p1
.end method

.method private colorDist(IIIIII)I
    .registers 33

    move/from16 v0, p1

    int-to-double v0, v0

    const-wide v2, 0x3fd322d0e5604189L    # 0.299

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v0, v2

    move/from16 v6, p2

    int-to-double v6, v6

    const-wide v8, 0x3fe2c8b439581062L    # 0.587

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v6, v8

    add-double/2addr v4, v10

    move/from16 v10, p3

    int-to-double v10, v10

    const-wide v12, 0x3fbd2f1a9fbe76c9L    # 0.114

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v14, v10, v12

    add-double/2addr v4, v14

    double-to-int v4, v4

    const-wide v14, 0x3fc5a1cac083126fL    # 0.169

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v16, v0, v14

    const-wide/high16 v18, 0x4060000000000000L    # 128.0

    const-wide/high16 v18, 0x4060000000000000L    # 128.0

    sub-double v16, v18, v16

    const-wide v20, 0x3fd52f1a9fbe76c9L    # 0.331

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v22, v6, v20

    sub-double v16, v16, v22

    const-wide/high16 v22, 0x3fe0000000000000L    # 0.5

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v24, v10, v22

    add-double v14, v16, v24

    double-to-int v5, v14

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v22

    add-double v0, v0, v18

    const-wide v14, 0x3fdad0e560418937L    # 0.419

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v14

    sub-double/2addr v0, v6

    const-wide v6, 0x3fb4bc6a7ef9db23L    # 0.081

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v6

    sub-double/2addr v0, v10

    double-to-int v0, v0

    move/from16 v1, p4

    int-to-double v10, v1

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v10

    move/from16 v1, p5

    move/from16 v1, p5

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v8, v8, v6

    add-double/2addr v2, v8

    move/from16 v1, p6

    move/from16 v1, p6

    int-to-double v8, v1

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v12, v12, v8

    add-double/2addr v2, v12

    double-to-int v1, v2

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v2, 0x3fc5a1cac083126fL    # 0.169

    const-wide v2, 0x3fc5a1cac083126fL    # 0.169

    mul-double v2, v2, v10

    sub-double v2, v18, v2

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v20, v20, v6

    sub-double v2, v2, v20

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v12, v8, v22

    add-double/2addr v2, v12

    double-to-int v2, v2

    invoke-static {v10, v11}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v10, v10, v22

    add-double v10, v10, v18

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v6, v6, v14

    sub-double/2addr v10, v6

    invoke-static {v8, v9}, Ljava/lang/Double;->isNaN(D)Z

    const-wide v6, 0x3fb4bc6a7ef9db23L    # 0.081

    mul-double v8, v8, v6

    sub-double/2addr v10, v8

    double-to-int v3, v10

    sub-int/2addr v4, v1

    int-to-float v1, v4

    const v4, 0x3fb33333    # 1.4f

    mul-float v4, v4, v1

    mul-float v4, v4, v1

    sub-int/2addr v5, v2

    int-to-float v1, v5

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v1

    mul-float v2, v2, v1

    add-float/2addr v4, v2

    float-to-double v1, v4

    sub-int/2addr v0, v3

    int-to-double v3, v0

    const-wide v5, 0x3fe999999999999aL    # 0.8

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v3

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v5, v5, v3

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v1, v5

    double-to-int v0, v1

    return v0
.end method

.method private colorDist2(IIIIII)I
    .registers 10

    add-int v0, p1, p4

    int-to-float v0, v0

    const/4 v2, 0x4

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-int/2addr p1, p4

    sub-int/2addr p2, p5

    const/4 v2, 0x3

    sub-int/2addr p3, p6

    const/4 v2, 0x4

    const/high16 p4, 0x43800000    # 256.0f

    div-float p5, v0, p4

    add-float/2addr p5, v1

    const/4 v2, 0x7

    mul-int p1, p1, p1

    int-to-float p1, p1

    const/4 v2, 0x7

    mul-float p5, p5, p1

    mul-int p2, p2, p2

    mul-int/lit8 p2, p2, 0x4

    const/4 v2, 0x7

    int-to-float p1, p2

    add-float/2addr p5, p1

    const/high16 p1, 0x437f0000    # 255.0f

    const/4 v2, 0x4

    sub-float/2addr p1, v0

    div-float/2addr p1, p4

    add-float/2addr p1, v1

    int-to-float p2, p3

    const/4 v2, 0x0

    mul-float p1, p1, p2

    mul-float p1, p1, p2

    add-float/2addr p5, p1

    const/4 v2, 0x4

    float-to-int p1, p5

    return p1
.end method

.method private geometryToBundle(FFFFI)Landroid/os/Bundle;
    .registers 10

    const/4 v3, 0x6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "PDsn8"

    const-string v1, "8PDnq"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v3, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const-string v2, "shapeReference"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p5

    const/4 v3, 0x5

    const-string v1, "shapeRotation"

    invoke-virtual {v0, v1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v3, 0x5

    float-to-int p1, p1

    const-string p5, "seXmph"

    const-string p5, "shapeX"

    invoke-virtual {v0, p5, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    float-to-int p1, p2

    const-string p2, "shapeY"

    const/4 v3, 0x1

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-static {p3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const-string p2, "shapeWidth"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p4}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    const-string p2, "eipeoHsatgh"

    const-string p2, "shapeHeight"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v3, 0x5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p1

    const-string p2, "shapeOldContainerWidth"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v3, 0x0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result p1

    const/4 v3, 0x7

    const-string p2, "iHtrnbaetnsgeipaCdehOhl"

    const-string p2, "shapeOldContainerHeight"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method private getBitmapBottomPadding(Landroid/graphics/Bitmap;)I
    .registers 16

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    const/4 v13, 0x7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v13, 0x0

    new-array v10, v8, [I

    add-int/lit8 v0, v9, -0x1

    const/4 v13, 0x0

    move v11, v0

    :goto_10
    const/4 v12, 0x0

    if-ltz v11, :cond_3c

    const/4 v2, 0x1

    const/4 v2, 0x0

    const/4 v13, 0x4

    const/4 v4, 0x0

    const/4 v7, 0x2

    const/4 v7, 0x1

    move-object v0, p1

    move-object v1, v10

    move v3, v8

    const/4 v13, 0x7

    move v5, v11

    move v5, v11

    move v6, v8

    move v6, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    array-length v0, v10

    :goto_25
    if-ge v12, v0, :cond_39

    const/4 v13, 0x1

    aget v1, v10, v12

    const/4 v13, 0x2

    invoke-static {v1}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    if-eqz v1, :cond_36

    add-int/lit8 v11, v11, 0x1

    const/4 v13, 0x3

    sub-int/2addr v9, v11

    return v9

    :cond_36
    add-int/lit8 v12, v12, 0x1

    goto :goto_25

    :cond_39
    add-int/lit8 v11, v11, -0x1

    goto :goto_10

    :cond_3c
    return v12
.end method

.method private static getBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    :try_start_4
    const/4 v0, 0x7

    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    const/4 v0, 0x5

    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_16} :catch_17

    return-object p1

    :catch_17
    const/4 p0, 0x7

    const/4 p0, 0x0

    const/4 v0, 0x0

    return-object p0
.end method

.method private getBitmapTopPadding(Landroid/graphics/Bitmap;)I
    .registers 16

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    new-array v10, v8, [I

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_c
    const/4 v13, 0x5

    if-ge v12, v9, :cond_32

    const/4 v2, 0x0

    const/4 v4, 0x7

    const/4 v4, 0x0

    const/4 v13, 0x7

    const/4 v7, 0x1

    move-object v0, p1

    move-object v1, v10

    const/4 v13, 0x1

    move v3, v8

    move v5, v12

    const/4 v13, 0x4

    move v6, v8

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    array-length v0, v10

    const/4 v1, 0x0

    :goto_20
    if-ge v1, v0, :cond_2e

    aget v2, v10, v1

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_2b

    return v12

    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    :cond_2e
    const/4 v13, 0x5

    add-int/lit8 v12, v12, 0x1

    goto :goto_c

    :cond_32
    return v11
.end method

.method private getCurr3DEmbossEffect()Landroid/graphics/EmbossMaskFilter;
    .registers 11

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossLightAngle:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingEnabled:Z

    if-eqz v2, :cond_49

    new-instance v2, Landroid/graphics/EmbossMaskFilter;

    const/4 v3, 0x3

    new-array v3, v3, [F

    const/4 v4, 0x0

    const/4 v9, 0x2

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    const/4 v9, 0x5

    mul-double v7, v7, v5

    double-to-float v5, v7

    const/4 v9, 0x5

    aput v5, v3, v4

    const/4 v4, 0x5

    const/4 v4, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, v3, v4

    const/4 v0, 0x5

    const/4 v0, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingIntensity:I

    const/4 v9, 0x7

    int-to-float v1, v1

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v1, v4

    aput v1, v3, v0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingShadow:I

    const/4 v9, 0x3

    rsub-int/lit8 v0, v0, 0x64

    int-to-float v0, v0

    div-float/2addr v0, v4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingSpecularHardness:I

    int-to-float v1, v1

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v1, v1, v5

    div-float/2addr v1, v4

    const/4 v9, 0x3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v2, v3, v0, v1, v4}, Landroid/graphics/EmbossMaskFilter;-><init>([FFFF)V

    goto :goto_4a

    :cond_49
    const/4 v2, 0x0

    :goto_4a
    return-object v2
.end method

.method private getCurrEmbossEffect(F)Landroid/graphics/EmbossMaskFilter;
    .registers 12

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossLightAngle:I

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossEnabled:Z

    if-eqz v2, :cond_56

    new-instance v2, Landroid/graphics/EmbossMaskFilter;

    const/4 v9, 0x0

    const/4 v3, 0x3

    new-array v3, v3, [F

    const/4 v4, 0x0

    const-wide/high16 v5, -0x4010000000000000L    # -1.0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    const/4 v9, 0x4

    mul-double v7, v7, v5

    double-to-float v5, v7

    aput v5, v3, v4

    const/4 v4, 0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float v0, v0

    aput v0, v3, v4

    const/4 v0, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossIntensity:I

    int-to-float v1, v1

    const/4 v9, 0x1

    const/high16 v4, 0x42c80000    # 100.0f

    const/4 v9, 0x6

    div-float/2addr v1, v4

    const/4 v9, 0x1

    aput v1, v3, v0

    const/4 v9, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossAmbient:I

    const/4 v9, 0x4

    int-to-float v0, v0

    div-float/2addr v0, v4

    const/4 v9, 0x7

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossHardness:I

    int-to-float v1, v1

    const/4 v9, 0x4

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v1, v1, v5

    div-float/2addr v1, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossBevel:I

    int-to-float v5, v5

    const/4 v9, 0x6

    mul-float v5, v5, p1

    const/high16 p1, 0x41c80000    # 25.0f

    mul-float v5, v5, p1

    div-float/2addr v5, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v9, 0x1

    invoke-direct {v2, v3, v0, v1, p1}, Landroid/graphics/EmbossMaskFilter;-><init>([FFFF)V

    goto :goto_57

    :cond_56
    const/4 v2, 0x0

    :goto_57
    return-object v2
.end method

.method private init()V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    const/4 v5, 0x5

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    const/4 v2, -0x1

    const/16 v3, 0x64

    invoke-direct {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelected:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelected:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    const/4 v5, 0x2

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelected:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    const/4 v5, 0x6

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    const/4 v5, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x3

    const/16 v4, 0x46

    invoke-static {v4, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    const/4 v5, 0x3

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    const/4 v5, 0x3

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    const/4 v4, 0x2

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v4

    const/4 v5, 0x3

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandles:Landroid/graphics/Paint;

    const/4 v5, 0x5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    const/4 v5, 0x3

    const/16 v2, 0x3c

    const/4 v5, 0x3

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    const/4 v5, 0x5

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    const-string v1, "#4db8f3"

    const/4 v5, 0x6

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandles:Landroid/graphics/Paint;

    const/4 v5, 0x1

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    const/4 v5, 0x4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    const/4 v5, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    const/4 v5, 0x4

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    const/4 v1, 0x4

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    const/4 v5, 0x5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    const/4 v5, 0x3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    const/4 v5, 0x5

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v1

    const/4 v5, 0x7

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v5, 0x6

    return-void
.end method

.method private invalidateParent()V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    if-ge v0, v1, :cond_17

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_17

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    :cond_17
    return-void
.end method

.method private loadTexture()V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v7, 0x3

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v0

    const/4 v7, 0x5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v0, v1, :cond_8a

    :try_start_c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v7, 0x7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x4

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v0

    const/4 v7, 0x3

    const/4 v1, 0x0

    const/4 v7, 0x6

    aget v2, v0, v1

    int-to-float v2, v2

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    const/4 v7, 0x3

    const/high16 v4, 0x42c80000    # 100.0f

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v3, :cond_30

    const/4 v7, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->texturePortion:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v3, v4

    goto :goto_32

    :cond_30
    const/high16 v3, 0x3f800000    # 1.0f

    :goto_32
    mul-float v2, v2, v3

    float-to-int v2, v2

    const/4 v7, 0x1

    aput v2, v0, v1

    const/4 v7, 0x7

    const/4 v2, 0x1

    aget v3, v0, v2

    int-to-float v3, v3

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-eqz v6, :cond_49

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->texturePortion:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    const/4 v7, 0x1

    div-float/2addr v5, v4

    :cond_49
    mul-float v3, v3, v5

    float-to-int v3, v3

    aput v3, v0, v2

    aget v1, v0, v1

    const/4 v7, 0x1

    aget v0, v0, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v3

    mul-float v2, v2, v3

    float-to-int v2, v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v4

    mul-float v3, v3, v4

    const/4 v7, 0x2

    float-to-int v3, v3

    const/4 v7, 0x7

    invoke-static {v1, v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v7, 0x2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->texturePortion:Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureInRot:I

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipH:Z

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipV:Z

    invoke-static {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->cropRotBitmap(Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZZ)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v7, 0x2

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_85} :catch_86

    goto :goto_8a

    :catch_86
    const/4 v7, 0x1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    :cond_8a
    :goto_8a
    return-void
.end method

.method private makeMeVisible()V
    .registers 3

    const/4 v0, 0x4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    return-void
.end method

.method private recreateBezierMaskPath()V
    .registers 6

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    if-eqz v0, :cond_50

    const/4 v4, 0x3

    const-string v1, "BcR2"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v4, 0x7

    if-nez v0, :cond_f

    goto :goto_50

    :cond_f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x5

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    const/4 v4, 0x3

    invoke-virtual {v0}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v4, 0x2

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    const/4 v4, 0x6

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_50

    const/4 v4, 0x0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    invoke-virtual {v3, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_46

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v4, 0x6

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    goto :goto_23

    :cond_46
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getPathFromStringArrayList(Ljava/util/ArrayList;)Landroid/graphics/Path;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_50
    :goto_50
    return-void
.end method

.method private rotateShape(FZ)V
    .registers 5

    const/4 v1, 0x7

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->normalizeAngle(F)I

    move-result p1

    const/4 v1, 0x7

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    if-eqz p2, :cond_12

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    const/4 v1, 0x1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->snapAngle(I)I

    move-result p1

    goto :goto_14

    :cond_12
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    :goto_14
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRot:Z

    if-eqz v0, :cond_1f

    const/4 v0, 0x0

    goto :goto_20

    :cond_1f
    move v0, p1

    :goto_20
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setRotation(F)V

    const/4 v1, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    if-eqz p2, :cond_38

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    if-eqz p1, :cond_38

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;->rotated(I)V

    :cond_38
    return-void
.end method

.method private updateHandlePos()V
    .registers 7

    const/4 v5, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iput v1, v0, Landroid/graphics/PointF;->x:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v5, 0x0

    iput v1, v0, Landroid/graphics/PointF;->y:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v1

    const/4 v5, 0x7

    const v2, 0x3e99999a    # 0.3f

    mul-float v1, v1, v2

    const/4 v5, 0x2

    const/4 v3, 0x0

    sub-float/2addr v3, v1

    const/4 v5, 0x6

    iput v3, v0, Landroid/graphics/PointF;->x:F

    const/4 v5, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    const/4 v5, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v5, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v3

    mul-float v3, v3, v2

    add-float/2addr v1, v3

    const/4 v5, 0x4

    iput v1, v0, Landroid/graphics/PointF;->y:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iput v1, v0, Landroid/graphics/PointF;->x:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float v4, v2, v3

    const/4 v5, 0x1

    iput v4, v0, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    const/4 v5, 0x2

    div-float/2addr v1, v3

    iput v1, v0, Landroid/graphics/PointF;->x:F

    iput v2, v0, Landroid/graphics/PointF;->y:F

    return-void
.end method


# virtual methods
.method public EmbossImage(Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;
    .registers 15

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v10, 0x6

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v10, 0x7

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v3, 0x0

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Bitmap;->extractAlpha(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v10, 0x1

    new-instance v4, Landroid/graphics/Canvas;

    const/4 v10, 0x2

    invoke-direct {v4, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v5, Landroid/graphics/Paint;

    const/4 v10, 0x7

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    if-eqz p3, :cond_30

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurr3DEmbossEffect()Landroid/graphics/EmbossMaskFilter;

    move-result-object p2

    goto :goto_34

    :cond_30
    invoke-direct {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrEmbossEffect(F)Landroid/graphics/EmbossMaskFilter;

    move-result-object p2

    :goto_34
    invoke-virtual {v5, p2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 v10, 0x7

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setDither(Z)V

    const/4 v10, 0x7

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v10, 0x2

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/4 p2, 0x2

    if-eqz p3, :cond_7b

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorAutomatic:Z

    if-eqz v6, :cond_4b

    goto :goto_7b

    :cond_4b
    const/4 v10, 0x4

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthFillType:I

    if-ne v6, v2, :cond_56

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorFill:I

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_88

    :cond_56
    if-ne v6, p2, :cond_88

    new-instance v2, Landroid/graphics/Rect;

    const/4 v10, 0x5

    const/4 v6, 0x0

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapTopPadding(Landroid/graphics/Bitmap;)I

    move-result v7

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapBottomPadding(Landroid/graphics/Bitmap;)I

    move-result p1

    const/4 v10, 0x5

    sub-int/2addr v9, p1

    invoke-direct {v2, v6, v7, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {p1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object p1

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_88

    :cond_7b
    :goto_7b
    new-instance v2, Landroid/graphics/BitmapShader;

    sget-object v6, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v7, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    const/4 v10, 0x5

    invoke-direct {v2, p1, v6, v7}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_88
    :goto_88
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt p1, v2, :cond_9c

    const/4 v10, 0x5

    if-eqz p3, :cond_9c

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorAutomatic:Z

    if-nez p1, :cond_9c

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthFillType:I

    if-ne p1, p2, :cond_9c

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    :cond_9c
    const/4 v10, 0x5

    const/4 p1, 0x0

    const/4 v10, 0x6

    invoke-virtual {v4, v1, p1, p1, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v0
.end method

.method public OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z
    .registers 22

    move-object/from16 v6, p0

    iget-boolean v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    const/4 v1, 0x6

    const/4 v1, 0x0

    if-nez v0, :cond_2b0

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isHidden()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-boolean v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    if-nez v0, :cond_14

    goto/16 :goto_2b0

    :cond_14
    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRawX()F

    move-result v0

    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRawY()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRelX()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getRelY()F

    move-result v4

    invoke-virtual/range {p1 .. p1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->getActionMasked()I

    move-result v5

    const/4 v7, 0x2

    const/4 v7, 0x4

    const/high16 v8, 0x40000000    # 2.0f

    const/4 v9, 0x5

    const/4 v9, 0x3

    const/4 v10, 0x4

    const/4 v10, 0x2

    const/4 v11, 0x1

    const/4 v11, 0x5

    const/4 v12, 0x2

    const/4 v12, 0x1

    if-eqz v5, :cond_1f6

    if-eq v5, v12, :cond_193

    if-eq v5, v10, :cond_3e

    if-eq v5, v9, :cond_193

    goto/16 :goto_2af

    :cond_3e
    iget v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-eq v5, v11, :cond_56

    iget v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    if-nez v5, :cond_56

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v13

    add-float/2addr v3, v13

    invoke-virtual {v5, v3, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v5

    sub-float/2addr v3, v5

    :cond_56
    iget v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-eq v5, v11, :cond_6e

    iget v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    if-nez v5, :cond_6e

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v13

    add-float/2addr v4, v13

    invoke-virtual {v5, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v5

    sub-float/2addr v4, v5

    :cond_6e
    iget v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    const/high16 v13, 0x3f000000    # 0.5f

    if-ne v5, v7, :cond_b8

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->previousX:F

    sub-float v1, v0, v1

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getZoomFactor()F

    move-result v3

    div-float/2addr v1, v3

    iput v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dX:F

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->previousY:F

    sub-float v1, v2, v1

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getZoomFactor()F

    move-result v3

    div-float/2addr v1, v3

    iput v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dY:F

    iput v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->previousX:F

    iput v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->previousY:F

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v1

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dX:F

    add-float/2addr v1, v2

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v2, v2, v13

    invoke-virtual {v0, v1, v2, v12}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FFZ)F

    move-result v0

    invoke-virtual {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v1

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dY:F

    add-float/2addr v1, v2

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v2, v2, v13

    invoke-virtual {v0, v1, v2, v12}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FFZ)F

    move-result v0

    invoke-virtual {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto/16 :goto_2af

    :cond_b8
    if-ne v5, v11, :cond_e5

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iget v13, v0, Landroid/graphics/PointF;->x:F

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iget v14, v0, Landroid/graphics/PointF;->y:F

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    div-float v15, v0, v8

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    div-float v16, v0, v8

    move/from16 v17, v3

    move/from16 v18, v4

    invoke-static/range {v13 .. v18}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getAngleThreePoints(FFFFFF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_2af

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    int-to-float v1, v1

    sub-float/2addr v1, v0

    invoke-direct {v6, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(FZ)V

    goto/16 :goto_2af

    :cond_e5
    const/4 v14, 0x4

    const/4 v14, 0x0

    const/4 v15, 0x2

    const/4 v15, 0x0

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v16, v0, v13

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v17, v0, v13

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    iget-object v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPre:[F

    move/from16 v18, v0

    move-object/from16 v19, v2

    move-object/from16 v19, v2

    invoke-static/range {v14 .. v19}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundFloat(FFFFI[F)V

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-nez v0, :cond_13b

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float v0, v0

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    int-to-float v2, v2

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float v3, v0, v2

    iget v4, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    div-float v7, v4, v5

    cmpl-float v3, v3, v7

    if-lez v3, :cond_11e

    div-float/2addr v2, v5

    goto :goto_120

    :cond_11e
    div-float v2, v0, v4

    :goto_120
    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v0, v0, v2

    iget v3, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float v3, v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v0, v0, v2

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    int-to-float v2, v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    goto :goto_152

    :cond_13b
    if-ne v0, v10, :cond_147

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float v0, v0

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    goto :goto_152

    :cond_147
    if-ne v0, v9, :cond_152

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    int-to-float v0, v0

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    :cond_152
    :goto_152
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->requestLayout()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v14, 0x5

    const/4 v14, 0x0

    const/4 v15, 0x3

    const/4 v15, 0x0

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v16, v0, v13

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v17, v0, v13

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    iget-object v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPost:[F

    move/from16 v18, v0

    move-object/from16 v19, v2

    invoke-static/range {v14 .. v19}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundFloat(FFFFI[F)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v0

    iget-object v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPre:[F

    aget v2, v2, v1

    iget-object v3, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPost:[F

    aget v1, v3, v1

    sub-float/2addr v2, v1

    add-float/2addr v0, v2

    invoke-virtual {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v0

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPre:[F

    aget v1, v1, v12

    iget-object v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpPointPost:[F

    aget v2, v2, v12

    sub-float/2addr v1, v2

    add-float/2addr v0, v1

    invoke-virtual {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto/16 :goto_2af

    :cond_193
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v0

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldPosX:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1c2

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v0

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldPosY:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1c2

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldWidth:F

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1c2

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldHeight:F

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_1c2

    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldAngle:I

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    if-eq v0, v1, :cond_1ed

    :cond_1c2
    iget v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-ne v0, v11, :cond_1d2

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    if-eqz v0, :cond_1d2

    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;->rotated(I)V

    goto :goto_1ed

    :cond_1d2
    iget-object v7, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;

    if-eqz v7, :cond_1ed

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldPosX:F

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldPosY:F

    iget v3, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldWidth:F

    iget v4, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldHeight:F

    iget v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldAngle:I

    move-object/from16 v0, p0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->geometryToBundle(FFFFI)Landroid/os/Bundle;

    move-result-object v0

    iget-object v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-interface {v7, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;->onEvent_ShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_1ed
    :goto_1ed
    const/4 v0, -0x3

    const/4 v0, -0x1

    iput v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    goto/16 :goto_2af

    :cond_1f6
    const/4 v5, 0x5

    const/4 v5, 0x0

    iput v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dX:F

    iput v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dY:F

    iput v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->previousX:F

    iput v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->previousY:F

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v2

    iput v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldPosX:F

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    iput v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldPosY:F

    iget v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iput v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldWidth:F

    iget v13, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iput v13, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldHeight:F

    iget v14, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    iput v14, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->oldAngle:I

    cmpg-float v2, v3, v2

    if-gtz v2, :cond_22f

    cmpg-float v2, v4, v13

    if-gtz v2, :cond_22f

    cmpl-float v2, v4, v5

    if-ltz v2, :cond_22f

    cmpl-float v2, v3, v5

    if-ltz v2, :cond_22f

    const/4 v2, 0x1

    const/4 v2, 0x1

    goto :goto_231

    :cond_22f
    const/4 v2, 0x7

    const/4 v2, 0x0

    :goto_231
    iget-boolean v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    if-nez v5, :cond_238

    if-nez v2, :cond_238

    return v1

    :cond_238
    iget-object v5, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    invoke-virtual {v6, v3, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dist(FFLandroid/graphics/PointF;)F

    move-result v5

    cmpg-float v13, v5, v0

    if-gtz v13, :cond_245

    iput v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    goto :goto_29f

    :cond_245
    iget-object v13, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    invoke-virtual {v6, v3, v4, v13}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dist(FFLandroid/graphics/PointF;)F

    move-result v13

    cmpg-float v14, v13, v0

    if-gtz v14, :cond_258

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->enoughRoomWidthor()Z

    move-result v14

    if-eqz v14, :cond_258

    iput v10, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    goto :goto_29f

    :cond_258
    iget-object v14, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    invoke-virtual {v6, v3, v4, v14}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dist(FFLandroid/graphics/PointF;)F

    move-result v14

    cmpg-float v15, v14, v0

    if-gtz v15, :cond_26b

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->enoughRoomHeightor()Z

    move-result v15

    if-eqz v15, :cond_26b

    iput v9, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    goto :goto_29f

    :cond_26b
    if-eqz v2, :cond_270

    iput v7, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    goto :goto_29f

    :cond_270
    mul-float v0, v0, v8

    cmpg-float v2, v5, v0

    if-gtz v2, :cond_279

    iput v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    goto :goto_29f

    :cond_279
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->enoughRoomWidthor()Z

    move-result v2

    if-eqz v2, :cond_286

    cmpg-float v2, v13, v0

    if-gtz v2, :cond_286

    iput v10, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    goto :goto_29f

    :cond_286
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->enoughRoomHeightor()Z

    move-result v2

    if-eqz v2, :cond_293

    cmpg-float v2, v14, v0

    if-gtz v2, :cond_293

    iput v9, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    goto :goto_29f

    :cond_293
    iget-object v2, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    invoke-virtual {v6, v3, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dist(FFLandroid/graphics/PointF;)F

    move-result v2

    cmpg-float v0, v2, v0

    if-gtz v0, :cond_2b0

    iput v11, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    :goto_29f
    iget-object v0, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;

    if-eqz v0, :cond_2ac

    iget-boolean v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    if-nez v1, :cond_2ac

    iget v1, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;->onEvent_SelectShape(I)V

    :cond_2ac
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    :cond_2af
    :goto_2af
    return v12

    :cond_2b0
    :goto_2b0
    return v1
.end method

.method public UnFreezeFullRedraw()V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->requestLayout()V

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;
    .registers 10

    new-instance v0, Landroid/graphics/Rect;

    const/4 v5, 0x3

    iget v1, p1, Landroid/graphics/RectF;->left:F

    const/4 v5, 0x3

    const/high16 v2, 0x42c80000    # 100.0f

    const/4 v5, 0x7

    div-float/2addr v1, v2

    const/4 v5, 0x2

    int-to-float p2, p2

    mul-float v1, v1, p2

    float-to-int v1, v1

    iget v3, p1, Landroid/graphics/RectF;->top:F

    div-float/2addr v3, v2

    const/4 v5, 0x1

    int-to-float p3, p3

    mul-float v3, v3, p3

    float-to-int v3, v3

    iget v4, p1, Landroid/graphics/RectF;->right:F

    const/4 v5, 0x0

    div-float/2addr v4, v2

    mul-float v4, v4, p2

    float-to-int p2, v4

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p1, v2

    mul-float p1, p1, p3

    float-to-int p1, p1

    invoke-direct {v0, v1, v3, p2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public applyBundle(Landroid/os/Bundle;Z)V
    .registers 16

    const/4 v12, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->freezeFullRedraw()V

    const-string v0, "shapeOldContainerWidth"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v12, 0x0

    const-string v1, "shapeOldContainerHeight"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v2

    const/4 v12, 0x5

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v3

    int-to-float v2, v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    int-to-float v0, v3

    int-to-float v1, v1

    div-float/2addr v0, v1

    const-string v1, "shapeWidth"

    const/4 v12, 0x4

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const-string v3, "shapeHeight"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    const/4 v12, 0x2

    mul-float v1, v1, v2

    const/4 v12, 0x3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float v4, v4

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v3, v3, v0

    const/4 v12, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    const/4 v12, 0x7

    int-to-float v1, v1

    const/4 v12, 0x5

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v12, 0x0

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    if-nez p2, :cond_75

    const/4 v12, 0x6

    const-string v1, "tXsape"

    const-string v1, "shapeX"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const/4 v12, 0x2

    int-to-float v1, v1

    const/4 v12, 0x6

    mul-float v1, v1, v2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    const-string v1, "shapeY"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const/4 v12, 0x4

    int-to-float v1, v1

    mul-float v1, v1, v0

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    :cond_75
    const/4 v12, 0x1

    const-string v0, "shapeRotation"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(I)V

    const/4 v12, 0x7

    const-string v0, "8PDnq"

    const/4 v12, 0x1

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v12, 0x3

    if-nez v0, :cond_507

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_a0

    const/4 v12, 0x7

    const-string v2, "objectHidden"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    const/4 v12, 0x7

    if-eqz v2, :cond_a0

    const/4 v2, 0x1

    const/4 v12, 0x2

    goto :goto_a2

    :cond_a0
    const/4 v12, 0x3

    const/4 v2, 0x0

    :goto_a2
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    const/4 v12, 0x4

    if-nez p2, :cond_b2

    const/4 v12, 0x7

    const-string p2, "objectLocked"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_b2

    const/4 p2, 0x1

    goto :goto_b4

    :cond_b2
    const/4 v12, 0x6

    const/4 p2, 0x0

    :goto_b4
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    const/4 v12, 0x3

    const-string p2, "shapeShadowEnabled"

    const/4 v12, 0x2

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    const-string p2, "shapeShadowRadius"

    const/4 v12, 0x6

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(Ljava/lang/String;)Ljava/lang/Float;

    move-result-object p2

    const/4 v12, 0x1

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result v4

    const-string p2, "shapeShadowDx"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string p2, "shapeShadowDy"

    const/4 v12, 0x5

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    const/4 v12, 0x2

    const-string p2, "radesohpwoploChS"

    const-string p2, "shapeShadowColor"

    const/4 v12, 0x4

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    move-object v2, p0

    const/4 v12, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setShadow(ZFIII)V

    const-string p2, "shapeInnerEnabled"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    const/4 v12, 0x2

    const-string p2, "usiIRedacahnrnep"

    const-string p2, "shapeInnerRadius"

    const/4 v12, 0x7

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v12, 0x0

    const-string p2, "shapeInnerDx"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const/4 v12, 0x1

    const-string p2, "shapeInnerDy"

    const/4 v12, 0x3

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    const/4 v12, 0x3

    const-string p2, "shapeInnerColor"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v7

    const/4 v12, 0x2

    invoke-virtual/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setInnerShadow(ZIIII)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isEmbossEnabled()Z

    move-result p2

    const/4 v12, 0x1

    const-string v2, "shapeEmbossEnabled"

    const/4 v12, 0x7

    invoke-virtual {p1, v2, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const/4 v12, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossLightAngle()I

    move-result p2

    const-string v2, "shapeEmbossLightAngle"

    invoke-virtual {p1, v2, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    const/4 v12, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossIntensity()I

    move-result p2

    const-string v3, "shapeEmbossIntensity"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v12, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossAmbient()I

    move-result p2

    const-string v3, "shapeEmbossAmbient"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    const/4 v12, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossHardness()I

    move-result p2

    const/4 v12, 0x3

    const-string v3, "smseHEhdnrapsosases"

    const-string v3, "shapeEmbossHardness"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    const/4 v12, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossBevel()I

    move-result p2

    const-string v3, "shapeEmbossBevel"

    const/4 v12, 0x0

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    move-object v3, p0

    const/4 v12, 0x0

    invoke-virtual/range {v3 .. v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEmboss(ZIIIII)V

    const-string p2, "ipRmnatsXhotoa"

    const-string p2, "shapeRotationX"

    const/4 v12, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v12, 0x3

    const-string v3, "niaaooetRhopts"

    const-string v3, "shapeRotationY"

    const/4 v12, 0x6

    invoke-virtual {p1, v3, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0, p2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotate3d(II)V

    const/4 v12, 0x7

    const-string p2, "shapeColorOverlayEnabled"

    invoke-virtual {p1, p2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    const-string v3, "sCOfT"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v12, 0x7

    const/4 v4, -0x1

    const-string v5, "shapeColorOverlayColor"

    invoke-virtual {p1, v5, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v12, 0x2

    const-string v7, "sCOG"

    invoke-virtual {p1, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2, v3, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setColorOverlay(ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    const/4 v12, 0x6

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    const-string v3, "shapeStrokeEnabled"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    const-string v5, "opdtWbhsehSetkia"

    const-string v5, "shapeStrokeWidth"

    invoke-virtual {p1, v5, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v12, 0x4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    const/4 v12, 0x3

    const-string v6, "kSopaetotlCrrheo"

    const-string v6, "shapeStrokeColor"

    invoke-virtual {p1, v6, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-virtual {p0, p2, v3, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setStroke(ZII)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeOpacity()I

    move-result p2

    const-string v3, "shapeOpacity"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v12, 0x3

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setShapeOpacity(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isShapeOpacityShadowInclude()Z

    move-result p2

    const-string v3, "eedapahpiasOchdcounlItwyS"

    const-string v3, "shapeOpacityShadowInclude"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setShapeOpacityShadowInclude(Z)V

    const/4 v12, 0x1

    const-string p2, "shapeRemoveColorCT"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getIntegerArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v12, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1ea

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p2

    const/4 v12, 0x1

    goto :goto_216

    :cond_1ea
    const-string p2, "lohalpoecmCrsRveorooC"

    const-string p2, "shapeRemoveColorColor"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_215

    const-string v3, "shapeRemoveColorTolerance"

    const/4 v12, 0x3

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    if-eqz v6, :cond_215

    new-instance v6, Ljava/util/ArrayList;

    const/4 v12, 0x7

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v12, 0x7

    invoke-virtual {v6, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object p2, v6

    const/4 v12, 0x4

    goto :goto_216

    :cond_215
    move-object p2, v5

    :goto_216
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isRemoveColorEnabled()Z

    move-result v3

    const/4 v12, 0x1

    const-string v6, "shapeRemoveColorEnabled"

    invoke-virtual {p1, v6, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const/4 v12, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRemoveColorBlur()I

    move-result v6

    const/4 v12, 0x1

    const-string v7, "shapeRemoveColorBlur"

    const/4 v12, 0x3

    invoke-virtual {p1, v7, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {p0, v3, v6, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setRemoveColorOptionsPacked(ZILjava/util/ArrayList;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isPerspectiveEnabled()Z

    move-result p2

    const/4 v12, 0x6

    const-string v3, "shapePerspectiveEnabled"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    const/4 v12, 0x7

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setPerspectiveEnabled(Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isPerspectiveEnabled()Z

    move-result p2

    const/4 v12, 0x7

    if-eqz p2, :cond_2ef

    new-instance p2, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    const/4 v12, 0x7

    const/high16 v6, 0x447a0000    # 1000.0f

    mul-float v3, v3, v6

    float-to-int v3, v3

    const-string v7, "shapePerspectiveP1X"

    invoke-virtual {p1, v7, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v12, 0x2

    int-to-float v3, v3

    div-float/2addr v3, v6

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    const/4 v12, 0x6

    iget v7, v7, Landroid/graphics/PointF;->y:F

    mul-float v7, v7, v6

    float-to-int v7, v7

    const-string v8, "shapePerspectiveP1Y"

    const/4 v12, 0x0

    invoke-virtual {p1, v8, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v6

    const/4 v12, 0x7

    invoke-direct {p2, v3, v7}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v3, Landroid/graphics/PointF;

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    const/4 v12, 0x3

    iget v7, v7, Landroid/graphics/PointF;->x:F

    mul-float v7, v7, v6

    const/4 v12, 0x3

    float-to-int v7, v7

    const/4 v12, 0x2

    const-string v8, "shapePerspectiveP2X"

    invoke-virtual {p1, v8, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    const/4 v12, 0x1

    int-to-float v7, v7

    const/4 v12, 0x6

    div-float/2addr v7, v6

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->y:F

    mul-float v8, v8, v6

    float-to-int v8, v8

    const-string v9, "shapePerspectiveP2Y"

    invoke-virtual {p1, v9, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    const/4 v12, 0x3

    int-to-float v8, v8

    div-float/2addr v8, v6

    invoke-direct {v3, v7, v8}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v12, 0x5

    new-instance v7, Landroid/graphics/PointF;

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->x:F

    mul-float v8, v8, v6

    float-to-int v8, v8

    const-string v9, "sPsXpa3seithPeevrcp"

    const-string v9, "shapePerspectiveP3X"

    const/4 v12, 0x1

    invoke-virtual {p1, v9, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v6

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    const/4 v12, 0x1

    iget v9, v9, Landroid/graphics/PointF;->y:F

    mul-float v9, v9, v6

    float-to-int v9, v9

    const-string v10, "shapePerspectiveP3Y"

    const/4 v12, 0x0

    invoke-virtual {p1, v10, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v9, v6

    invoke-direct {v7, v8, v9}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v8, Landroid/graphics/PointF;

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    const/4 v12, 0x5

    iget v9, v9, Landroid/graphics/PointF;->x:F

    mul-float v9, v9, v6

    float-to-int v9, v9

    const/4 v12, 0x3

    const-string v10, "shapePerspectiveP4X"

    invoke-virtual {p1, v10, v9}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    int-to-float v9, v9

    const/4 v12, 0x3

    div-float/2addr v9, v6

    iget-object v10, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v10, v10, Landroid/graphics/PointF;->y:F

    mul-float v10, v10, v6

    float-to-int v10, v10

    const-string v11, "shapePerspectiveP4Y"

    const/4 v12, 0x7

    invoke-virtual {p1, v11, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    const/4 v12, 0x2

    int-to-float v10, v10

    const/4 v12, 0x7

    div-float/2addr v10, v6

    invoke-direct {v8, v9, v10}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {p0, p2, v3, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setPerspectivePoints(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    :cond_2ef
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDEnabled()Z

    move-result p2

    const-string v3, "shapeThreeDEnabled"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dEnabled(Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDEnabled()Z

    move-result p2

    if-eqz p2, :cond_40f

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDViewType()I

    move-result p2

    const-string v3, "shapeThreeDViewType"

    const/4 v12, 0x4

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dViewType(I)V

    const/4 v12, 0x2

    const-string p2, "shapeThreeDDepth"

    const/4 v12, 0x7

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    const/4 v12, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthDarken()I

    move-result v3

    const/4 v12, 0x2

    const-string v6, "kDamhenhDreprstpeheaTe"

    const-string v6, "shapeThreeDDepthDarken"

    const/4 v12, 0x1

    invoke-virtual {p1, v6, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDQuality()I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDStokeInclude()Z

    move-result v7

    const-string v8, "shapeThreeDStokeInclude"

    const/4 v12, 0x1

    invoke-virtual {p1, v8, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    const/4 v12, 0x1

    invoke-virtual {p0, p2, v3, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dDepth(IIIZ)V

    const-string p2, "edrloeaFrhehintlsGhDeepa2DTtpV"

    const-string p2, "shapeThreeDDepthGradientFillV2"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_37c

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getType()I

    move-result v3

    const-string v6, "shapeThreeDDepthGradientFillType"

    invoke-virtual {p1, v6, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v6

    const/4 v12, 0x0

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getStartColor()I

    move-result v6

    const/4 v12, 0x2

    const-string v7, "shapeThreeDDepthGradientFillStart"

    invoke-virtual {p1, v7, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v12, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v7

    const/4 v12, 0x5

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getEndColor()I

    move-result v7

    const/4 v12, 0x7

    const-string v8, "paliibhethndtDTdearsrpleDFEheGn"

    const-string v8, "shapeThreeDDepthGradientFillEnd"

    invoke-virtual {p1, v8, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    const/4 v12, 0x3

    invoke-direct {p2, v3, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    goto :goto_382

    :cond_37c
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3, p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    move-object p2, v3

    :goto_382
    const/4 v12, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthFillType()I

    move-result v3

    const/4 v12, 0x3

    const-string v6, "htyesltTppehlhDreiFaepeD"

    const-string v6, "shapeThreeDDepthFillType"

    const/4 v12, 0x7

    invoke-virtual {p1, v6, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const/4 v12, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthColorFill()I

    move-result v6

    const/4 v12, 0x6

    const-string v7, "shapeThreeDDepthColorFill"

    invoke-virtual {p1, v7, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDDepthColorAutomatic()Z

    move-result v7

    const/4 v12, 0x4

    const-string v8, "haoehTepiattmcotAprpuCereDhslD"

    const-string v8, "shapeThreeDDepthColorAutomatic"

    invoke-virtual {p1, v8, v7}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {p0, v3, v6, p2, v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dDepthColor(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDLightingEnabled()Z

    move-result p2

    const-string v3, "esLphrenciDiedahblEhnaeggT"

    const-string v3, "shapeThreeDLightingEnabled"

    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossLightAngle()I

    move-result p2

    invoke-virtual {p1, v2, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingIntensity()I

    move-result p2

    const/4 v12, 0x4

    const-string v2, "shapeThreeDLightingIntensity"

    const/4 v12, 0x4

    invoke-virtual {p1, v2, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingShadow()I

    move-result p2

    const/4 v12, 0x2

    const-string v2, "atssadgDigohnThrhieSphLew"

    const-string v2, "shapeThreeDLightingShadow"

    invoke-virtual {p1, v2, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingSpecularHardness()I

    move-result p2

    const-string v2, "shapeThreeDLightingSpecularHardness"

    invoke-virtual {p1, v2, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v11

    move-object v6, p0

    const/4 v12, 0x3

    invoke-virtual/range {v6 .. v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dLighting(ZIIII)V

    const-string p2, "ShpThObAng"

    invoke-virtual {p1, p2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    if-ne p2, v4, :cond_40b

    const-string p2, "shapeThreeDOffsetX"

    const/4 v12, 0x4

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v12, 0x1

    int-to-double v2, p2

    const-string p2, "shapeThreeDOffsetY"

    const/4 v12, 0x7

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    int-to-double v6, p2

    invoke-static {v2, v3, v6, v7}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v2

    double-to-int p2, v2

    :cond_40b
    const/4 v12, 0x0

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dObliqueAngle(I)V

    :cond_40f
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;

    const-string v2, "1J4ml"

    const-string v2, "J4lv1"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-direct {p2, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;-><init>(Landroid/os/Bundle;)V

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const-string v2, "sDFkd3"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    const/4 v12, 0x4

    invoke-direct {v7, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getRot()I

    move-result v8

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getPortion()Landroid/graphics/RectF;

    move-result-object v9

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipH()Z

    move-result v10

    const/4 v12, 0x2

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipV()Z

    move-result v11

    move-object v6, p0

    const/4 v12, 0x6

    invoke-virtual/range {v6 .. v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewTextureSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILandroid/graphics/RectF;ZZ)V

    const-string p2, "5cAUm"

    const/4 v12, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTextureMaintainAspect(Z)V

    const/16 p2, 0xa

    const/4 v12, 0x5

    const-string v1, "M3XGT"

    invoke-virtual {p1, v1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 v12, 0x5

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTextureScale(I)V

    const-string p2, "shapeImageSrcV2"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    const/4 v12, 0x7

    const-string v1, "shapeImageShapeType"

    if-nez p2, :cond_477

    const/4 v12, 0x6

    const-string p2, "shapeImageFileType"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    const-string v2, "shapeImageFileSrc"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x2

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const/4 v12, 0x6

    invoke-virtual {p0, p2, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewImgSrc(ILjava/lang/String;I)V

    goto :goto_495

    :cond_477
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const-string v2, "shapeImageSrc"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-direct {p2, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const/4 v12, 0x7

    invoke-virtual {p0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewImgSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;I)V

    const-string p2, "shapeImageCropInfo"

    const/4 v12, 0x6

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    const/4 v12, 0x6

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewImgCropFromBundle(Landroid/os/Bundle;)V

    :goto_495
    const-string p2, "shapeBmpErMa"

    const/4 v12, 0x6

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_4a5

    const/4 v12, 0x0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-direct {v1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;-><init>(Landroid/os/Bundle;)V

    goto :goto_4a6

    :cond_4a5
    move-object v1, v5

    :goto_4a6
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setBmpPathMasks(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;)V

    const-string p2, "VF6Dou"

    const-string p2, "DtF6Vu"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    const/4 v12, 0x6

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setBezierShapeData(Landroid/os/Bundle;)V

    const-string p2, "cowrL"

    const/4 v12, 0x5

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    const/4 v12, 0x6

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setArrowData(Landroid/os/Bundle;)V

    const/4 v12, 0x3

    const-string p2, "DrzUqbY"

    const-string p2, "qUDmYrz"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    const/4 v12, 0x6

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setShapeData(Landroid/os/Bundle;)V

    const-string p2, "sBmE43"

    const/4 v12, 0x7

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    const-string p2, "sBmI9O"

    invoke-virtual {p1, p2, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setBezierMaskIn(Z)V

    const-string p2, "sBmD21"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setBezierMaskBundle(Landroid/os/Bundle;)V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    const-string p2, "DL4VOEC"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p2

    const/4 v12, 0x1

    const-string v0, "Erasi"

    const/4 v12, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "wYdWdLnz"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    const-string v2, "gnnMUtYI"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p2, v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEffects(IIII)V

    :cond_507
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->UnFreezeFullRedraw()V

    const/4 v12, 0x1

    return-void
.end method

.method applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p2, v0}, Landroid/graphics/Camera;->getMatrix(Landroid/graphics/Matrix;)V

    const/4 v3, 0x1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getWidth()I

    move-result v0

    const/4 v3, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingRight()I

    move-result v1

    const/4 v3, 0x4

    sub-int/2addr v0, v1

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x2

    const/4 v3, 0x6

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingTop()I

    move-result v2

    const/4 v3, 0x0

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    neg-int v1, v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    const/4 v3, 0x4

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Matrix;->preTranslate(FF)Z

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getWidth()I

    move-result v0

    const/4 v3, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingRight()I

    move-result v1

    const/4 v3, 0x0

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getHeight()I

    move-result v1

    const/4 v3, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingTop()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPaddingBottom()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->mMatrix:Landroid/graphics/Matrix;

    const/4 v3, 0x3

    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public applyEffects()V
    .registers 6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->brightness:I

    if-nez v0, :cond_1a

    const/4 v4, 0x1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->contrast:I

    if-nez v0, :cond_1a

    const/4 v4, 0x2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saturation:I

    const/4 v4, 0x6

    if-nez v0, :cond_1a

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hue:I

    if-eqz v0, :cond_14

    goto :goto_1a

    :cond_14
    const/4 v0, 0x5

    const/4 v0, 0x0

    const/4 v4, 0x1

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currColorFilter:Landroid/graphics/ColorFilter;

    goto :goto_2b

    :cond_1a
    :goto_1a
    const/4 v4, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->brightness:I

    const/4 v4, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->contrast:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saturation:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hue:I

    const/4 v4, 0x2

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/effects/ColorFilterGenerator;->adjustColor(IIII)Landroid/graphics/ColorFilter;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currColorFilter:Landroid/graphics/ColorFilter;

    :goto_2b
    const/4 v4, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v4, 0x5

    return-void
.end method

.method public blurMask(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .registers 9

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v5, 0x6

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v5, 0x4

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Paint;

    const/4 v5, 0x4

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v5, 0x3

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/4 v5, 0x7

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setDither(Z)V

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2}, Landroid/graphics/Canvas;-><init>()V

    const/4 v5, 0x5

    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    const/4 v5, 0x0

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    int-to-float p2, p2

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, p2, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object p2

    const/4 v3, 0x7

    const/4 v3, 0x0

    invoke-virtual {v2, p2, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    new-instance p2, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    const/4 v5, 0x7

    invoke-direct {p2, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 v5, 0x2

    invoke-virtual {v2, p1, v3, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v0
.end method

.method public compareCrop(Landroid/graphics/RectF;IZZZ)Z
    .registers 8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v1, 0x1

    invoke-virtual {v0, p1}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1e

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    const/4 v1, 0x7

    if-ne p1, p2, :cond_1e

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isBitmapCircularCrop()Z

    move-result p1

    if-ne p1, p3, :cond_1e

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    if-ne p1, p4, :cond_1e

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    if-ne p1, p5, :cond_1e

    const/4 p1, 0x1

    goto :goto_20

    :cond_1e
    const/4 p1, 0x4

    const/4 p1, 0x0

    :goto_20
    return p1
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 5

    new-instance v0, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v2, 0x3

    const/4 v1, 0x1

    invoke-direct {v0, v1, v1}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    const/4 v2, 0x5

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    invoke-super {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method dist(FFLandroid/graphics/PointF;)F
    .registers 7

    iget v0, p3, Landroid/graphics/PointF;->x:F

    sub-float v0, p1, v0

    iget v1, p3, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    mul-float v0, v0, p1

    const/4 v2, 0x0

    iget p1, p3, Landroid/graphics/PointF;->y:F

    sub-float p1, p2, p1

    iget p3, p3, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, p3

    mul-float p1, p1, p2

    add-float/2addr v0, p1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method divideVector(Landroid/graphics/PointF;I)Landroid/graphics/PointF;
    .registers 6

    const/4 v2, 0x0

    new-instance v0, Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x0

    int-to-float p2, p2

    const/4 v2, 0x7

    div-float/2addr v1, p2

    const/4 v2, 0x0

    iget p1, p1, Landroid/graphics/PointF;->y:F

    div-float/2addr p1, p2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method drawHandles(Landroid/graphics/Canvas;)V
    .registers 9

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    const/4 v6, 0x0

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    const/4 v6, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v6, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    const/4 v6, 0x0

    iget v0, v0, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resizor:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-nez v3, :cond_2a

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    const/4 v6, 0x4

    goto :goto_2c

    :cond_2a
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandles:Landroid/graphics/Paint;

    :goto_2c
    const/4 v6, 0x3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v6, 0x0

    new-instance v1, Landroid/graphics/RectF;

    const/4 v6, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v2

    const/4 v6, 0x1

    sub-float/2addr v0, v2

    const/4 v6, 0x1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    const/4 v6, 0x2

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    const/4 v6, 0x7

    iget v3, v3, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v4

    const/4 v6, 0x0

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    const/4 v6, 0x1

    iget v4, v4, Landroid/graphics/PointF;->y:F

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v5

    add-float/2addr v4, v5

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x42960000    # 75.0f

    const/high16 v3, 0x42f00000    # 120.0f

    const/4 v4, 0x0

    const/4 v6, 0x5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotateBorder:Landroid/graphics/Paint;

    move-object v0, p1

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    new-instance v1, Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v2

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v3

    sub-float/2addr v2, v3

    const/4 v6, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    const/4 v6, 0x0

    iget v3, v3, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotator:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBigRadius()F

    move-result v5

    const/4 v6, 0x1

    add-float/2addr v4, v5

    invoke-direct {v1, v0, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v2, 0x42960000    # 75.0f

    const/high16 v3, 0x42f00000    # 120.0f

    const/4 v4, 0x0

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandleRotate:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const/4 v6, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->enoughRoomWidthor()Z

    move-result v0

    if-eqz v0, :cond_d7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    const/4 v6, 0x0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->smallBallRadius:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->widthor:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->smallBallRadius:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_d0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    goto :goto_d3

    :cond_d0
    const/4 v6, 0x4

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandles:Landroid/graphics/Paint;

    :goto_d3
    const/4 v6, 0x0

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_d7
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->enoughRoomHeightor()Z

    move-result v0

    if-eqz v0, :cond_107

    const/4 v6, 0x5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    const/4 v6, 0x7

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->smallBallRadius:F

    const/4 v6, 0x2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesBorder:Landroid/graphics/Paint;

    const/4 v6, 0x6

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->heightor:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->smallBallRadius:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_102

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandlesHighlight:Landroid/graphics/Paint;

    goto :goto_104

    :cond_102
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintHandles:Landroid/graphics/Paint;

    :goto_104
    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_107
    return-void
.end method

.method public editSrc(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFF)V
    .registers 8

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v1, 0x3

    new-instance p1, Landroid/graphics/RectF;

    const/4 v1, 0x4

    const/high16 p2, 0x42c80000    # 100.0f

    const/4 v1, 0x2

    const/4 v0, 0x0

    invoke-direct {p1, v0, v0, p2, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    const/4 v1, 0x4

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->circularCrop:Z

    const/4 p1, 0x4

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    if-eqz p3, :cond_33

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float p1, p1

    invoke-static {p4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    int-to-float p1, p1

    invoke-static {p5, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v1, 0x2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->requestLayout()V

    :cond_33
    const/4 v1, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method enoughRoomHeightor()Z
    .registers 5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bigBallRadius:F

    const/high16 v2, 0x40400000    # 3.0f

    const/4 v3, 0x4

    mul-float v1, v1, v2

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_10

    const/4 v0, 0x1

    const/4 v3, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    const/4 v3, 0x2

    return v0
.end method

.method enoughRoomWidthor()Z
    .registers 5

    const/4 v3, 0x7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bigBallRadius:F

    const/4 v3, 0x6

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v1, v1, v2

    const/4 v3, 0x3

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_13

    const/4 v0, 0x4

    const/4 v0, 0x1

    const/4 v3, 0x2

    goto :goto_15

    :cond_13
    const/4 v3, 0x3

    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method public freezeFullRedraw()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    return-void
.end method

.method public fullRedraw()V
    .registers 3

    const/4 v1, 0x1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    return-void
.end method

.method getBigRadius()F
    .registers 5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bigBallRadius:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v2, v2, v1

    const/4 v3, 0x0

    cmpl-float v2, v0, v2

    const/4 v3, 0x2

    if-lez v2, :cond_15

    goto :goto_1a

    :cond_15
    const v1, 0x3e99999a    # 0.3f

    mul-float v1, v1, v0

    :goto_1a
    return v1
.end method

.method public getBitmapInRotation()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    return v0
.end method

.method public getBitmapPortion(Z)Landroid/graphics/RectF;
    .registers 4

    if-eqz p1, :cond_b

    new-instance p1, Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    invoke-direct {p1, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    const/4 v1, 0x7

    goto :goto_d

    :cond_b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    :goto_d
    return-object p1
.end method

.method getBitmapToDraw()Landroid/graphics/Bitmap;
    .registers 3

    const/4 v1, 0x4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossEnabled:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_emboss:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_a

    goto :goto_c

    :cond_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    :goto_c
    return-object v0
.end method

.method public getBmpPathMasks()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;
    .registers 3

    const/4 v1, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    move-result-object v0

    goto :goto_c

    :cond_a
    const/4 v0, 0x6

    const/4 v0, 0x0

    :goto_c
    return-object v0
.end method

.method public getBoundsRect()Landroid/graphics/RectF;
    .registers 8

    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v1

    const/4 v6, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    add-float/2addr v3, v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v4

    const/4 v6, 0x2

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public getBrightness()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->brightness:I

    return v0
.end method

.method public getColorAt(II)I
    .registers 6

    const/4 v2, 0x3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->validImage(Landroid/graphics/Bitmap;)Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    const/4 v2, 0x4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x5

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    const/4 v2, 0x5

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p1

    const/4 v2, 0x3

    return p1

    :cond_2b
    const/4 p1, 0x4

    const/4 p1, 0x0

    return p1
.end method

.method public getColorOverlayColor()I
    .registers 3

    const/4 v1, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayColor:I

    return v0
.end method

.method public getColorOverlayFillType()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayFillType:I

    return v0
.end method

.method public getColorOverlayGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getContrast()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->contrast:I

    return v0
.end method

.method public getCurrBitmap()Landroid/graphics/Bitmap;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method getCurrBitmapDimensions()[I
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x7

    const/4 v1, 0x0

    const/4 v5, 0x2

    const/4 v2, 0x2

    const/4 v5, 0x2

    if-eqz v0, :cond_1e

    new-array v2, v2, [I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v5, 0x5

    aput v0, v2, v1

    const/4 v5, 0x2

    const/4 v0, 0x1

    const/4 v5, 0x6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    aput v1, v2, v0

    return-object v2

    :cond_1e
    :try_start_1e
    const/4 v5, 0x0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v5, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v0

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v0, v3, :cond_72

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v5, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->isAssetFolder()Z

    move-result v3

    const/4 v5, 0x6

    if-eqz v3, :cond_66

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const/4 v5, 0x2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v5, 0x3

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v0, v3, v1

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_66
    const/4 v5, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v5, 0x3

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object v0

    const/4 v5, 0x1

    return-object v0

    :cond_72
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v5, 0x6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v0
    :try_end_7d
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_7d} :catch_7f

    const/4 v5, 0x2

    return-object v0

    :catch_7f
    const/4 v5, 0x0

    new-array v0, v2, [I

    fill-array-data v0, :array_86

    return-object v0

    :array_86
    .array-data 4
        0x1
        0x1
    .end array-data
.end method

.method public getEmbossAmbient()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossAmbient:I

    const/4 v1, 0x6

    return v0
.end method

.method public getEmbossBevel()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossBevel:I

    return v0
.end method

.method public getEmbossHardness()I
    .registers 3

    const/4 v1, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossHardness:I

    return v0
.end method

.method public getEmbossIntensity()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossIntensity:I

    return v0
.end method

.method public getEmbossLightAngle()I
    .registers 3

    const/4 v1, 0x0

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossLightAngle:I

    return v0
.end method

.method public getHue()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hue:I

    return v0
.end method

.method public getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    const/4 v1, 0x2

    return-object v0
.end method

.method public getInnerShadowColor()I
    .registers 3

    const/4 v1, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    const/4 v1, 0x2

    return v0
.end method

.method public getInnerShadowEnabled()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_enabled:Ljava/lang/Boolean;

    const/4 v1, 0x3

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x3

    return v0
.end method

.method public getInnerShadow_dx()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dx:I

    return v0
.end method

.method public getInnerShadow_dy()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dy:I

    return v0
.end method

.method public getInnerShadow_radius()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_radius:I

    return v0
.end method

.method getOvalPath(Landroid/graphics/RectF;)Landroid/graphics/Path;
    .registers 10

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/4 v7, 0x7

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    const/4 v7, 0x2

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    new-instance v1, Landroid/graphics/RectF;

    iget v2, p1, Landroid/graphics/RectF;->left:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    const/4 v7, 0x1

    double-to-int v2, v2

    int-to-float v2, v2

    iget v3, p1, Landroid/graphics/RectF;->top:F

    float-to-double v3, v3

    const/4 v7, 0x2

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    int-to-float v3, v3

    const/4 v7, 0x6

    iget v4, p1, Landroid/graphics/RectF;->right:F

    float-to-double v4, v4

    const/4 v7, 0x6

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    const/4 v7, 0x0

    int-to-float v4, v4

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-double v5, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    const/4 v7, 0x1

    double-to-int p1, v5

    int-to-float p1, p1

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object p1, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    const/4 v7, 0x4

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    return-object v0
.end method

.method public getRemoveColorBlur()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorBlur:I

    return v0
.end method

.method public getRemoveColorsTolerances(Z)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;",
            ">;"
        }
    .end annotation

    if-nez p1, :cond_6

    const/4 v2, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    return-object p1

    :cond_6
    new-instance p1, Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v2, 0x6

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_18
    const/4 v2, 0x1

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_18

    :cond_2e
    return-object p1
.end method

.method getRenderScaleF()F
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderScaleF:F

    goto :goto_a

    :cond_7
    const/4 v1, 0x5

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_a
    return v0
.end method

.method public getSaturation()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saturation:I

    return v0
.end method

.method public getShadowColor()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_color:I

    return v0
.end method

.method public getShadowEnabled()Z
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x2

    return v0
.end method

.method public getShadow_dx()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dx:I

    const/4 v1, 0x0

    return v0
.end method

.method public getShadow_dy()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dy:I

    return v0
.end method

.method public getShadow_radius()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_radius:F

    const/4 v1, 0x1

    float-to-int v0, v0

    return v0
.end method

.method public getShapeHeight()F
    .registers 3

    const/4 v1, 0x4

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    return v0
.end method

.method public getShapeOpacity()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacity:I

    return v0
.end method

.method public getShapeType()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    const/4 v1, 0x1

    return v0
.end method

.method public getShapeWidth()F
    .registers 3

    const/4 v1, 0x7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    return v0
.end method

.method public getStrokeColor()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    return v0
.end method

.method public getStrokeEnabled()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    return v0
.end method

.method public getStrokeRadius()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    const/4 v1, 0x3

    return v0
.end method

.method public getTextRotationX()I
    .registers 3

    const/4 v1, 0x7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationX:I

    return v0
.end method

.method public getTextRotationY()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationY:I

    return v0
.end method

.method public getTextureScale()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureScale:I

    const/4 v1, 0x1

    return v0
.end method

.method public getTextureSrc()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v1, 0x1

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    return-object v0
.end method

.method public getThreeDDepth()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepth:I

    const/4 v1, 0x3

    return v0
.end method

.method public getThreeDDepthColorFill()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorFill:I

    const/4 v1, 0x6

    return v0
.end method

.method public getThreeDDepthDarken()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthDarken:I

    const/4 v1, 0x1

    return v0
.end method

.method public getThreeDDepthFillType()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthFillType:I

    return v0
.end method

.method public getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 3

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getThreeDLightingIntensity()I
    .registers 3

    const/4 v1, 0x5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingIntensity:I

    const/4 v1, 0x3

    return v0
.end method

.method public getThreeDLightingShadow()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingShadow:I

    return v0
.end method

.method public getThreeDLightingSpecularHardness()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingSpecularHardness:I

    const/4 v1, 0x3

    return v0
.end method

.method public getThreeDObliqueAngle()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    const/4 v1, 0x5

    return v0
.end method

.method public getThreeDQuality()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDQuality:I

    return v0
.end method

.method public getThreeDViewType()I
    .registers 3

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDViewType:I

    return v0
.end method

.method public getZoomFactor()F
    .registers 3

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getZoomFactor()F

    move-result v0

    const/4 v1, 0x4

    return v0
.end method

.method public hideTemp()V
    .registers 3

    const/4 v1, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    if-nez v0, :cond_b

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setHidden(Z)V

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpHidden:Z

    :cond_b
    return-void
.end method

.method public invalidate()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    if-nez v0, :cond_a

    invoke-super {p0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->invalidate()V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidateParent()V

    :cond_a
    return-void
.end method

.method public invalidate(IIII)V
    .registers 7

    const/4 v1, 0x4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    const/4 v1, 0x7

    if-nez v0, :cond_c

    invoke-super {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->invalidate(IIII)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidateParent()V

    :cond_c
    return-void
.end method

.method public invalidate(Landroid/graphics/Rect;)V
    .registers 4

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    if-nez v0, :cond_c

    const/4 v1, 0x0

    invoke-super {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->invalidate(Landroid/graphics/Rect;)V

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidateParent()V

    :cond_c
    return-void
.end method

.method invertVector(Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .registers 6

    const/4 v3, 0x4

    new-instance v0, Landroid/graphics/PointF;

    const/4 v3, 0x6

    iget v1, p1, Landroid/graphics/PointF;->x:F

    const/4 v3, 0x7

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v3, 0x3

    mul-float v1, v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    mul-float p1, p1, v2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x5

    return-object v0
.end method

.method public isBezierMaskEnabled()Z
    .registers 3

    const/4 v1, 0x4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    return v0
.end method

.method public isBezierMaskIn()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskIn:Z

    return v0
.end method

.method public isBitmapCircularCrop()Z
    .registers 3

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->circularCrop:Z

    return v0
.end method

.method public isColorOverlayEnabled()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayEnabled:Z

    return v0
.end method

.method public isEmbossEnabled()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossEnabled:Z

    return v0
.end method

.method public isEmptySticker()Z
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const-string v1, "/ecpmsttym"

    const-string v1, "misc/empty"

    const/4 v2, 0x2

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x3

    if-eqz v0, :cond_29

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    const/4 v2, 0x0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    const/4 v2, 0x2

    if-ne v0, v1, :cond_29

    const/4 v0, 0x4

    const/4 v0, 0x1

    const/4 v2, 0x4

    goto :goto_2b

    :cond_29
    const/4 v2, 0x7

    const/4 v0, 0x0

    :goto_2b
    return v0
.end method

.method public isFlipHor()Z
    .registers 3

    const/4 v1, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    const/4 v1, 0x4

    return v0
.end method

.method public isFlipVer()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    return v0
.end method

.method public isHidden()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    return v0
.end method

.method public isLocked()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    const/4 v1, 0x0

    return v0
.end method

.method isNotVisible()Z
    .registers 10

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->safetyCheck()Z

    move-result v0

    const/4 v8, 0x3

    const/4 v1, 0x0

    if-nez v0, :cond_b

    return v1

    :cond_b
    const/4 v8, 0x1

    new-instance v0, Landroid/graphics/Rect;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v3

    const/4 v8, 0x2

    invoke-direct {v0, v1, v1, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getLeft()I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTop()I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getLeft()I

    move-result v4

    const/4 v8, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBottom()I

    move-result v5

    const/4 v8, 0x5

    invoke-direct {v3, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance v4, Landroid/graphics/Point;

    const/4 v8, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRight()I

    move-result v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTop()I

    move-result v6

    const/4 v8, 0x2

    invoke-direct {v4, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    new-instance v5, Landroid/graphics/Point;

    const/4 v8, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRight()I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBottom()I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    const/4 v8, 0x4

    iget v6, v2, Landroid/graphics/Point;->x:I

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v6, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    const/4 v8, 0x1

    if-nez v2, :cond_86

    iget v2, v3, Landroid/graphics/Point;->x:I

    iget v3, v3, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    if-nez v2, :cond_86

    iget v2, v4, Landroid/graphics/Point;->x:I

    const/4 v8, 0x5

    iget v3, v4, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v2

    const/4 v8, 0x4

    if-nez v2, :cond_86

    const/4 v8, 0x2

    iget v2, v5, Landroid/graphics/Point;->x:I

    const/4 v8, 0x6

    iget v3, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-nez v0, :cond_86

    const/4 v1, 0x1

    :cond_86
    return v1
.end method

.method public isPerspectiveEnabled()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectiveEnabled:Z

    const/4 v1, 0x0

    return v0
.end method

.method public isRemoveColorEnabled()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    return v0
.end method

.method public isSelected()Z
    .registers 3

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    return v0
.end method

.method public isShapeOpacityShadowInclude()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacityShadowInclude:Z

    return v0
.end method

.method public isTextureMaintainAspect()Z
    .registers 3

    const/4 v1, 0x7

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureMaintainAspect:Z

    const/4 v1, 0x3

    return v0
.end method

.method public isThreeDDepthColorAutomatic()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorAutomatic:Z

    return v0
.end method

.method public isThreeDEnabled()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    const/4 v1, 0x6

    return v0
.end method

.method public isThreeDLightingEnabled()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingEnabled:Z

    return v0
.end method

.method public isThreeDStokeInclude()Z
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDStokeInclude:Z

    return v0
.end method

.method loadResources()V
    .registers 16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    const/4 v1, 0x2

    const/4 v1, 0x0

    if-eqz v0, :cond_13a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v0

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/high16 v3, 0x42c80000    # 100.0f

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x5

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v6, 0x0

    if-ne v0, v2, :cond_d3

    :try_start_1c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-static {v2, v7}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v7

    mul-float v2, v2, v7

    float-to-int v2, v2

    aget-object v7, v0, v6

    array-length v8, v0
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_40} :catch_d0

    const/4 v9, 0x5

    const/4 v9, 0x0

    :goto_42
    const-string v10, "/"

    if-ge v9, v8, :cond_ad

    :try_start_46
    aget-object v11, v0, v9

    const-string v12, "muphb"

    const-string v12, "thumb"

    invoke-virtual {v11, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_aa

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v13}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-static {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object v12

    aget v13, v12, v6

    int-to-float v13, v13

    iget-boolean v14, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-eqz v14, :cond_81

    iget-object v14, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v14}, Landroid/graphics/RectF;->width()F

    move-result v14

    div-float/2addr v14, v3

    goto :goto_83

    :cond_81
    const/high16 v14, 0x3f800000    # 1.0f

    :goto_83
    mul-float v13, v13, v14

    float-to-int v13, v13

    aput v13, v12, v6

    aget v13, v12, v5

    int-to-float v13, v13

    iget-boolean v14, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-eqz v14, :cond_97

    iget-object v14, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v14}, Landroid/graphics/RectF;->height()F

    move-result v14

    div-float/2addr v14, v3

    goto :goto_99

    :cond_97
    const/high16 v14, 0x3f800000    # 1.0f

    :goto_99
    mul-float v13, v13, v14

    float-to-int v13, v13

    aput v13, v12, v5

    aget v13, v12, v6

    aget v12, v12, v5

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    if-lt v12, v2, :cond_aa

    move-object v7, v11

    goto :goto_ad

    :cond_aa
    add-int/lit8 v9, v9, 0x1

    goto :goto_42

    :cond_ad
    :goto_ad
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->loadBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_46 .. :try_end_cf} :catch_d0

    goto :goto_13c

    :catch_d0
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    goto :goto_13c

    :cond_d3
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v0

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v0, v2, :cond_13c

    :try_start_dd
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v0

    aget v2, v0, v6

    int-to-float v2, v2

    iget-boolean v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-eqz v7, :cond_f6

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v7

    div-float/2addr v7, v3

    goto :goto_f8

    :cond_f6
    const/high16 v7, 0x3f800000    # 1.0f

    :goto_f8
    mul-float v2, v2, v7

    float-to-int v2, v2

    aput v2, v0, v6

    aget v2, v0, v5

    int-to-float v2, v2

    iget-boolean v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-eqz v7, :cond_10b

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v4, v3

    :cond_10b
    mul-float v2, v2, v4

    float-to-int v2, v2

    aput v2, v0, v5

    aget v2, v0, v6

    aget v0, v0, v5

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v4

    mul-float v3, v3, v4

    float-to-int v3, v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v5

    mul-float v4, v4, v5

    float-to-int v4, v4

    invoke-static {v2, v0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;
    :try_end_136
    .catch Ljava/lang/Exception; {:try_start_dd .. :try_end_136} :catch_137

    goto :goto_13c

    :catch_137
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    goto :goto_13c

    :cond_13a
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    :cond_13c
    :goto_13c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->layersListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;

    if-eqz v0, :cond_145

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;->imageChanged(Z)V

    :cond_145
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->updateHandlePos()V

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepth:I

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    const/4 v2, 0x2

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v6, 0x4

    const/4 v6, 0x0

    invoke-direct {v3, v6, v6, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget-boolean v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectiveEnabled:Z

    const/4 v5, 0x0

    const/4 v5, 0x2

    const/4 v8, 0x1

    const/4 v8, 0x3

    const/4 v9, 0x1

    const/4 v9, 0x0

    if-eqz v4, :cond_b7

    iget-boolean v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisablePerspective:Z

    if-nez v4, :cond_b7

    new-instance v4, Landroid/graphics/Matrix;

    invoke-direct {v4}, Landroid/graphics/Matrix;-><init>()V

    const/16 v10, 0x8

    new-array v11, v10, [F

    aput v6, v11, v9

    aput v6, v11, v2

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    aput v12, v11, v5

    aput v6, v11, v8

    const/4 v13, 0x5

    const/4 v13, 0x4

    aput v12, v11, v13

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v14, 0x7

    const/4 v14, 0x5

    aput v12, v11, v14

    const/4 v15, 0x1

    const/4 v15, 0x6

    aput v6, v11, v15

    const/16 v16, 0x7

    aput v12, v11, v16

    new-array v10, v10, [F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v6, v6, v12

    aput v6, v10, v9

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v6, v6, v12

    aput v6, v10, v2

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v6, v6, v12

    aput v6, v10, v5

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v6, v6, v12

    aput v6, v10, v8

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v6, v6, v12

    aput v6, v10, v13

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v6, v6, v12

    aput v6, v10, v14

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v6, v6, v12

    aput v6, v10, v15

    const/4 v6, 0x6

    const/4 v6, 0x7

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v12, v12, Landroid/graphics/PointF;->y:F

    iget v13, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v12, v12, v13

    aput v12, v10, v6

    const/4 v14, 0x6

    const/4 v14, 0x0

    const/4 v15, 0x4

    const/4 v15, 0x4

    move-object v6, v10

    move-object v10, v4

    const/4 v12, 0x7

    const/4 v12, 0x0

    move-object v13, v6

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    invoke-virtual {v7, v4}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    :cond_b7
    new-instance v4, Landroid/graphics/Camera;

    invoke-direct {v4}, Landroid/graphics/Camera;-><init>()V

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationY:I

    invoke-direct {v0, v6, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->clipAngle(IZ)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/Camera;->rotateY(F)V

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationX:I

    invoke-direct {v0, v6, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->clipAngle(IZ)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4, v6}, Landroid/graphics/Camera;->rotateX(F)V

    new-instance v6, Landroid/graphics/Camera;

    invoke-direct {v6}, Landroid/graphics/Camera;-><init>()V

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationY:I

    invoke-direct {v0, v10, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->clipAngle(IZ)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v6, v10}, Landroid/graphics/Camera;->rotateY(F)V

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationX:I

    invoke-direct {v0, v10, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->clipAngle(IZ)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v6, v10}, Landroid/graphics/Camera;->rotateX(F)V

    int-to-float v1, v1

    const/4 v10, 0x3

    const/4 v10, 0x0

    invoke-virtual {v6, v10, v10, v1}, Landroid/graphics/Camera;->translate(FFF)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v0, v7, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v10, v11}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    const-string v12, "0c00000"

    const-string v12, "#000000"

    invoke-static {v12}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setColor(I)V

    iget-boolean v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    if-eqz v10, :cond_131

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    if-nez v10, :cond_131

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->loadResources()V

    :cond_131
    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->validImage(Landroid/graphics/Bitmap;)Z

    move-result v10

    if-eqz v10, :cond_790

    iget-boolean v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    const/high16 v12, 0x42c80000    # 100.0f

    const/high16 v13, -0x40800000    # -1.0f

    const/4 v14, 0x2

    const/4 v14, 0x0

    if-eqz v10, :cond_486

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    const/4 v15, -0x4

    const/4 v15, -0x1

    if-ne v10, v15, :cond_486

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v15

    mul-float v10, v10, v15

    float-to-int v10, v10

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v17

    mul-float v15, v15, v17

    float-to-int v15, v15

    sget-object v11, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v10, v15, v11}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    iput-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    new-instance v10, Landroid/graphics/Canvas;

    invoke-direct {v10}, Landroid/graphics/Canvas;-><init>()V

    iput-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v10, v11}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v10}, Landroid/graphics/Canvas;->save()I

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v11

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v15

    invoke-virtual {v10, v11, v15}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v10, v2}, Landroid/graphics/Paint;->setDither(Z)V

    new-instance v10, Landroid/graphics/RectF;

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v8, 0x3

    const/4 v8, 0x0

    invoke-direct {v10, v8, v8, v11, v15}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->boundsToDraw:Landroid/graphics/RectF;

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->boundsToDraw:Landroid/graphics/RectF;

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    invoke-virtual {v0, v10, v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateRect(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object v10

    iput-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpRegion:Landroid/graphics/RectF;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    invoke-virtual {v0, v8, v10, v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;

    move-result-object v10

    iput-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->absoluteRegion:Landroid/graphics/Rect;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v10}, Landroid/graphics/Canvas;->save()I

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-boolean v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    if-eqz v11, :cond_1c6

    const/high16 v11, -0x40800000    # -1.0f

    goto :goto_1c8

    :cond_1c6
    const/high16 v11, 0x3f800000    # 1.0f

    :goto_1c8
    iget-boolean v15, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    if-eqz v15, :cond_1cf

    const/high16 v15, -0x40800000    # -1.0f

    goto :goto_1d1

    :cond_1cf
    const/high16 v15, 0x3f800000    # 1.0f

    :goto_1d1
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->boundsToDraw:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->boundsToDraw:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v9

    invoke-virtual {v10, v11, v15, v5, v9}, Landroid/graphics/Canvas;->scale(FFFF)V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    int-to-float v9, v9

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->boundsToDraw:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->boundsToDraw:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    invoke-virtual {v5, v9, v10, v11}, Landroid/graphics/Canvas;->rotate(FFF)V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->absoluteRegion:Landroid/graphics/Rect;

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpRegion:Landroid/graphics/RectF;

    iget-object v15, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v9, v10, v11, v15}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v14}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v2}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v9, Landroid/graphics/PorterDuffXfermode;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v9, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-boolean v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->circularCrop:Z

    if-eqz v9, :cond_231

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->boundsToDraw:Landroid/graphics/RectF;

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    invoke-virtual {v0, v10, v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateRect(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getOvalPath(Landroid/graphics/RectF;)Landroid/graphics/Path;

    move-result-object v10

    invoke-virtual {v9, v10, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_231
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    if-eqz v9, :cond_28f

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v9}, Landroid/graphics/Canvas;->save()I

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpRegion:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpRegion:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v8}, Landroid/graphics/RectF;->width()F

    move-result v10

    div-float v10, v12, v10

    invoke-virtual {v8}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float v11, v12, v11

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget v10, v8, Landroid/graphics/RectF;->left:F

    div-float/2addr v10, v12

    mul-float v10, v10, v13

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpRegion:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->width()F

    move-result v11

    mul-float v10, v10, v11

    iget v8, v8, Landroid/graphics/RectF;->top:F

    div-float/2addr v8, v12

    mul-float v8, v8, v13

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpRegion:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    mul-float v8, v8, v11

    invoke-virtual {v9, v10, v8}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8, v2}, Landroid/graphics/Paint;-><init>(I)V

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpRegion:Landroid/graphics/RectF;

    invoke-static {v9, v8, v10, v11, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->drawMasks(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;Landroid/graphics/RectF;Landroid/graphics/BitmapShader;)V

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v8}, Landroid/graphics/Canvas;->restore()V

    :cond_28f
    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v8}, Landroid/graphics/Canvas;->restore()V

    iget-boolean v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    if-eqz v8, :cond_312

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    if-nez v8, :cond_29f

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->recreateBezierMaskPath()V

    :cond_29f
    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    if-eqz v8, :cond_312

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidRect(Landroid/graphics/RectF;)Z

    move-result v8

    if-eqz v8, :cond_312

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v8}, Landroid/graphics/Canvas;->save()I

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v10

    div-float/2addr v9, v10

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->height()F

    move-result v11

    div-float/2addr v10, v11

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    neg-float v9, v9

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->top:F

    neg-float v10, v10

    invoke-virtual {v8, v9, v10}, Landroid/graphics/Canvas;->translate(FF)V

    iget-boolean v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskIn:Z

    if-eqz v8, :cond_2f2

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_2e0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_30d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Path;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v10, v9, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_2e0

    :cond_2f2
    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->left:F

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    iget-object v15, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iget v15, v15, Landroid/graphics/RectF;->right:F

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->bottom:F

    invoke-static {v9, v10, v11, v15, v12}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->invertPath(Ljava/util/ArrayList;FFFF)Landroid/graphics/Path;

    move-result-object v9

    invoke-virtual {v8, v9, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_30d
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V

    :cond_312
    :try_start_312
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v5}, Landroid/graphics/Canvas;->restore()V
    :try_end_317
    .catch Ljava/lang/IllegalStateException; {:try_start_312 .. :try_end_317} :catch_317

    :catch_317
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-eqz v5, :cond_31d

    iput-object v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    :cond_31d
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v5

    if-eqz v5, :cond_32c

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    if-nez v5, :cond_32c

    invoke-direct/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->loadTexture()V

    :cond_32c
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_3b2

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v5

    if-eqz v5, :cond_3b2

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v5, v14}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5}, Landroid/graphics/Canvas;-><init>()V

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v5

    new-instance v8, Landroid/graphics/BitmapShader;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    sget-object v10, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v11, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v8, v9, v10, v11}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    div-float/2addr v10, v11

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v11, v12

    iget-boolean v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureMaintainAspect:Z

    if-eqz v12, :cond_376

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Matrix;->preScale(FF)Z

    goto :goto_381

    :cond_376
    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v12

    invoke-static {v10, v11}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-virtual {v9, v12, v10}, Landroid/graphics/Matrix;->preScale(FF)Z

    :goto_381
    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderScaleF:F

    iget v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureScale:I

    int-to-float v12, v11

    mul-float v12, v12, v10

    const/high16 v15, 0x41200000    # 10.0f

    div-float/2addr v12, v15

    int-to-float v11, v11

    mul-float v10, v10, v11

    const/high16 v11, 0x41200000    # 10.0f

    div-float/2addr v10, v11

    invoke-virtual {v9, v12, v10}, Landroid/graphics/Matrix;->postScale(FF)Z

    invoke-virtual {v8, v9}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    new-instance v9, Landroid/graphics/Paint;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-direct {v9, v10}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    invoke-virtual {v9, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v8, v10}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    const/4 v10, 0x3

    const/4 v10, 0x0

    invoke-virtual {v8, v5, v10, v10, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_3b2
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    if-eqz v5, :cond_3cf

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-direct {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->MakeTransparent(Landroid/graphics/Bitmap;)V

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorBlur:I

    if-eqz v5, :cond_3cf

    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    int-to-float v5, v5

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v9

    mul-float v5, v5, v9

    float-to-int v5, v5

    invoke-virtual {v0, v8, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->blurMask(Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    :cond_3cf
    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getStrokeEnabled()Z

    move-result v5

    if-eqz v5, :cond_3e1

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v8

    invoke-virtual {v0, v5, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->updateStroke(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    :cond_3e1
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_40a

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getStrokeEnabled()Z

    move-result v5

    if-eqz v5, :cond_3fe

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_3fe

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v8

    invoke-virtual {v0, v5, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->updateShadow(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_shadow:Landroid/graphics/Bitmap;

    goto :goto_40a

    :cond_3fe
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v8

    invoke-virtual {v0, v5, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->updateShadow(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_shadow:Landroid/graphics/Bitmap;

    :cond_40a
    :goto_40a
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayEnabled:Z

    if-eqz v5, :cond_44c

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v2}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v8, Landroid/graphics/Rect;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    const/4 v11, 0x4

    const/4 v11, 0x0

    invoke-direct {v8, v11, v11, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayFillType:I

    if-ne v9, v2, :cond_430

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayColor:I

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_43d

    :cond_430
    const/4 v10, 0x0

    const/4 v10, 0x2

    if-ne v9, v10, :cond_43d

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v9, v8}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v9

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :cond_43d
    :goto_43d
    new-instance v9, Landroid/graphics/PorterDuffXfermode;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v9, v10}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v9, v8, v5}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    :cond_44c
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_enabled:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_460

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v8

    invoke-virtual {v0, v5, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->updateInnerShadow(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_inner_shadow:Landroid/graphics/Bitmap;

    :cond_460
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossEnabled:Z

    if-eqz v5, :cond_472

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v8

    const/4 v9, 0x3

    const/4 v9, 0x0

    invoke-virtual {v0, v5, v8, v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossImage(Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_emboss:Landroid/graphics/Bitmap;

    :cond_472
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    if-eqz v5, :cond_482

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRenderScaleF()F

    move-result v8

    invoke-virtual {v0, v5, v8, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossImage(Landroid/graphics/Bitmap;FZ)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    :cond_482
    const/4 v5, 0x3

    const/4 v5, 0x0

    iput-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    :cond_486
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    if-nez v5, :cond_7e5

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->validImage(Landroid/graphics/Bitmap;)Z

    move-result v5

    if-eqz v5, :cond_7e5

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setDither(Z)V

    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    if-eqz v5, :cond_56c

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-eqz v5, :cond_56c

    const/4 v8, 0x6

    const/4 v8, 0x3

    if-eq v5, v8, :cond_56c

    const/4 v8, 0x1

    const/4 v8, 0x2

    if-eq v5, v8, :cond_56c

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    new-instance v8, Landroid/graphics/PorterDuffColorFilter;

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_color:I

    invoke-virtual {v0, v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->solidColor(I)I

    move-result v9

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v8, v9, v10}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_color:I

    invoke-static {v8}, Landroid/graphics/Color;->alpha(I)I

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isShapeOpacityShadowInclude()Z

    move-result v8

    if-eqz v8, :cond_4d7

    invoke-direct {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    :cond_4d7
    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-boolean v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    if-eqz v8, :cond_520

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDViewType:I

    if-ne v8, v2, :cond_4f2

    invoke-virtual {v0, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    goto :goto_520

    :cond_4f2
    const/4 v9, 0x4

    const/4 v9, 0x3

    if-ne v8, v9, :cond_520

    new-instance v8, Landroid/graphics/PointF;

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    int-to-double v9, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    double-to-float v9, v9

    mul-float v9, v9, v1

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    int-to-double v10, v10

    invoke-static {v10, v11}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v10, v10

    mul-float v10, v10, v13

    mul-float v10, v10, v1

    invoke-direct {v8, v9, v10}, Landroid/graphics/PointF;-><init>(FF)V

    iget v9, v8, Landroid/graphics/PointF;->x:F

    iget v8, v8, Landroid/graphics/PointF;->y:F

    invoke-virtual {v7, v9, v8}, Landroid/graphics/Canvas;->translate(FF)V

    :cond_520
    :goto_520
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dx:I

    int-to-float v8, v8

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dy:I

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Canvas;->translate(FF)V

    iget-boolean v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    if-eqz v8, :cond_536

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    add-int/2addr v8, v9

    goto :goto_538

    :cond_536
    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    :goto_538
    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_shadow:Landroid/graphics/Bitmap;

    new-instance v10, Landroid/graphics/Rect;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_shadow:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    const/4 v15, 0x5

    const/4 v15, 0x0

    invoke-direct {v10, v15, v15, v11, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v11, Landroid/graphics/RectF;

    neg-int v12, v8

    int-to-float v12, v12

    iget v15, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    int-to-float v8, v8

    add-float/2addr v15, v8

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v14, v8

    invoke-direct {v11, v12, v12, v15, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v7, v9, v10, v11, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    if-eqz v5, :cond_56c

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v0, v7, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    :cond_56c
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    if-eqz v5, :cond_6cd

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthDarken:I

    int-to-float v8, v8

    const/high16 v9, 0x42c80000    # 100.0f

    div-float/2addr v8, v9

    const/high16 v9, 0x435c0000    # 220.0f

    mul-float v8, v8, v9

    float-to-int v8, v8

    const/4 v9, 0x1

    const/4 v9, 0x0

    invoke-static {v8, v9, v9, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    invoke-direct {v0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    new-instance v9, Landroid/graphics/PorterDuffColorFilter;

    sget-object v10, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v9, v8, v10}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDQuality:I

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x3f800000    # 1.0f

    div-float v11, v9, v8

    div-float v8, v1, v11

    float-to-double v8, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v8

    double-to-int v8, v8

    new-instance v9, Landroid/graphics/Rect;

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    const/4 v14, 0x0

    const/4 v14, 0x0

    invoke-direct {v9, v14, v14, v10, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v10, Landroid/graphics/RectF;

    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v15, 0x7

    const/4 v15, 0x0

    invoke-direct {v10, v15, v15, v12, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12}, Landroid/graphics/Paint;-><init>()V

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    invoke-static {v14}, Landroid/graphics/Color;->alpha(I)I

    move-result v14

    invoke-virtual {v12, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-direct {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-boolean v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    if-eqz v14, :cond_625

    new-instance v14, Landroid/graphics/Rect;

    new-instance v15, Landroid/graphics/Rect;

    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    invoke-virtual {v13}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    move-object/from16 v18, v3

    move-object/from16 v18, v3

    const/4 v3, 0x5

    const/4 v3, 0x0

    invoke-direct {v15, v3, v3, v13, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-direct {v14, v15}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    new-instance v2, Landroid/graphics/RectF;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    neg-int v13, v3

    int-to-float v13, v13

    neg-int v15, v3

    int-to-float v15, v15

    move-object/from16 v19, v14

    move-object/from16 v19, v14

    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    move/from16 v20, v1

    move/from16 v20, v1

    int-to-float v1, v3

    add-float/2addr v14, v1

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    int-to-float v3, v3

    add-float/2addr v1, v3

    invoke-direct {v2, v13, v15, v14, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object/from16 v1, v19

    goto :goto_62f

    :cond_625
    move/from16 v20, v1

    move/from16 v20, v1

    move-object/from16 v18, v3

    const/4 v1, 0x5

    const/4 v1, 0x0

    const/4 v2, 0x5

    const/4 v2, 0x0

    :goto_62f
    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDViewType:I

    const/4 v13, 0x5

    const/4 v13, 0x1

    if-ne v3, v13, :cond_66c

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    const/4 v3, 0x7

    const/4 v3, 0x0

    :goto_63a
    if-ge v3, v8, :cond_665

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v13, -0x40800000    # -1.0f

    mul-float v14, v11, v13

    const/4 v13, 0x7

    const/4 v13, 0x0

    invoke-virtual {v6, v13, v13, v14}, Landroid/graphics/Camera;->translate(FFF)V

    invoke-virtual {v0, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    iget-boolean v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    if-eqz v14, :cond_65a

    iget-boolean v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDStokeInclude:Z

    if-eqz v14, :cond_65a

    if-eqz v2, :cond_65a

    iget-object v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v14, v1, v2, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_65a
    iget-object v14, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v14, v9, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_63a

    :cond_665
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v0, v7, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyCamera(Landroid/graphics/Canvas;Landroid/graphics/Camera;)V

    goto :goto_6cf

    :cond_66c
    const/4 v4, 0x2

    const/4 v4, 0x3

    if-ne v3, v4, :cond_6cf

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    new-instance v3, Landroid/graphics/PointF;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    int-to-double v13, v4

    invoke-static {v13, v14}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Math;->cos(D)D

    move-result-wide v13

    double-to-float v4, v13

    mul-float v4, v4, v20

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    int-to-double v13, v6

    invoke-static {v13, v14}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v6, v13

    const/high16 v11, -0x40800000    # -1.0f

    mul-float v6, v6, v11

    mul-float v6, v6, v20

    invoke-direct {v3, v4, v6}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v3, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->divideVector(Landroid/graphics/PointF;I)Landroid/graphics/PointF;

    move-result-object v4

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invertVector(Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object v4

    iget v6, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v7, v6, v3}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v3, 0x7

    const/4 v3, 0x0

    :goto_6a9
    if-ge v3, v8, :cond_6c9

    iget v6, v4, Landroid/graphics/PointF;->x:F

    iget v11, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {v7, v6, v11}, Landroid/graphics/Canvas;->translate(FF)V

    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    if-eqz v6, :cond_6c1

    iget-boolean v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDStokeInclude:Z

    if-eqz v6, :cond_6c1

    if-eqz v2, :cond_6c1

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v6, v1, v2, v12}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_6c1
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    invoke-virtual {v7, v6, v9, v10, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6a9

    :cond_6c9
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_6cf

    :cond_6cd
    move-object/from16 v18, v3

    :cond_6cf
    :goto_6cf
    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    if-eqz v1, :cond_71c

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-eqz v1, :cond_71c

    const/4 v2, 0x4

    const/4 v2, 0x3

    if-eq v1, v2, :cond_71c

    const/4 v2, 0x6

    const/4 v2, 0x2

    if-eq v1, v2, :cond_71c

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacity:I

    const/16 v3, 0x64

    if-ne v2, v3, :cond_6f4

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_6f7

    :cond_6f4
    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    :goto_6f7
    const/4 v2, 0x0

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    neg-int v5, v4

    int-to-float v5, v5

    neg-int v6, v4

    int-to-float v6, v6

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    int-to-float v9, v4

    add-float/2addr v8, v9

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    int-to-float v4, v4

    add-float/2addr v9, v4

    invoke-direct {v3, v5, v6, v8, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x7

    const/4 v4, 0x0

    invoke-virtual {v7, v2, v4, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_71c
    new-instance v1, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v2, 0x1

    const/4 v2, 0x3

    const/4 v3, 0x4

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {v7, v1}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x3

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v2, 0x2

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    invoke-virtual/range {p0 .. p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapToDraw()Landroid/graphics/Bitmap;

    move-result-object v2

    move-object/from16 v3, v18

    const/4 v4, 0x6

    const/4 v4, 0x0

    invoke-virtual {v7, v2, v4, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_enabled:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_7e5

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->dragID:I

    if-eqz v1, :cond_7e5

    const/4 v2, 0x5

    const/4 v2, 0x3

    if-eq v1, v2, :cond_7e5

    const/4 v2, 0x1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_7e5

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    new-instance v2, Landroid/graphics/PorterDuffColorFilter;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->solidColor(I)I

    move-result v4

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v4, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyAlphaToPaint(Landroid/graphics/Paint;)V

    const/4 v2, 0x1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_inner_shadow:Landroid/graphics/Bitmap;

    const/4 v4, 0x6

    const/4 v4, 0x0

    invoke-virtual {v7, v2, v4, v3, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_7e5

    :cond_790
    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    if-nez v1, :cond_7e5

    new-instance v8, Landroid/graphics/Paint;

    const/4 v1, 0x4

    const/4 v1, 0x1

    invoke-direct {v8, v1}, Landroid/graphics/Paint;-><init>(I)V

    const-string v1, "6fs3434"

    const-string v1, "#f44336"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v7, v3, v8}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v1, -0x1

    const/4 v1, -0x1

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {v8, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    const v9, 0x3e99999a    # 0.3f

    mul-float v2, v1, v9

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v4, v3, v9

    const v10, 0x3f333333    # 0.7f

    mul-float v5, v1, v10

    mul-float v6, v3, v10

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float v2, v1, v9

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v4, v3, v10

    mul-float v5, v1, v10

    mul-float v6, v3, v9

    move-object/from16 v1, p1

    move-object/from16 v1, p1

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_7e5
    :goto_7e5
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    if-eqz v1, :cond_812

    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    if-nez v1, :cond_812

    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    if-nez v1, :cond_812

    const/4 v2, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/4 v3, 0x0

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelectedBorder:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->paintSelected:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual/range {p0 .. p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->drawHandles(Landroid/graphics/Canvas;)V

    :cond_812
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float p1, p1

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v1, 0x6

    float-to-int p1, p1

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    const/4 v1, 0x0

    int-to-float p2, p2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setMeasuredDimension(II)V

    return-void
.end method

.method public postInvalidate()V
    .registers 3

    const/4 v1, 0x4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    if-nez v0, :cond_8

    invoke-super {p0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->postInvalidate()V

    :cond_8
    return-void
.end method

.method public postInvalidate(IIII)V
    .registers 7

    const/4 v1, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    if-nez v0, :cond_8

    invoke-super {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->postInvalidate(IIII)V

    :cond_8
    const/4 v1, 0x0

    return-void
.end method

.method public rearrange(IIII)V
    .registers 8

    if-eqz p2, :cond_28

    if-eqz p1, :cond_28

    const/4 v2, 0x2

    if-eqz p3, :cond_28

    if-nez p4, :cond_a

    goto :goto_28

    :cond_a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v0

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v1

    const/4 v2, 0x6

    int-to-float p3, p3

    const/4 v2, 0x6

    div-float/2addr v0, p3

    int-to-float p3, p4

    div-float/2addr v1, p3

    const/4 v2, 0x5

    int-to-float p1, p1

    mul-float v0, v0, p1

    const/4 v2, 0x5

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    int-to-float p1, p2

    mul-float v1, v1, p1

    const/4 v2, 0x5

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    :cond_28
    :goto_28
    const/4 v2, 0x1

    return-void
.end method

.method public relativeScale(F)V
    .registers 5

    const/4 v2, 0x6

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    const/4 v2, 0x3

    mul-float v0, v0, p1

    const/4 v2, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float v1, v1, p1

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setDims(FF)V

    const/4 v2, 0x0

    return-void
.end method

.method public removeTexture()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public requestLayout()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->frozen:Z

    if-nez v0, :cond_8

    const/4 v1, 0x4

    invoke-super {p0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->requestLayout()V

    :cond_8
    return-void
.end method

.method public resetCropPortion()V
    .registers 5

    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42c80000    # 100.0f

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2, v1, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    return-void
.end method

.method public restorePerspectivePoints()V
    .registers 5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x4

    invoke-virtual {v0, v2, v1}, Landroid/graphics/PointF;->set(FF)V

    const/4 v3, 0x1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    invoke-virtual {v0, v2, v2}, Landroid/graphics/PointF;->set(FF)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    const/4 v3, 0x4

    return-void
.end method

.method public restoreRotations()V
    .registers 4

    const/4 v0, 0x0

    const/4 v2, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisable3DRots:Z

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisablePerspective:Z

    const/4 v2, 0x0

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRot:Z

    if-eqz v1, :cond_12

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRot:Z

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(I)V

    :cond_12
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    return-void
.end method

.method public rotate3d(II)V
    .registers 4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationX:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationY:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method rotateRect(Landroid/graphics/RectF;I)Landroid/graphics/RectF;
    .registers 7

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p2, p2

    const/4 v3, 0x2

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/4 v3, 0x7

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result p1

    const/4 v3, 0x0

    invoke-virtual {v1, p2, v2, p1}, Landroid/graphics/Matrix;->setRotate(FFF)V

    const/4 v3, 0x6

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-object v0
.end method

.method public rotateShape(I)V
    .registers 4

    int-to-float p1, p1

    const/4 v0, 0x2

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(FZ)V

    return-void
.end method

.method public saveToBundle()Landroid/os/Bundle;
    .registers 9

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v7, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    const-string v2, "shapeReference"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x4

    const-string v2, "shapeRotation"

    const/4 v7, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v1

    float-to-int v1, v1

    const/4 v7, 0x3

    const-string v2, "Xshmea"

    const-string v2, "shapeX"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v1

    float-to-int v1, v1

    const/4 v7, 0x2

    const-string v2, "shapeY"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x4

    const-string v2, "hisdoWepta"

    const-string v2, "shapeWidth"

    const/4 v7, 0x5

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "shapeHeight"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x5

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    const-string v2, "shapeOldContainerWidth"

    const/4 v7, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    const-string v2, "shapeOldContainerHeight"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    const-string v2, "shapeImageShapeType"

    const/4 v7, 0x4

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    const/4 v7, 0x4

    const/4 v2, 0x1

    const/4 v7, 0x4

    const/4 v3, 0x0

    if-eqz v1, :cond_7d

    const/4 v7, 0x5

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpHidden:Z

    const/4 v7, 0x4

    if-nez v1, :cond_7d

    const/4 v7, 0x2

    const/4 v1, 0x1

    goto :goto_7e

    :cond_7d
    const/4 v1, 0x0

    :goto_7e
    const/4 v7, 0x1

    const-string v4, "objectHidden"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v7, 0x4

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    const/4 v7, 0x0

    const-string v4, "dcbcLbkoetoj"

    const-string v4, "objectLocked"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v7, 0x3

    const-string v1, "emagV2tcphSaers"

    const-string v1, "shapeImageSrcV2"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v7, 0x0

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "shapeImageSrc"

    const/4 v7, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v7, 0x4

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapPortion(Z)Landroid/graphics/RectF;

    move-result-object v1

    const/4 v7, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapInRotation()I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isBitmapCircularCrop()Z

    move-result v4

    iget-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    const/4 v7, 0x3

    invoke-static {v1, v2, v4, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->makeBundle(Landroid/graphics/RectF;IZZZ)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "shapeImageCropInfo"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v7, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_color:I

    const-string v2, "shapeShadowColor"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_radius:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "shapeShadowRadius"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dx:I

    const-string v2, "shapeShadowDx"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dy:I

    const-string v2, "shapeShadowDy"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_enabled:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const-string v2, "shapeShadowEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    const/4 v7, 0x2

    const-string v2, "shapeInnerColor"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_radius:I

    const-string v2, "shapeInnerRadius"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dx:I

    const-string v2, "eepnrsDpxanh"

    const-string v2, "shapeInnerDx"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dy:I

    const-string v2, "shapeInnerDy"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_enabled:Ljava/lang/Boolean;

    const/4 v7, 0x4

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v7, 0x0

    const-string v2, "shapeInnerEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isEmbossEnabled()Z

    move-result v1

    const-string v2, "shapeEmbossEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossLightAngle()I

    move-result v1

    const-string v2, "shapeEmbossLightAngle"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossIntensity()I

    move-result v1

    const/4 v7, 0x6

    const-string v2, "teEnnspmctsyoiesbIhs"

    const-string v2, "shapeEmbossIntensity"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossAmbient()I

    move-result v1

    const-string v2, "issAsmhbbtsaemenop"

    const-string v2, "shapeEmbossAmbient"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossHardness()I

    move-result v1

    const-string v2, "anembEsmorsepHshads"

    const-string v2, "shapeEmbossHardness"

    const/4 v7, 0x5

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossBevel()I

    move-result v1

    const/4 v7, 0x3

    const-string v2, "shapeEmbossBevel"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x5

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    const-string v2, "shapeStrokeEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    const-string v2, "shapeStrokeWidth"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x3

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    const-string v2, "shapeStrokeColor"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayEnabled:Z

    const-string v2, "shapeColorOverlayEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayColor:I

    const-string v2, "shapeColorOverlayColor"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayFillType:I

    const-string v2, "TsfCo"

    const-string v2, "sCOfT"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const-string v2, "sCOG"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x4

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationX:I

    const-string v2, "shapeRotationX"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->RotationY:I

    const-string v2, "shapeRotationY"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isRemoveColorEnabled()Z

    move-result v1

    const/4 v7, 0x2

    const-string v2, "shapeRemoveColorEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    const/4 v7, 0x5

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v7, 0x2

    if-eqz v4, :cond_1dc

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    const/4 v7, 0x0

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iget v5, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x3

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x2

    goto :goto_1b9

    :cond_1dc
    const-string v2, "shapeRemoveColorCT"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRemoveColorBlur()I

    move-result v1

    const/4 v7, 0x0

    const-string v2, "shapeRemoveColorBlur"

    const/4 v7, 0x5

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeOpacity()I

    move-result v1

    const-string v2, "shapeOpacity"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isShapeOpacityShadowInclude()Z

    move-result v1

    const/4 v7, 0x1

    const-string v2, "wldhIbdaaophSecypeiscOtnu"

    const-string v2, "shapeOpacityShadowInclude"

    const/4 v7, 0x5

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isPerspectiveEnabled()Z

    move-result v1

    const-string v2, "shapePerspectiveEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    const/high16 v2, 0x447a0000    # 1000.0f

    mul-float v1, v1, v2

    float-to-int v1, v1

    const-string v4, "shapePerspectiveP1X"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x7

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float v1, v1, v2

    const/4 v7, 0x3

    float-to-int v1, v1

    const/4 v7, 0x5

    const-string v4, "shapePerspectiveP2X"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    const/4 v7, 0x2

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    const-string v4, "sepsXetPaipP3tervce"

    const-string v4, "shapePerspectiveP3X"

    const/4 v7, 0x1

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v7, 0x0

    const-string v4, "shapePerspectiveP4X"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    const-string v4, "shapePerspectiveP1Y"

    const/4 v7, 0x4

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    const/4 v7, 0x0

    mul-float v1, v1, v2

    const/4 v7, 0x1

    float-to-int v1, v1

    const-string v4, "shapePerspectiveP2Y"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    const-string v4, "shapePerspectiveP3Y"

    invoke-virtual {v0, v4, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    const-string v2, "shapePerspectiveP4Y"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDEnabled()Z

    move-result v1

    const-string v2, "shapeThreeDEnabled"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDViewType()I

    move-result v1

    const/4 v7, 0x6

    const-string v2, "shapeThreeDViewType"

    const/4 v7, 0x7

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepth()I

    move-result v1

    const/4 v7, 0x2

    const-string v2, "shapeThreeDDepth"

    const/4 v7, 0x3

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthFillType()I

    move-result v1

    const-string v2, "shapeThreeDDepthFillType"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthColorFill()I

    move-result v1

    const/4 v7, 0x6

    const-string v2, "shapeThreeDDepthColorFill"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    const/4 v7, 0x4

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const/4 v7, 0x3

    const-string v2, "shapeThreeDDepthGradientFillV2"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDDepthColorAutomatic()Z

    move-result v1

    const/4 v7, 0x0

    const-string v2, "shapeThreeDDepthColorAutomatic"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthDarken()I

    move-result v1

    const-string v2, "rtrkTeepapaepDhheDehnD"

    const-string v2, "shapeThreeDDepthDarken"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x7

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDStokeInclude()Z

    move-result v1

    const-string v2, "shapeThreeDStokeInclude"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDObliqueAngle()I

    move-result v1

    const-string v2, "ShpThObAng"

    const/4 v7, 0x1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDLightingEnabled()Z

    move-result v1

    const-string v2, "ebpenliLceehgrsDaThtanEdih"

    const-string v2, "shapeThreeDLightingEnabled"

    const/4 v7, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingIntensity()I

    move-result v1

    const/4 v7, 0x2

    const-string v2, "epsgnesnirhaItishLtTenhyteiD"

    const-string v2, "shapeThreeDLightingIntensity"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingShadow()I

    move-result v1

    const-string v2, "shapeThreeDLightingShadow"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingSpecularHardness()I

    move-result v1

    const/4 v7, 0x1

    const-string v2, "shapeThreeDLightingSpecularHardness"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    const-string v2, "sBmE43"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/4 v7, 0x3

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    if-eqz v1, :cond_333

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    if-eqz v1, :cond_333

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskIn:Z

    const-string v2, "BOIm9m"

    const-string v2, "sBmI9O"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    const-string v2, "sBmD21"

    const/4 v7, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_333
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    if-eqz v1, :cond_340

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "shapeBmpErMa"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_340
    const/4 v7, 0x4

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    if-eqz v1, :cond_34a

    const-string v2, "DtF6Vu"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_34a
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    if-eqz v1, :cond_353

    const-string v2, "cowrL"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_353
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeDataBundle:Landroid/os/Bundle;

    const/4 v7, 0x3

    if-eqz v1, :cond_35d

    const-string v2, "qUDmYrz"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_35d
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "sDFkd3"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->texturePortion:Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureInRot:I

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipH:Z

    invoke-static {v1, v2, v3, v4, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->makeBundle(Landroid/graphics/RectF;IZZZ)Landroid/os/Bundle;

    move-result-object v1

    const/4 v7, 0x0

    const-string v2, "J4lv1"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isTextureMaintainAspect()Z

    move-result v1

    const-string v2, "5mcUo"

    const-string v2, "5cAUm"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTextureScale()I

    move-result v1

    const-string v2, "M3XGT"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getHue()I

    move-result v1

    const/4 v7, 0x4

    const-string v2, "DL4VOEC"

    const/4 v7, 0x6

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getSaturation()I

    move-result v1

    const/4 v7, 0x0

    const-string v2, "bEsar"

    const-string v2, "Erasi"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBrightness()I

    move-result v1

    const/4 v7, 0x1

    const-string v2, "LzwWddtn"

    const-string v2, "wYdWdLnz"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getContrast()I

    move-result v1

    const-string v2, "gnnMUtYI"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 v7, 0x5

    return-object v0
.end method

.method screenBlend(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .registers 19

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    mul-int v0, v6, v7

    new-array v1, v0, [I

    const/4 v0, 0x6

    const/4 v0, 0x0

    const/4 v2, 0x2

    const/4 v2, 0x0

    :goto_16
    if-ge v2, v7, :cond_75

    const/4 v3, 0x4

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v6, :cond_6e

    mul-int v4, v2, v6

    add-int/2addr v4, v3

    move-object/from16 v5, p1

    invoke-virtual {v5, v3, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v9

    move-object/from16 v10, p2

    invoke-virtual {v10, v3, v2}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v11

    invoke-static {v11}, Landroid/graphics/Color;->alpha(I)I

    move-result v12

    invoke-static {v9}, Landroid/graphics/Color;->red(I)I

    move-result v13

    rsub-int v13, v13, 0xff

    invoke-static {v11}, Landroid/graphics/Color;->red(I)I

    move-result v14

    rsub-int v14, v14, 0xff

    mul-int v13, v13, v14

    div-int/lit16 v13, v13, 0xff

    rsub-int v13, v13, 0xff

    invoke-static {v9}, Landroid/graphics/Color;->green(I)I

    move-result v14

    rsub-int v14, v14, 0xff

    invoke-static {v11}, Landroid/graphics/Color;->green(I)I

    move-result v15

    rsub-int v15, v15, 0xff

    mul-int v14, v14, v15

    div-int/lit16 v14, v14, 0xff

    rsub-int v14, v14, 0xff

    invoke-static {v9}, Landroid/graphics/Color;->blue(I)I

    move-result v9

    rsub-int v9, v9, 0xff

    invoke-static {v11}, Landroid/graphics/Color;->blue(I)I

    move-result v11

    rsub-int v11, v11, 0xff

    mul-int v9, v9, v11

    div-int/lit16 v9, v9, 0xff

    rsub-int v9, v9, 0xff

    invoke-static {v12, v13, v14, v9}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    aput v9, v1, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_6e
    move-object/from16 v5, p1

    move-object/from16 v10, p2

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_75
    const/4 v2, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x5

    const/4 v5, 0x0

    move-object v0, v8

    move v3, v6

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v8
.end method

.method public selectMe()V
    .registers 4

    const/4 v2, 0x7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;

    if-eqz v0, :cond_e

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    if-nez v1, :cond_e

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;->onEvent_SelectShape(I)V

    :cond_e
    return-void
.end method

.method public set3dDepth(IIIZ)V
    .registers 6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepth:I

    const/4 v0, 0x2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthDarken:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDQuality:I

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDStokeInclude:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v0, 0x5

    return-void
.end method

.method public set3dDepthColor(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V
    .registers 6

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthFillType:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorFill:I

    const/4 v0, 0x2

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDDepthColorAutomatic:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public set3dEnabled(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDEnabled:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public set3dLighting(ZIIII)V
    .registers 7

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingEnabled:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossLightAngle:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingIntensity:I

    const/4 v0, 0x5

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingShadow:I

    const/4 v0, 0x0

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDLightingSpecularHardness:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public set3dObliqueAngle(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDObliqueAngle:I

    const/4 v0, 0x2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public set3dViewType(I)V
    .registers 3

    const/4 v0, 0x1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->threeDViewType:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setArrowData(Landroid/os/Bundle;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    return-void
.end method

.method public setBezierMaskBundle(Landroid/os/Bundle;)V
    .registers 3

    const/4 v0, 0x3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    return-void
.end method

.method public setBezierMaskEnabled(Z)V
    .registers 4

    const/4 v1, 0x3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    if-eq v0, p1, :cond_a

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskEnabled:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    :cond_a
    return-void
.end method

.method public setBezierMaskIn(Z)V
    .registers 4

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskIn:Z

    const/4 v1, 0x1

    if-eq v0, p1, :cond_b

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskIn:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    :cond_b
    return-void
.end method

.method public setBezierMaskPath(Ljava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskPath:Ljava/util/ArrayList;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskRect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v1

    const/4 v5, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v2

    const/4 v5, 0x3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    add-float/2addr v2, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v3, v4

    const/4 v5, 0x3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    const/4 v5, 0x4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v5, 0x3

    return-void
.end method

.method public setBezierShapeData(Landroid/os/Bundle;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    return-void
.end method

.method public setBmpPathMasks(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;)V
    .registers 4

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->isEmpty()Z

    move-result v0

    const/4 v1, 0x4

    if-nez v0, :cond_b

    const/4 v1, 0x5

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setColorOverlay(ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 6

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayEnabled:Z

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayColor:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayFillType:I

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v0, 0x6

    return-void
.end method

.method public setColorOverlayEnabled(Z)V
    .registers 3

    const/4 v0, 0x6

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->colorOverlayEnabled:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setCrop(Landroid/graphics/RectF;IZZZ)V
    .registers 13

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmapDimensions()[I

    move-result-object v0

    const/4 v1, 0x1

    const/4 v1, 0x0

    aget v2, v0, v1

    const/4 v6, 0x5

    const/4 v3, 0x1

    aget v0, v0, v3

    const/4 v6, 0x0

    invoke-virtual {p0, p1, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;

    move-result-object v0

    const/4 v6, 0x1

    div-int/lit8 v2, p2, 0x5a

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_1b

    const/4 v2, 0x3

    const/4 v2, 0x1

    goto :goto_1d

    :cond_1b
    const/4 v2, 0x5

    const/4 v2, 0x0

    :goto_1d
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    const/4 v6, 0x3

    div-int/lit8 v4, v4, 0x5a

    const/4 v6, 0x3

    rem-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_29

    const/4 v6, 0x3

    const/4 v1, 0x1

    :cond_29
    if-nez v1, :cond_2f

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    const/4 v6, 0x5

    goto :goto_31

    :cond_2f
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    :goto_31
    const/4 v6, 0x0

    if-eqz v1, :cond_38

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    const/4 v6, 0x7

    goto :goto_3a

    :cond_38
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    :goto_3a
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    int-to-float v4, v4

    div-float/2addr v3, v4

    int-to-float v0, v0

    div-float/2addr v1, v0

    const/4 v6, 0x7

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v6, 0x2

    if-nez v2, :cond_51

    mul-float v3, v4, v1

    goto :goto_54

    :cond_51
    const/4 v6, 0x4

    mul-float v3, v0, v1

    :goto_54
    const/4 v6, 0x2

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float v5, v5

    const/4 v6, 0x7

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const/4 v6, 0x2

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    const/4 v6, 0x3

    if-eqz v2, :cond_66

    mul-float v4, v4, v1

    goto :goto_68

    :cond_66
    mul-float v4, v0, v1

    :goto_68
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    int-to-float v0, v0

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->circularCrop:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    iput-boolean p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->requestLayout()V

    return-void
.end method

.method public setDims(FF)V
    .registers 5

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    const/4 v1, 0x0

    cmpl-float v0, v0, p1

    if-nez v0, :cond_e

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v1, 0x0

    cmpl-float v0, v0, p2

    if-eqz v0, :cond_2a

    :cond_e
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_width:I

    int-to-float v0, v0

    const/4 v1, 0x6

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/4 v1, 0x4

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->min_height:I

    int-to-float p1, p1

    const/4 v1, 0x4

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->requestLayout()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    :cond_2a
    return-void
.end method

.method public setEffects(IIII)V
    .registers 6

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->brightness:I

    const/4 v0, 0x6

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->contrast:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saturation:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hue:I

    const/4 v0, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyEffects()V

    const/4 v0, 0x7

    return-void
.end method

.method public setEmboss(ZIIIII)V
    .registers 8

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossEnabled:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossLightAngle:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossIntensity:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossAmbient:I

    const/4 v0, 0x1

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossHardness:I

    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->EmbossBevel:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setFlipHor(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setFlipVer(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setHidden(Z)V
    .registers 4

    const/4 v1, 0x5

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    if-eq v0, p1, :cond_d

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    :cond_d
    return-void
.end method

.method public setInnerShadow(ZIIII)V
    .registers 8

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_enabled:Ljava/lang/Boolean;

    if-eqz p1, :cond_11

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_radius:I

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dx:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dy:I

    :cond_11
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setLayersListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->layersListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;

    return-void
.end method

.method public setLocked(Z)V
    .registers 4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hidden:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->locked:Z

    if-eq v0, p1, :cond_b

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    :cond_b
    const/4 v1, 0x2

    return-void
.end method

.method setNewImgCropFromBundle(Landroid/os/Bundle;)V
    .registers 4

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;

    invoke-direct {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getPortion()Landroid/graphics/RectF;

    move-result-object p1

    const/4 v1, 0x4

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getRot()I

    move-result p1

    const/4 v1, 0x7

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmapInRotation:I

    const/4 v1, 0x5

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isCircular()Z

    move-result p1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->circularCrop:Z

    const/4 v1, 0x2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipH()Z

    move-result p1

    const/4 v1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipHor:Z

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipV()Z

    move-result p1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->flipVer:Z

    const/4 p1, 0x1

    const/4 v1, 0x4

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    return-void
.end method

.method setNewImgSrc(ILjava/lang/String;I)V
    .registers 6
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    if-eqz p2, :cond_23

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_23

    const/4 v0, 0x1

    if-ne p1, v0, :cond_16

    const/4 v1, 0x3

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;Z)V

    invoke-virtual {p0, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewImgSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;I)V

    goto :goto_2f

    :cond_16
    const/4 v0, 0x2

    const/4 v1, 0x4

    if-ne p1, v0, :cond_2f

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewImgSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;I)V

    goto :goto_2f

    :cond_23
    const/4 v1, 0x2

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v1, 0x1

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setNewImgSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;I)V

    :cond_2f
    :goto_2f
    const/4 v1, 0x1

    return-void
.end method

.method setNewImgSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;I)V
    .registers 7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    const/4 v3, 0x7

    const/4 v1, 0x0

    const/4 v3, 0x4

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bmpMasks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {p2, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->compareStrings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p2

    const/4 v3, 0x3

    if-eqz p2, :cond_29

    const/4 v3, 0x0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->isAssetFolder()Z

    move-result p2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->isAssetFolder()Z

    move-result p1

    if-eq p2, p1, :cond_2c

    :cond_29
    const/4 v3, 0x0

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    :cond_2c
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    const/4 v3, 0x3

    return-void
.end method

.method public setNewTextureSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILandroid/graphics/RectF;ZZ)V
    .registers 7

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureSrc:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureInRot:I

    const/4 v0, 0x3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->texturePortion:Landroid/graphics/RectF;

    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipH:Z

    const/4 v0, 0x6

    iput-boolean p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureFlipV:Z

    const/16 p1, 0xa

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureScale:I

    const/4 p1, 0x5

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureMaintainAspect:Z

    const/4 p1, 0x4

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v0, 0x4

    return-void
.end method

.method public setPerspectiveEnabled(Z)V
    .registers 3

    const/4 v0, 0x7

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectiveEnabled:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    return-void
.end method

.method public setPerspectivePoints(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 8

    const/4 v2, 0x4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V

    const/4 v2, 0x3

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v0, p2}, Landroid/graphics/PointF;->set(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget p2, p3, Landroid/graphics/PointF;->x:F

    iget p3, p3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, p2, p3}, Landroid/graphics/PointF;->set(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    const/4 v2, 0x5

    iget p2, p4, Landroid/graphics/PointF;->x:F

    const/4 v2, 0x6

    iget p3, p4, Landroid/graphics/PointF;->y:F

    const/4 v2, 0x1

    invoke-virtual {p1, p2, p3}, Landroid/graphics/PointF;->set(FF)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    return-void
.end method

.method public setRemoveColorBlur(I)V
    .registers 3

    const/4 v0, 0x0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorBlur:I

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    const/4 v0, 0x5

    if-eqz p1, :cond_b

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    :cond_b
    const/4 v0, 0x2

    return-void
.end method

.method public setRemoveColorEnabled(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setRemoveColorOptions(ZILjava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x2

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorBlur:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setRemoveColorOptionsPacked(ZILjava/util/ArrayList;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZI",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v3, 0x7

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorEnabled:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorBlur:I

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    const/4 p1, 0x4

    const/4 p1, 0x0

    :goto_c
    if-eqz p3, :cond_44

    add-int/lit8 p2, p1, 0x1

    :try_start_10
    const/4 v3, 0x3

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_44

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    const/4 v3, 0x4

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    const/4 v3, 0x5

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/4 v3, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x1

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    const/4 v3, 0x4

    invoke-direct {v1, v2, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_3a} :catch_3f

    const/4 v3, 0x6

    add-int/lit8 p1, p1, 0x2

    const/4 v3, 0x6

    goto :goto_c

    :catch_3f
    move-exception p1

    const/4 v3, 0x0

    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_44
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5a

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->removeColorColors:Ljava/util/ArrayList;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    const/4 p3, -0x1

    const/4 v3, 0x7

    const/16 v0, 0x64

    invoke-direct {p2, p3, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;-><init>(II)V

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v3, 0x4

    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 4

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderMode:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->renderScaleF:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unloadBitmaps()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    const/4 v0, 0x1

    return-void
.end method

.method public setShadow(ZFIII)V
    .registers 8

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_enabled:Ljava/lang/Boolean;

    if-eqz p1, :cond_1d

    const/4 v1, 0x0

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_radius:F

    const/4 v1, 0x2

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_color:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dx:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_dy:I

    const/4 v1, 0x2

    float-to-double p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    const/4 v1, 0x0

    double-to-int p1, p1

    const/4 v1, 0x5

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    :cond_1d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    const/4 v1, 0x0

    return-void
.end method

.method public setShapeData(Landroid/os/Bundle;)V
    .registers 3

    const/4 v0, 0x2

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeDataBundle:Landroid/os/Bundle;

    const/4 v0, 0x1

    return-void
.end method

.method public setShapeOpacity(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacity:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    return-void
.end method

.method public setShapeOpacityShadowInclude(Z)V
    .registers 3

    const/4 v0, 0x5

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeOpacityShadowInclude:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    return-void
.end method

.method public setShapeType(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shapeType:I

    return-void
.end method

.method public setStroke(ZII)V
    .registers 5

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setTextureMaintainAspect(Z)V
    .registers 3

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureMaintainAspect:Z

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setTextureScale(I)V
    .registers 3

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureScale:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    return-void
.end method

.method public setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SelectListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;

    const/4 v0, 0x1

    return-void
.end method

.method solidColor(I)I
    .registers 6

    const/4 v3, 0x3

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    const/16 v2, 0xff

    invoke-static {v2, v0, v1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method

.method public tempDisableRotations(ZZZ)V
    .registers 5

    const/4 v0, 0x4

    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisablePerspective:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRot:Z

    const/4 v0, 0x2

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisable3DRots:Z

    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRot:Z

    if-eqz p1, :cond_12

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    const/4 v0, 0x7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(I)V

    :cond_12
    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    const/4 v0, 0x4

    return-void
.end method

.method public toggleSelect(Z)V
    .registers 4

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    if-eq v0, p1, :cond_17

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->layersListener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;

    if-eqz p1, :cond_10

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected:Z

    const/4 v1, 0x7

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;->selectionChanged(Z)V

    :cond_10
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->requestLayout()V

    const/4 v1, 0x5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->invalidate()V

    :cond_17
    const/4 v1, 0x5

    return-void
.end method

.method public unhideTemp()V
    .registers 3

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpHidden:Z

    if-eqz v0, :cond_b

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setHidden(Z)V

    const/4 v1, 0x4

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tmpHidden:Z

    :cond_b
    return-void
.end method

.method unloadBitmaps()V
    .registers 3

    const/4 v0, 0x6

    const/4 v0, 0x0

    const/4 v1, 0x3

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->textureBmb:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_cache:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_shadow:Landroid/graphics/Bitmap;

    const/4 v1, 0x2

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_inner_shadow:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_emboss:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_stroke:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bitmap_3d_cache:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    const/4 v1, 0x7

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->need_redraw:Z

    return-void
.end method

.method public updateInnerShadow(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 13

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v9, 0x1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v9, 0x3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    const/4 v9, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v9, 0x0

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v9, 0x4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v9, 0x4

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_radius:I

    int-to-float v5, v5

    mul-float v5, v5, p2

    const v6, 0x3dcccccd    # 0.1f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const/high16 v6, -0x1000000

    invoke-virtual {v3, v6}, Landroid/graphics/Canvas;->drawColor(I)V

    new-instance v6, Landroid/graphics/BlurMaskFilter;

    sget-object v7, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v6, v5, v7}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    new-instance v5, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v5, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    const/4 v9, 0x6

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dx:I

    int-to-float v5, v5

    mul-float v5, v5, p2

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_dy:I

    int-to-float v6, v6

    mul-float v6, v6, p2

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v9, 0x2

    new-instance p2, Landroid/graphics/Rect;

    const/4 v9, 0x3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v9, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x3

    invoke-direct {p2, v7, v7, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v9, 0x2

    new-instance v5, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-direct {v5, v7, v7, v6, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v3, v2, p2, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    const/4 p2, 0x0

    invoke-virtual {v4, p2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 v9, 0x4

    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_inner_color:I

    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    const/4 v9, 0x3

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v9, 0x2

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    const/4 v9, 0x7

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    const/4 v9, 0x4

    invoke-direct {v3, v7, v7, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v5, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    const/4 v9, 0x6

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-direct {v5, v7, v7, v6, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v9, 0x3

    invoke-virtual {p2, v2, v3, v5, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    const/4 v9, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 v9, 0x2

    new-instance v2, Landroid/graphics/Rect;

    const/4 v9, 0x6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/4 v9, 0x6

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-direct {v2, v7, v7, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    const/4 v9, 0x3

    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    const/4 v9, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    invoke-direct {v3, v7, v7, v5, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p2, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object v1
.end method

.method public updateShadow(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 11

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeEnabled:Z

    if-eqz v0, :cond_b

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    const/4 v7, 0x1

    add-int/2addr v0, v1

    goto :goto_d

    :cond_b
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    :goto_d
    const/4 v7, 0x1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    add-float/2addr v1, v0

    mul-float v1, v1, p2

    const/4 v7, 0x0

    float-to-int v1, v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v2, v0

    const/4 v7, 0x3

    mul-float v2, v2, p2

    float-to-int v0, v2

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v7, 0x5

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    const/4 v7, 0x4

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v1

    const/4 v7, 0x7

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_padding:I

    int-to-float v4, v3

    mul-float v4, v4, p2

    int-to-float v3, v3

    const/4 v7, 0x5

    mul-float v3, v3, p2

    invoke-virtual {v2, v4, v3}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v7, 0x4

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    const/4 v4, 0x1

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v4, 0x3dcccccd    # 0.1f

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->shadow_radius:F

    mul-float v5, v5, p2

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result p2

    new-instance v4, Landroid/graphics/BlurMaskFilter;

    sget-object v5, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v4, p2, v5}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    new-instance p2, Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    const/4 v6, 0x0

    invoke-direct {p2, v6, v6, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v4, Landroid/graphics/Rect;

    const/4 v7, 0x1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    const/4 v7, 0x7

    invoke-direct {v4, v6, v6, v5, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v2, v1, p2, v4, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-object v0
.end method

.method public updateStroke(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;
    .registers 20

    move-object/from16 v0, p0

    move/from16 v1, p2

    move/from16 v1, p2

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    mul-int/lit8 v4, v3, 0x2

    int-to-float v4, v4

    add-float/2addr v2, v4

    mul-float v2, v2, v1

    float-to-int v2, v2

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    add-float/2addr v4, v3

    mul-float v4, v4, v1

    float-to-int v3, v4

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v3

    new-instance v4, Landroid/graphics/Canvas;

    invoke-direct {v4, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v4}, Landroid/graphics/Canvas;->save()I

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    const/4 v6, 0x5

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    int-to-float v7, v6

    mul-float v7, v7, v1

    int-to-float v6, v6

    mul-float v6, v6, v1

    invoke-virtual {v4, v7, v6}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v6, Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v13, 0x3

    const/4 v13, 0x0

    invoke-direct {v6, v13, v13, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v7, Landroid/graphics/Rect;

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    invoke-direct {v7, v13, v13, v8, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v4, v3, v6, v7, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    mul-int v5, v3, v4

    new-array v14, v5, [I

    const/4 v7, 0x1

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x5

    const/4 v10, 0x0

    move-object v5, v2

    move-object v5, v2

    move-object v6, v14

    move-object v6, v14

    move v8, v3

    move v11, v3

    move v12, v4

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeRadius:I

    int-to-float v5, v5

    invoke-static {v1, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float v5, v5, v1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v5}, Ljava/lang/Math;->max(FF)F

    move-result v1

    float-to-int v1, v1

    const/4 v5, 0x0

    const/4 v5, 0x0

    :goto_91
    const/16 v6, 0xff

    if-ge v5, v4, :cond_d3

    const/4 v7, 0x0

    const/4 v7, 0x0

    :goto_97
    if-ge v7, v3, :cond_d0

    mul-int v8, v5, v3

    add-int/2addr v8, v7

    aget v9, v14, v8

    invoke-static {v9}, Landroid/graphics/Color;->alpha(I)I

    move-result v9

    sub-int v10, v5, v1

    invoke-static {v10, v13}, Ljava/lang/Math;->max(II)I

    move-result v10

    add-int v11, v5, v1

    add-int/lit8 v12, v4, -0x1

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    move v12, v9

    move v12, v9

    :goto_b2
    if-gt v10, v11, :cond_c7

    mul-int v15, v10, v3

    add-int/2addr v15, v7

    aget v15, v14, v15

    invoke-static {v15}, Landroid/graphics/Color;->alpha(I)I

    move-result v15

    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v12

    if-ne v12, v6, :cond_c4

    goto :goto_c7

    :cond_c4
    add-int/lit8 v10, v10, 0x1

    goto :goto_b2

    :cond_c7
    :goto_c7
    invoke-static {v9, v12, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v9

    aput v9, v14, v8

    add-int/lit8 v7, v7, 0x1

    goto :goto_97

    :cond_d0
    add-int/lit8 v5, v5, 0x1

    goto :goto_91

    :cond_d3
    const/4 v5, 0x6

    const/4 v5, 0x0

    :goto_d5
    if-ge v5, v4, :cond_11a

    const/4 v7, 0x7

    const/4 v7, 0x0

    :goto_d9
    if-ge v7, v3, :cond_115

    mul-int v8, v5, v3

    add-int v9, v8, v7

    aget v10, v14, v9

    invoke-static {v10}, Landroid/graphics/Color;->red(I)I

    move-result v10

    sub-int v11, v7, v1

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v11

    add-int v12, v7, v1

    add-int/lit8 v15, v3, -0x1

    invoke-static {v12, v15}, Ljava/lang/Math;->min(II)I

    move-result v12

    move v15, v10

    :goto_f4
    if-gt v11, v12, :cond_10a

    add-int v16, v8, v11

    aget v16, v14, v16

    invoke-static/range {v16 .. v16}, Landroid/graphics/Color;->red(I)I

    move-result v13

    invoke-static {v15, v13}, Ljava/lang/Math;->max(II)I

    move-result v15

    if-ne v15, v6, :cond_105

    goto :goto_10a

    :cond_105
    add-int/lit8 v11, v11, 0x1

    const/4 v13, 0x4

    const/4 v13, 0x0

    goto :goto_f4

    :cond_10a
    :goto_10a
    invoke-static {v6, v10, v15, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v8

    aput v8, v14, v9

    add-int/lit8 v7, v7, 0x1

    const/4 v13, 0x2

    const/4 v13, 0x0

    goto :goto_d9

    :cond_115
    add-int/lit8 v5, v5, 0x1

    const/4 v13, 0x5

    const/4 v13, 0x0

    goto :goto_d5

    :cond_11a
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    invoke-static {v1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    invoke-static {v5}, Landroid/graphics/Color;->green(I)I

    move-result v5

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->strokeColor:I

    invoke-static {v6}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    const/4 v7, 0x6

    const/4 v7, 0x0

    :goto_12e
    if-ge v7, v4, :cond_149

    const/4 v8, 0x1

    const/4 v8, 0x0

    :goto_132
    if-ge v8, v3, :cond_146

    mul-int v9, v7, v3

    add-int/2addr v9, v8

    aget v10, v14, v9

    invoke-static {v10}, Landroid/graphics/Color;->green(I)I

    move-result v10

    invoke-static {v10, v1, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v10

    aput v10, v14, v9

    add-int/lit8 v8, v8, 0x1

    goto :goto_132

    :cond_146
    add-int/lit8 v7, v7, 0x1

    goto :goto_12e

    :cond_149
    const/4 v7, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x2

    const/4 v9, 0x0

    const/4 v10, 0x6

    const/4 v10, 0x0

    move-object v5, v2

    move-object v6, v14

    move-object v6, v14

    move v8, v3

    move v11, v3

    move v12, v4

    invoke-virtual/range {v5 .. v12}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    return-object v2
.end method

.method validImage(Landroid/graphics/Bitmap;)Z
    .registers 4

    if-eqz p1, :cond_18

    const/4 v1, 0x3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_18

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_18

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    if-lez p1, :cond_18

    const/4 p1, 0x5

    const/4 p1, 0x1

    goto :goto_1a

    :cond_18
    const/4 v1, 0x3

    const/4 p1, 0x0

    :goto_1a
    return p1
.end method

.method public visibilityCheck()V
    .registers 3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isNotVisible()Z

    move-result v0

    const/4 v1, 0x4

    if-eqz v0, :cond_a

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->makeMeVisible()V

    :cond_a
    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent.ColorTolerance (com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent$ColorTolerance)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ColorTolerance"
.end annotation


# instance fields
.field public c:I

.field public t:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    return-void
.end method


# virtual methods
.method copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;
    .registers 5

    const-string v3, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    const/4 v3, 0x6

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    const/4 v3, 0x4

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;-><init>(II)V

    return-object v0
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent.HandleBall (com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent$HandleBall)
.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "HandleBall"
.end annotation


# instance fields
.field point:Landroid/graphics/PointF;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;I)V
    .registers 3

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method public getX()F
    .registers 3

    const-string v1, "  ~@~@~@~@~@~@~@~@~@~@~   Smob - Mod obfuscation tool v3.5 by Kirlif\'   ~@~@~@~@~@~@~@~@~@~@~  "

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    return v0
.end method

.method public getY()F
    .registers 3

    const/4 v1, 0x2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    const/4 v1, 0x3

    iget v0, v0, Landroid/graphics/PointF;->y:F

    const/4 v1, 0x3

    return v0
.end method

.method public setX(F)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    const/4 v1, 0x1

    iput p1, v0, Landroid/graphics/PointF;->x:F

    const/4 v1, 0x0

    return-void
.end method

.method public setY(F)V
    .registers 4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    iput p1, v0, Landroid/graphics/PointF;->y:F

    const/4 v1, 0x4

    return-void
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent.OnSelectEventListener_shape (com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent$OnSelectEventListener_shape)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnSelectEventListener_shape"
.end annotation


# virtual methods
.method public abstract onEvent_SelectShape(I)V
.end method

.method public abstract onEvent_ShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
.end method

###### Class com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent.OnShapeNotifyLayers (com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent$OnShapeNotifyLayers)
.class public interface abstract Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnShapeNotifyLayers"
.end annotation


# virtual methods
.method public abstract imageChanged(Z)V
.end method

.method public abstract selectionChanged(Z)V
.end method
