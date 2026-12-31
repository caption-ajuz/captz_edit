package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.EmbossMaskFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PaintFlagsDrawFilter;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Build;
import android.os.Bundle;
import android.support.v4.internal.view.SupportMenu;
import android.support.v4.view.ViewCompat;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.AbstractComponent;
import com.imaginstudio.imagetools.pixellab.CustomMotionEvent;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.Image.CropInfo;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ImageEraseView;
import com.imaginstudio.imagetools.pixellab.effects.ColorFilterGenerator;
import com.imaginstudio.imagetools.pixellab.textContainer;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class ShapeComponent extends AbstractComponent {
    private static final int MAX_DISPLAY_CACHE_DIM = 1280;
    private static final int MAX_EFFECT_CACHE_DIM = 512;
    private static final int MAX_SOURCE_DECODE_DIM = 1600;
    private static final int MAX_WORKING_CACHE_DIM = 1024;
    private static final int HIT_ALPHA_THRESHOLD = 24;
    private static final int DRAGGING_HANDLE_HEIGHTOR = 3;
    private static final int DRAGGING_HANDLE_RESIZOR = 0;
    private static final int DRAGGING_HANDLE_ROTATE = 5;
    private static final int DRAGGING_HANDLE_WIDTHOR = 2;
    private static final int DRAGGING_WHOLE = 4;
    public static final int FILL_TYPE_COLOR = 1;
    public static final int FILL_TYPE_GRADIENT = 2;
    public static int SHAPE_TYPE_ARROW = 6;
    public static int SHAPE_TYPE_BEZIER = 4;
    public static int SHAPE_TYPE_DRAWING = 3;
    public static int SHAPE_TYPE_GALLERY = 2;
    public static int SHAPE_TYPE_SHAPE = 5;
    public static int SHAPE_TYPE_STICKER = 1;
    public static final int threeD_TYPE_OBLIQUE = 3;
    public static final int threeD_TYPE_PERSPECTIVE = 1;
    private int EmbossAmbient;
    private int EmbossBevel;
    private boolean EmbossEnabled;
    private int EmbossHardness;
    private int EmbossIntensity;
    private int EmbossLightAngle;
    private int RotationX;
    private int RotationY;
    OnSelectEventListener_shape SelectListener;
    Rect absoluteRegion;
    public int angle;
    public Bundle arrowDataBundle;
    public int assigned_id_shape;
    public Bundle bezierMaskBundle;
    public boolean bezierMaskEnabled;
    public boolean bezierMaskIn;
    private ArrayList<Path> bezierMaskPath;
    private RectF bezierMaskRect;
    public Bundle bezierShapeBundle;
    float bigBallRadius;
    private int bitmapInRotation;
    private RectF bitmapPortion;
    private Bitmap bitmap_3d_cache;
    private Bitmap bitmap_cache;
    private Bitmap bitmap_emboss;
    private Bitmap bitmap_inner_shadow;
    private Bitmap bitmap_shadow;
    private Bitmap bitmap_stroke;
    private Bitmap bitmap_thumbnail;
    private BmpPathMasks bmpMasks;
    RectF bmpRegion;
    RectF boundsToDraw;
    int brightness;
    private boolean circularCrop;
    int colorOverlayColor;
    boolean colorOverlayEnabled;
    int colorOverlayFillType;
    GradientMaker.GradientFill colorOverlayGradient;
    int contrast;
    Bitmap currBitmap;
    private ColorFilter currColorFilter;
    float dX;
    float dY;
    private int dragID;
    private boolean flipHor;
    private boolean flipVer;
    private final float floatPrecision;
    private boolean frozen;
    public float height_f;
    PointF heightor;
    private boolean hidden;
    int hue;
    ImageSource imgSource;
    private boolean isSelected;
    private OnShapeNotifyLayers layersListener;
    private boolean locked;
    private Matrix mMatrix;
    private int min_height;
    private int min_width;
    private boolean need_redraw;
    int oldAngle;
    float oldHeight;
    float oldPosX;
    float oldPosY;
    float oldWidth;
    Paint paint;
    Paint paintHandleRotate;
    Paint paintHandleRotateBorder;
    Paint paintHandles;
    Paint paintHandlesBorder;
    Paint paintHandlesHighlight;
    Paint paintSelected;
    Paint paintSelectedBorder;
    private boolean perspectiveEnabled;
    public PointF perspectivePoint1;
    public PointF perspectivePoint2;
    public PointF perspectivePoint3;
    public PointF perspectivePoint4;
    float previousX;
    float previousY;
    public String reference;
    private int removeColorBlur;
    private ArrayList<ColorTolerance> removeColorColors;
    private boolean removeColorEnabled;
    boolean renderMode;
    float renderScaleF;
    PointF resizor;
    PointF rotator;
    int saturation;
    private int shadow_color;
    private int shadow_dx;
    private int shadow_dy;
    private Boolean shadow_enabled;
    private int shadow_inner_color;
    private int shadow_inner_dx;
    private int shadow_inner_dy;
    private Boolean shadow_inner_enabled;
    private int shadow_inner_radius;
    private int shadow_padding;
    private float shadow_radius;
    public Bundle shapeDataBundle;
    private int shapeOpacity;
    private boolean shapeOpacityShadowInclude;
    int shapeType;
    float smallBallRadius;
    private int strokeColor;
    private boolean strokeEnabled;
    private int strokeRadius;
    private boolean tempDisable3DRots;
    private boolean tempDisablePerspective;
    private boolean tempDisableRot;
    private Bitmap textureBmb;
    boolean textureFlipH;
    boolean textureFlipV;
    int textureInRot;
    private boolean textureMaintainAspect;
    RectF texturePortion;
    private int textureScale;
    private ImageSource textureSrc;
    int threeDDepth;
    boolean threeDDepthColorAutomatic;
    int threeDDepthColorFill;
    int threeDDepthDarken;
    int threeDDepthFillType;
    GradientMaker.GradientFill threeDDepthGradientFill;
    boolean threeDEnabled;
    boolean threeDLightingEnabled;
    int threeDLightingIntensity;
    int threeDLightingShadow;
    int threeDLightingSpecularHardness;
    int threeDObliqueAngle;
    int threeDQuality;
    boolean threeDStokeInclude;
    int threeDViewType;
    Canvas tmpCanvas;
    private boolean tmpHidden;
    float[] tmpPointPost;
    float[] tmpPointPre;
    private final Matrix tmpHitMatrix = new Matrix();
    private final Matrix tmpHitInvMatrix = new Matrix();
    private final float[] tmpHitPoint = new float[2];
    public float width_f;
    PointF widthor;

    public static class ColorTolerance {
        public int c;
        public int t;

        public ColorTolerance(int i, int i2) {
            this.c = i;
            this.t = i2;
        }

        ColorTolerance copy() {
            return new ColorTolerance(this.c, this.t);
        }
    }

    public class HandleBall {
        PointF point = new PointF();

        public HandleBall(int i) {
        }

        public float getX() {
            return this.point.x;
        }

        public float getY() {
            return this.point.y;
        }

        public void setX(float f) {
            this.point.x = f;
        }

        public void setY(float f) {
            this.point.y = f;
        }
    }

    public interface OnSelectEventListener_shape {
        void onEvent_SelectShape(int i);

        void onEvent_ShapeGeometryChanged(Bundle bundle, String str);
    }

    public interface OnShapeNotifyLayers {
        void imageChanged(boolean z);

        void selectionChanged(boolean z);
    }

    public ShapeComponent(Context context, int i, ImageSource imageSource, float f, float f2, String str) {
        super(context);
        this.brightness = 0;
        this.contrast = 0;
        this.saturation = 0;
        this.hue = 0;
        this.flipHor = false;
        this.flipVer = false;
        this.textureBmb = null;
        this.textureSrc = new ImageSource();
        this.texturePortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.textureInRot = 0;
        this.textureFlipH = false;
        this.textureFlipV = false;
        this.textureScale = 10;
        this.textureMaintainAspect = false;
        this.bezierMaskIn = true;
        this.bezierMaskEnabled = false;
        this.bezierMaskPath = null;
        this.bezierMaskRect = new RectF();
        this.bezierMaskBundle = null;
        this.bezierShapeBundle = null;
        this.shapeDataBundle = null;
        this.arrowDataBundle = null;
        this.renderMode = false;
        this.renderScaleF = 1.0f;
        this.min_width = 1;
        this.min_height = 1;
        this.bitmapInRotation = 0;
        this.circularCrop = false;
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.shapeType = SHAPE_TYPE_STICKER;
        this.imgSource = new ImageSource();
        this.shapeOpacity = 100;
        this.shapeOpacityShadowInclude = false;
        this.RotationX = 0;
        this.RotationY = 0;
        this.floatPrecision = 1000.0f;
        this.colorOverlayEnabled = false;
        this.colorOverlayFillType = 1;
        this.colorOverlayGradient = new GradientMaker.GradientFill();
        this.colorOverlayColor = SupportMenu.CATEGORY_MASK;
        this.mMatrix = new Matrix();
        this.tmpCanvas = new Canvas();
        this.width_f = 300.0f;
        this.height_f = 300.0f;
        this.smallBallRadius = commonFuncs.dpToPx(4);
        this.bigBallRadius = commonFuncs.dpToPx(10);
        this.bitmap_cache = null;
        this.bitmap_shadow = null;
        this.bitmap_inner_shadow = null;
        this.bitmap_emboss = null;
        this.bitmap_stroke = null;
        this.bitmap_3d_cache = null;
        this.bitmap_thumbnail = null;
        this.EmbossEnabled = false;
        this.EmbossLightAngle = 90;
        this.EmbossIntensity = 80;
        this.EmbossAmbient = 70;
        this.EmbossHardness = 20;
        this.EmbossBevel = 40;
        this.threeDEnabled = false;
        this.threeDViewType = 1;
        this.threeDDepth = 25;
        this.threeDDepthFillType = 1;
        this.threeDDepthColorFill = -16776961;
        this.threeDDepthGradientFill = new GradientMaker.GradientFill();
        this.threeDDepthColorAutomatic = true;
        this.threeDDepthDarken = 30;
        this.threeDQuality = 1;
        this.threeDStokeInclude = true;
        this.threeDObliqueAngle = 45;
        this.threeDLightingEnabled = true;
        this.threeDLightingIntensity = 80;
        this.threeDLightingSpecularHardness = 80;
        this.threeDLightingShadow = 10;
        this.shadow_enabled = false;
        this.shadow_radius = 10.0f;
        this.shadow_dx = 0;
        this.shadow_dy = 0;
        this.shadow_color = ViewCompat.MEASURED_STATE_MASK;
        this.shadow_padding = 0;
        this.shadow_inner_enabled = false;
        this.shadow_inner_radius = 10;
        this.shadow_inner_dx = 0;
        this.shadow_inner_dy = 0;
        this.shadow_inner_color = ViewCompat.MEASURED_STATE_MASK;
        this.paint = new Paint(1);
        this.paintSelected = new Paint(1);
        this.paintSelectedBorder = new Paint(1);
        this.paintHandles = new Paint(1);
        this.paintHandlesBorder = new Paint(1);
        this.paintHandlesHighlight = new Paint(1);
        this.paintHandleRotate = new Paint(1);
        this.paintHandleRotateBorder = new Paint(1);
        this.resizor = new PointF();
        this.widthor = new PointF();
        this.heightor = new PointF();
        this.rotator = new PointF();
        this.isSelected = true;
        this.dragID = -1;
        this.need_redraw = true;
        this.perspectiveEnabled = false;
        this.perspectivePoint1 = new PointF(0.0f, 0.0f);
        this.perspectivePoint2 = new PointF(1.0f, 0.0f);
        this.perspectivePoint3 = new PointF(1.0f, 1.0f);
        this.perspectivePoint4 = new PointF(0.0f, 1.0f);
        this.removeColorEnabled = false;
        this.removeColorColors = new ArrayList<>();
        this.removeColorBlur = 0;
        this.strokeEnabled = false;
        this.strokeColor = -1;
        this.strokeRadius = 2;
        this.reference = "0";
        this.hidden = false;
        this.locked = false;
        this.tmpHidden = false;
        this.tmpPointPre = new float[2];
        this.tmpPointPost = new float[2];
        init();
        this.reference = str;
        this.shapeType = i;
        this.imgSource = imageSource;
        setWillNotDraw(false);
        setDrawingCacheEnabled(false);
        this.width_f = f;
        this.height_f = f2;
        this.currBitmap = null;
    }

    public ShapeComponent(Context context, Bundle bundle, boolean z, String str) {
        super(context);
        this.brightness = 0;
        this.contrast = 0;
        this.saturation = 0;
        this.hue = 0;
        this.flipHor = false;
        this.flipVer = false;
        this.textureBmb = null;
        this.textureSrc = new ImageSource();
        this.texturePortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.textureInRot = 0;
        this.textureFlipH = false;
        this.textureFlipV = false;
        this.textureScale = 10;
        this.textureMaintainAspect = false;
        this.bezierMaskIn = true;
        this.bezierMaskEnabled = false;
        this.bezierMaskPath = null;
        this.bezierMaskRect = new RectF();
        this.bezierMaskBundle = null;
        this.bezierShapeBundle = null;
        this.shapeDataBundle = null;
        this.arrowDataBundle = null;
        this.renderMode = false;
        this.renderScaleF = 1.0f;
        this.min_width = 1;
        this.min_height = 1;
        this.bitmapInRotation = 0;
        this.circularCrop = false;
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.shapeType = SHAPE_TYPE_STICKER;
        this.imgSource = new ImageSource();
        this.shapeOpacity = 100;
        this.shapeOpacityShadowInclude = false;
        this.RotationX = 0;
        this.RotationY = 0;
        this.floatPrecision = 1000.0f;
        this.colorOverlayEnabled = false;
        this.colorOverlayFillType = 1;
        this.colorOverlayGradient = new GradientMaker.GradientFill();
        this.colorOverlayColor = SupportMenu.CATEGORY_MASK;
        this.mMatrix = new Matrix();
        this.tmpCanvas = new Canvas();
        this.width_f = 300.0f;
        this.height_f = 300.0f;
        this.smallBallRadius = commonFuncs.dpToPx(4);
        this.bigBallRadius = commonFuncs.dpToPx(10);
        this.bitmap_cache = null;
        this.bitmap_shadow = null;
        this.bitmap_inner_shadow = null;
        this.bitmap_emboss = null;
        this.bitmap_stroke = null;
        this.bitmap_3d_cache = null;
        this.bitmap_thumbnail = null;
        this.EmbossEnabled = false;
        this.EmbossLightAngle = 90;
        this.EmbossIntensity = 80;
        this.EmbossAmbient = 70;
        this.EmbossHardness = 20;
        this.EmbossBevel = 40;
        this.threeDEnabled = false;
        this.threeDViewType = 1;
        this.threeDDepth = 25;
        this.threeDDepthFillType = 1;
        this.threeDDepthColorFill = -16776961;
        this.threeDDepthGradientFill = new GradientMaker.GradientFill();
        this.threeDDepthColorAutomatic = true;
        this.threeDDepthDarken = 30;
        this.threeDQuality = 1;
        this.threeDStokeInclude = true;
        this.threeDObliqueAngle = 45;
        this.threeDLightingEnabled = true;
        this.threeDLightingIntensity = 80;
        this.threeDLightingSpecularHardness = 80;
        this.threeDLightingShadow = 10;
        this.shadow_enabled = false;
        this.shadow_radius = 10.0f;
        this.shadow_dx = 0;
        this.shadow_dy = 0;
        this.shadow_color = ViewCompat.MEASURED_STATE_MASK;
        this.shadow_padding = 0;
        this.shadow_inner_enabled = false;
        this.shadow_inner_radius = 10;
        this.shadow_inner_dx = 0;
        this.shadow_inner_dy = 0;
        this.shadow_inner_color = ViewCompat.MEASURED_STATE_MASK;
        this.paint = new Paint(1);
        this.paintSelected = new Paint(1);
        this.paintSelectedBorder = new Paint(1);
        this.paintHandles = new Paint(1);
        this.paintHandlesBorder = new Paint(1);
        this.paintHandlesHighlight = new Paint(1);
        this.paintHandleRotate = new Paint(1);
        this.paintHandleRotateBorder = new Paint(1);
        this.resizor = new PointF();
        this.widthor = new PointF();
        this.heightor = new PointF();
        this.rotator = new PointF();
        this.isSelected = true;
        this.dragID = -1;
        this.need_redraw = true;
        this.perspectiveEnabled = false;
        this.perspectivePoint1 = new PointF(0.0f, 0.0f);
        this.perspectivePoint2 = new PointF(1.0f, 0.0f);
        this.perspectivePoint3 = new PointF(1.0f, 1.0f);
        this.perspectivePoint4 = new PointF(0.0f, 1.0f);
        this.removeColorEnabled = false;
        this.removeColorColors = new ArrayList<>();
        this.removeColorBlur = 0;
        this.strokeEnabled = false;
        this.strokeColor = -1;
        this.strokeRadius = 2;
        this.reference = "0";
        this.hidden = false;
        this.locked = false;
        this.tmpHidden = false;
        this.tmpPointPre = new float[2];
        this.tmpPointPost = new float[2];
        init();
        if (z || bundle.getString(appStateConstants.SHAPE_REFERENCE) == null) {
            this.reference = str;
        } else {
            this.reference = bundle.getString(appStateConstants.SHAPE_REFERENCE);
        }
        setWillNotDraw(false);
        setDrawingCacheEnabled(false);
        this.mMatrix = new Matrix();
        applyBundle(bundle, z);
    }

    private void MakeTransparent(Bitmap bitmap) {
        if (this.removeColorColors == null || this.removeColorColors.isEmpty()) {
            return;
        }
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        if (width <= 0 || height <= 0) {
            return;
        }
        int totalPixels = width * height;
        int[] iArr = new int[totalPixels];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);

        int count = this.removeColorColors.size();
        float[] targetR = new float[count];
        float[] targetG = new float[count];
        float[] targetB = new float[count];
        float[] targetY = new float[count];
        float[] targetCb = new float[count];
        float[] targetCr = new float[count];
        float[] thresholds = new float[count];
        float[] chromaWeights = new float[count];
        float[] lowSatWeights = new float[count];
        boolean hasLowSatTarget = false;
        for (int k = 0; k < count; k++) {
            ColorTolerance ct = this.removeColorColors.get(k);
            float tr = Color.red(ct.c);
            float tg = Color.green(ct.c);
            float tb = Color.blue(ct.c);
            targetR[k] = tr;
            targetG[k] = tg;
            targetB[k] = tb;
            targetY[k] = (0.299f * tr) + (0.587f * tg) + (0.114f * tb);
            targetCb[k] = 128.0f - (0.168736f * tr) - (0.331264f * tg) + (0.5f * tb);
            targetCr[k] = 128.0f + (0.5f * tr) - (0.418688f * tg) - (0.081312f * tb);
            thresholds[k] = Math.max(0.0f, ct.t) * 0.25f;
            float maxC = Math.max(tr, Math.max(tg, tb));
            float minC = Math.min(tr, Math.min(tg, tb));
            float chromaNorm = (maxC - minC) / 255.0f;
            // Low-saturation targets (white, black, neutral grey) soften chroma weight from 4.0 -> 1.5
            // so AA grey/tinted fringes erase cleanly; chromatic targets retain skin-safe 4.0 weight.
            float lowSatWeight;
            if (chromaNorm <= 0.12f) {
                lowSatWeight = 1.0f;
            } else if (chromaNorm >= 0.22f) {
                lowSatWeight = 0.0f;
            } else {
                float u = (chromaNorm - 0.12f) / 0.10f;
                lowSatWeight = 1.0f - (u * u * (3.0f - (2.0f * u)));
            }
            lowSatWeights[k] = lowSatWeight;
            chromaWeights[k] = 4.0f - (2.5f * lowSatWeight);
            if (lowSatWeight > 0.25f) {
                hasLowSatTarget = true;
            }
        }

        int smoothLevel = Math.max(0, this.removeColorBlur);
        float featherBand = smoothLevel > 0 ? smoothLevel * 3.0f : 0.0f;
        boolean needSpatialFeather = smoothLevel > 0 && width > 1 && height > 1;
        boolean needKeyMap = needSpatialFeather || (hasLowSatTarget && width > 1 && height > 1);
        byte[] keyedFlags = needKeyMap ? new byte[totalPixels] : null;
        int[] postAlpha = needSpatialFeather ? new int[totalPixels] : null;
        int[] dominantLowSat = (hasLowSatTarget && width > 1 && height > 1) ? new int[totalPixels] : null;

        for (int i3 = 0; i3 < totalPixels; i3++) {
            int pixel = iArr[i3];
            int iAlpha = Color.alpha(pixel);
            if (iAlpha == 0) {
                if (needSpatialFeather) {
                    postAlpha[i3] = 0;
                }
                continue;
            }
            int iRed = Color.red(pixel);
            int iGreen = Color.green(pixel);
            int iBlue = Color.blue(pixel);
            float pY = (0.299f * iRed) + (0.587f * iGreen) + (0.114f * iBlue);
            float pCb = 128.0f - (0.168736f * iRed) - (0.331264f * iGreen) + (0.5f * iBlue);
            float pCr = 128.0f + (0.5f * iRed) - (0.418688f * iGreen) - (0.081312f * iBlue);

            int minAlpha = iAlpha;
            boolean isKeyed = false;
            int keyedLowSatIdx = -1;
            int featherLowSatIdx = -1;
            for (int k = 0; k < count; k++) {
                float dY = pY - targetY[k];
                float dCb = pCb - targetCb[k];
                float dCr = pCr - targetCr[k];
                float cw = chromaWeights[k];
                float dist = (float) Math.sqrt((dY * dY) + (cw * dCb * dCb) + (cw * dCr * dCr));
                float threshold = thresholds[k];
                float effectiveFeather = featherBand;
                if (lowSatWeights[k] > 0.25f) {
                    effectiveFeather = Math.max(effectiveFeather, lowSatWeights[k] * Math.max(8.0f, threshold * 0.30f));
                }
                if (dist <= threshold) {
                    minAlpha = 0;
                    isKeyed = true;
                    if (lowSatWeights[k] > 0.25f) {
                        keyedLowSatIdx = k;
                    }
                    break;
                } else if (effectiveFeather > 0.0f && dist < threshold + effectiveFeather) {
                    float t = (dist - threshold) / effectiveFeather;
                    float smooth = t * t * (3.0f - (2.0f * t));
                    int candidateAlpha = (int) (iAlpha * smooth);
                    if (candidateAlpha < minAlpha) {
                        minAlpha = candidateAlpha;
                        if (lowSatWeights[k] > 0.25f) {
                            featherLowSatIdx = k;
                        }
                    }
                }
            }
            if (minAlpha != iAlpha) {
                if (minAlpha <= 0) {
                    iArr[i3] = 0;
                } else {
                    int outR = iRed;
                    int outG = iGreen;
                    int outB = iBlue;
                    if (featherLowSatIdx >= 0 && iAlpha > 0) {
                        float a = Math.max(0.08f, minAlpha / (float) iAlpha);
                        float invA = 1.0f / a;
                        float oneMinusA = 1.0f - a;
                        outR = Math.max(0, Math.min(255, Math.round((iRed - (oneMinusA * targetR[featherLowSatIdx])) * invA)));
                        outG = Math.max(0, Math.min(255, Math.round((iGreen - (oneMinusA * targetG[featherLowSatIdx])) * invA)));
                        outB = Math.max(0, Math.min(255, Math.round((iBlue - (oneMinusA * targetB[featherLowSatIdx])) * invA)));
                    }
                    iArr[i3] = Color.argb(minAlpha, outR, outG, outB);
                }
            }
            if (needKeyMap) {
                if (isKeyed) {
                    keyedFlags[i3] = (byte) (keyedLowSatIdx >= 0 ? 2 : 1);
                    if (dominantLowSat != null) {
                        dominantLowSat[i3] = keyedLowSatIdx;
                    }
                } else if (dominantLowSat != null) {
                    dominantLowSat[i3] = featherLowSatIdx;
                }
            }
            if (needSpatialFeather) {
                postAlpha[i3] = minAlpha;
            }
        }

        // Anti-aliased edge defringe & color decontamination for low-saturation targets (white/black/grey)
        if (hasLowSatTarget && keyedFlags != null && dominantLowSat != null) {
            int cap = 4096;
            int updateCount = 0;
            int[] updateIdx = new int[cap];
            int[] updateColor = new int[cap];

            for (int y = 0; y < height; y++) {
                int rowOffset = y * width;
                for (int x = 0; x < width; x++) {
                    int idx = rowOffset + x;
                    if (keyedFlags[idx] != 0) {
                        continue;
                    }
                    int pixel = iArr[idx];
                    int curAlpha = Color.alpha(pixel);
                    if (curAlpha == 0) {
                        continue;
                    }

                    // Check if within 2px of a pixel keyed by a low-saturation target
                    int targetIdx = -1;
                    int minKeyDistSq = 99;
                    int y0 = Math.max(0, y - 2);
                    int y1 = Math.min(height - 1, y + 2);
                    int x0 = Math.max(0, x - 2);
                    int x1 = Math.min(width - 1, x + 2);
                    for (int ny = y0; ny <= y1; ny++) {
                        int nRow = ny * width;
                        int dy = ny - y;
                        for (int nx = x0; nx <= x1; nx++) {
                            int nIdx = nRow + nx;
                            if (keyedFlags[nIdx] == 2) {
                                int dx = nx - x;
                                int dSq = (dx * dx) + (dy * dy);
                                if (dSq < minKeyDistSq) {
                                    minKeyDistSq = dSq;
                                    targetIdx = dominantLowSat[nIdx];
                                    if (dSq == 1) {
                                        break;
                                    }
                                }
                            }
                        }
                        if (minKeyDistSq == 1) {
                            break;
                        }
                    }
                    if (targetIdx < 0) {
                        continue;
                    }

                    float bR = targetR[targetIdx];
                    float bG = targetG[targetIdx];
                    float bB = targetB[targetIdx];
                    float pR = Color.red(pixel);
                    float pG = Color.green(pixel);
                    float pB = Color.blue(pixel);
                    float pbR = pR - bR;
                    float pbG = pG - bG;
                    float pbB = pB - bB;
                    float distPBSq = (pbR * pbR) + (pbG * pbG) + (pbB * pbB);
                    float distPB = (float) Math.sqrt(distPBSq);

                    // Pick the strongest opaque interior foreground neighbor furthest from background B
                    int bestNeighbor = 0;
                    float bestDistNBSq = 0.0f;
                    float bestNBR = 0.0f;
                    float bestNBG = 0.0f;
                    float bestNBB = 0.0f;
                    for (int ny = y0; ny <= y1; ny++) {
                        int nRow = ny * width;
                        for (int nx = x0; nx <= x1; nx++) {
                            if (nx == x && ny == y) {
                                continue;
                            }
                            int nIdx = nRow + nx;
                            if (keyedFlags[nIdx] != 0) {
                                continue;
                            }
                            int np = iArr[nIdx];
                            if (Color.alpha(np) < 220) {
                                continue;
                            }
                            float nbR = Color.red(np) - bR;
                            float nbG = Color.green(np) - bG;
                            float nbB = Color.blue(np) - bB;
                            float dNBSq = (nbR * nbR) + (nbG * nbG) + (nbB * nbB);
                            if (dNBSq > bestDistNBSq) {
                                bestDistNBSq = dNBSq;
                                bestNBR = nbR;
                                bestNBG = nbG;
                                bestNBB = nbB;
                                bestNeighbor = np;
                            }
                        }
                    }

                    if (bestNeighbor == 0 || bestDistNBSq < 784.0f) {
                        continue;
                    }
                    float distNB = (float) Math.sqrt(bestDistNBSq);
                    if (distNB <= distPB * 1.12f) {
                        continue;
                    }

                    float dot = (pbR * bestNBR) + (pbG * bestNBG) + (pbB * bestNBB);
                    if (dot <= 0.0f) {
                        continue;
                    }
                    float alphaEst = dot / bestDistNBSq;
                    if (alphaEst >= 0.92f) {
                        continue;
                    }
                    // For 2px-away pixels, only defringe clear pale halo fringes
                    if (minKeyDistSq > 2 && alphaEst > 0.65f) {
                        continue;
                    }
                    if (alphaEst < 0.0f) {
                        alphaEst = 0.0f;
                    }
                    float projR = alphaEst * bestNBR;
                    float projG = alphaEst * bestNBG;
                    float projB = alphaEst * bestNBB;
                    float errR = pbR - projR;
                    float errG = pbG - projG;
                    float errB = pbB - projB;
                    float perpDist = (float) Math.sqrt((errR * errR) + (errG * errG) + (errB * errB));
                    float maxPerp = Math.max(18.0f, 0.25f * distNB);
                    if (perpDist > maxPerp) {
                        continue;
                    }

                    int outAlpha = Math.round(curAlpha * alphaEst);
                    if (outAlpha <= 4) {
                        if (updateCount == updateIdx.length) {
                            int newCap = updateIdx.length * 2;
                            int[] nIdxArr = new int[newCap];
                            int[] nColArr = new int[newCap];
                            System.arraycopy(updateIdx, 0, nIdxArr, 0, updateCount);
                            System.arraycopy(updateColor, 0, nColArr, 0, updateCount);
                            updateIdx = nIdxArr;
                            updateColor = nColArr;
                        }
                        updateIdx[updateCount] = idx;
                        updateColor[updateCount] = 0;
                        updateCount++;
                    } else {
                        float aClamped = Math.max(0.08f, alphaEst);
                        float invA = 1.0f / aClamped;
                        float oneMinusA = 1.0f - aClamped;
                        int unR = Math.max(0, Math.min(255, Math.round((pR - (oneMinusA * bR)) * invA)));
                        int unG = Math.max(0, Math.min(255, Math.round((pG - (oneMinusA * bG)) * invA)));
                        int unB = Math.max(0, Math.min(255, Math.round((pB - (oneMinusA * bB)) * invA)));
                        // Gently pull very noisy low-alpha pixels toward the clean neighbor color
                        float neighborBlend = alphaEst < 0.35f ? (0.35f - alphaEst) / 0.35f * 0.65f : 0.0f;
                        int outR = Math.round((unR * (1.0f - neighborBlend)) + (Color.red(bestNeighbor) * neighborBlend));
                        int outG = Math.round((unG * (1.0f - neighborBlend)) + (Color.green(bestNeighbor) * neighborBlend));
                        int outB = Math.round((unB * (1.0f - neighborBlend)) + (Color.blue(bestNeighbor) * neighborBlend));
                        if (updateCount == updateIdx.length) {
                            int newCap = updateIdx.length * 2;
                            int[] nIdxArr = new int[newCap];
                            int[] nColArr = new int[newCap];
                            System.arraycopy(updateIdx, 0, nIdxArr, 0, updateCount);
                            System.arraycopy(updateColor, 0, nColArr, 0, updateCount);
                            updateIdx = nIdxArr;
                            updateColor = nColArr;
                        }
                        updateIdx[updateCount] = idx;
                        updateColor[updateCount] = Color.argb(outAlpha, outR, outG, outB);
                        updateCount++;
                    }
                }
            }

            for (int u = 0; u < updateCount; u++) {
                int idx = updateIdx[u];
                int col = updateColor[u];
                iArr[idx] = col;
                if (needSpatialFeather) {
                    postAlpha[idx] = Color.alpha(col);
                }
            }
        }

        if (needSpatialFeather) {
            int radius = Math.max(1, Math.min(8, Math.round(smoothLevel * 0.5f)));
            radius = Math.min(radius, Math.max(1, Math.min(width, height) / 8));
            int winSize = (radius * 2) + 1;
            int[] horizAlpha = new int[totalPixels];
            int[] horizKeyed = new int[totalPixels];

            for (int y = 0; y < height; y++) {
                int rowOffset = y * width;
                int sumA = 0;
                int sumK = 0;
                for (int dx = -radius; dx <= radius; dx++) {
                    int sx = dx < 0 ? 0 : (dx >= width ? width - 1 : dx);
                    sumA += postAlpha[rowOffset + sx];
                    if (keyedFlags[rowOffset + sx] != 0) {
                        sumK++;
                    }
                }
                for (int x = 0; x < width; x++) {
                    horizAlpha[rowOffset + x] = (sumA + (winSize / 2)) / winSize;
                    horizKeyed[rowOffset + x] = sumK;
                    int outX = x - radius;
                    int inX = x + radius + 1;
                    int outIdx = rowOffset + (outX < 0 ? 0 : outX);
                    int inIdx = rowOffset + (inX >= width ? width - 1 : inX);
                    sumA += postAlpha[inIdx] - postAlpha[outIdx];
                    if (keyedFlags[inIdx] != 0) {
                        sumK++;
                    }
                    if (keyedFlags[outIdx] != 0) {
                        sumK--;
                    }
                }
            }

            for (int x = 0; x < width; x++) {
                int sumA = 0;
                int sumK = 0;
                for (int dy = -radius; dy <= radius; dy++) {
                    int sy = dy < 0 ? 0 : (dy >= height ? height - 1 : dy);
                    int idx = (sy * width) + x;
                    sumA += horizAlpha[idx];
                    sumK += horizKeyed[idx];
                }
                for (int y = 0; y < height; y++) {
                    int idx = (y * width) + x;
                    if (sumK > 0 && keyedFlags[idx] == 0) {
                        int curAlpha = postAlpha[idx];
                        if (curAlpha > 0) {
                            int blurred = (sumA + (winSize / 2)) / winSize;
                            if (blurred < curAlpha) {
                                int p = iArr[idx];
                                iArr[idx] = Color.argb(blurred, Color.red(p), Color.green(p), Color.blue(p));
                            }
                        }
                    }
                    int outY = y - radius;
                    int inY = y + radius + 1;
                    int outIdx = ((outY < 0 ? 0 : outY) * width) + x;
                    int inIdx = ((inY >= height ? height - 1 : inY) * width) + x;
                    sumA += horizAlpha[inIdx] - horizAlpha[outIdx];
                    sumK += horizKeyed[inIdx] - horizKeyed[outIdx];
                }
            }
        }

        bitmap.setPixels(iArr, 0, width, 0, 0, width, height);
    }

    private void applyAlphaToPaint(Paint paint) {
        int i = this.shapeOpacity;
        if (i != 100) {
            paint.setAlpha((int) ((i / 100.0f) * 255.0f));
        }
    }

    private int clipAngle(int i, boolean z) {
        if ((z && this.tempDisable3DRots) || (!z && this.tempDisableRot)) {
            return 0;
        }
        if (!this.threeDEnabled) {
            return i;
        }
        int i2 = this.threeDViewType;
        if (i2 == 3) {
            return 0;
        }
        if (i2 != 1) {
            return i;
        }
        if (i > 80) {
            return 80;
        }
        if (i < -80) {
            return -80;
        }
        return i;
    }

    private int colorDist(int i, int i2, int i3, int i4, int i5, int i6) {
        double d = i;
        Double.isNaN(d);
        double d2 = i2;
        Double.isNaN(d2);
        double d3 = i3;
        Double.isNaN(d3);
        int i7 = (int) ((d * 0.299d) + (d2 * 0.587d) + (d3 * 0.114d));
        Double.isNaN(d);
        Double.isNaN(d2);
        Double.isNaN(d3);
        int i8 = (int) (((128.0d - (d * 0.169d)) - (d2 * 0.331d)) + (d3 * 0.5d));
        Double.isNaN(d);
        Double.isNaN(d2);
        Double.isNaN(d3);
        int i9 = (int) ((((d * 0.5d) + 128.0d) - (d2 * 0.419d)) - (d3 * 0.081d));
        double d4 = i4;
        Double.isNaN(d4);
        double d5 = i5;
        Double.isNaN(d5);
        double d6 = i6;
        Double.isNaN(d6);
        Double.isNaN(d4);
        Double.isNaN(d5);
        Double.isNaN(d6);
        Double.isNaN(d4);
        Double.isNaN(d5);
        Double.isNaN(d6);
        float f = i7 - ((int) (((0.299d * d4) + (0.587d * d5)) + (0.114d * d6)));
        float f2 = 1.4f * f * f;
        float f3 = i8 - ((int) (((128.0d - (0.169d * d4)) - (0.331d * d5)) + (d6 * 0.5d)));
        double d7 = f2 + (0.8f * f3 * f3);
        double d8 = i9 - ((int) ((((d4 * 0.5d) + 128.0d) - (d5 * 0.419d)) - (d6 * 0.081d)));
        Double.isNaN(d8);
        Double.isNaN(d8);
        Double.isNaN(d7);
        return (int) (d7 + (0.8d * d8 * d8));
    }

    private int colorDist2(int i, int i2, int i3, int i4, int i5, int i6) {
        float f = (i + i4) / 2.0f;
        int i7 = i - i4;
        int i8 = i2 - i5;
        float f2 = (((f / 256.0f) + 2.0f) * i7 * i7) + (i8 * i8 * 4);
        float f3 = i3 - i6;
        return (int) (f2 + ((((255.0f - f) / 256.0f) + 2.0f) * f3 * f3));
    }

    private Bundle geometryToBundle(float f, float f2, float f3, float f4, int i) {
        Bundle bundle = new Bundle();
        bundle.putBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY, true);
        bundle.putString(appStateConstants.SHAPE_REFERENCE, this.reference);
        bundle.putString(appStateConstants.SHAPE_ROTATION, String.valueOf(i));
        bundle.putInt("shapeX", (int) f);
        bundle.putInt("shapeY", (int) f2);
        bundle.putString(appStateConstants.SHAPE_WIDTH, String.valueOf(f3));
        bundle.putString(appStateConstants.SHAPE_HEIGHT, String.valueOf(f4));
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        return bundle;
    }

    private int getBitmapBottomPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width];
        int i = height - 1;
        while (true) {
            if (i < 0) {
                return 0;
            }
            bitmap.getPixels(iArr, 0, width, 0, i, width, 1);
            for (int i2 : iArr) {
                if (Color.alpha(i2) != 0) {
                    return height - (i + 1);
                }
            }
            i--;
        }
    }

    private static Bitmap getBitmapFromAsset(Context context, String str) {
        try {
            InputStream inputStreamOpen = context.getAssets().open(str);
            new BitmapFactory.Options();
            Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen);
            inputStreamOpen.close();
            return bitmapDecodeStream;
        } catch (IOException unused) {
            return null;
        }
    }

    private int getBitmapTopPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width];
        for (int i = 0; i < height; i++) {
            bitmap.getPixels(iArr, 0, width, 0, i, width, 1);
            for (int i2 : iArr) {
                if (Color.alpha(i2) != 0) {
                    return i;
                }
            }
        }
        return 0;
    }

    private EmbossMaskFilter getCurr3DEmbossEffect() {
        double radians = Math.toRadians(this.EmbossLightAngle);
        if (this.threeDLightingEnabled) {
            return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * (-1.0d)), (float) Math.sin(radians), this.threeDLightingIntensity / 100.0f}, (100 - this.threeDLightingShadow) / 100.0f, (this.threeDLightingSpecularHardness * 6.0f) / 100.0f, 10.0f);
        }
        return null;
    }

    private EmbossMaskFilter getCurrEmbossEffect(float f) {
        double radians = Math.toRadians(this.EmbossLightAngle);
        if (this.EmbossEnabled) {
            return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * (-1.0d)), (float) Math.sin(radians), this.EmbossIntensity / 100.0f}, this.EmbossAmbient / 100.0f, (this.EmbossHardness * 6.0f) / 100.0f, Math.min(100.0f, ((this.EmbossBevel * f) * 25.0f) / 100.0f));
        }
        return null;
    }

    private void init() {
        this.removeColorColors.add(new ColorTolerance(-1, 100));
        this.paintSelected.setColor(-1);
        this.paintSelected.setStyle(Paint.Style.STROKE);
        this.paintSelected.setStrokeWidth(commonFuncs.dpToPx(1));
        this.paintSelectedBorder.setColor(Color.argb(70, 0, 0, 0));
        this.paintSelectedBorder.setStyle(Paint.Style.STROKE);
        this.paintSelectedBorder.setStrokeWidth(commonFuncs.dpToPx(2));
        this.paintHandles.setColor(-1);
        this.paintHandlesBorder.setColor(Color.argb(60, 0, 0, 0));
        this.paintHandlesBorder.setStyle(Paint.Style.FILL_AND_STROKE);
        this.paintHandlesBorder.setStrokeWidth(commonFuncs.dpToPx(1));
        this.paintHandlesHighlight.setColor(Color.parseColor("#4db8f3"));
        this.paintHandleRotate.setColor(this.paintHandles.getColor());
        this.paintHandleRotate.setStyle(Paint.Style.STROKE);
        this.paintHandleRotate.setStrokeWidth(commonFuncs.dpToPx(3));
        this.paintHandleRotate.setStrokeJoin(Paint.Join.ROUND);
        this.paintHandleRotate.setStrokeCap(Paint.Cap.ROUND);
        this.paintHandleRotateBorder.set(this.paintHandleRotate);
        this.paintHandleRotateBorder.setStrokeWidth(commonFuncs.dpToPx(4));
        this.paintHandleRotateBorder.setColor(this.paintHandlesBorder.getColor());
    }

    private void invalidateParent() {
        if (getParent() != null && (Build.VERSION.SDK_INT < 19 || this.isClipped || parentHasClipping())) {
            ((View) getParent()).invalidate();
        }
    }

    private boolean parentHasClipping() {
        if (!(getParent() instanceof textContainer)) {
            return false;
        }
        return textContainer.ClippingRelationshipEngine.hasAnyClipping((textContainer) getParent());
    }

    private float computeWorkingCacheScale() {
        if (this.renderMode) {
            return Math.max(0.1f, this.renderScaleF);
        }
        float maxDisplay = Math.max(1.0f, Math.max(this.width_f, this.height_f));
        float desiredMax = maxDisplay;
        if (validImage(this.currBitmap)) {
            float srcRegionW = Math.max(1.0f, this.currBitmap.getWidth() * (this.bitmapPortion.width() / 100.0f));
            float srcRegionH = Math.max(1.0f, this.currBitmap.getHeight() * (this.bitmapPortion.height() / 100.0f));
            float maxSrc = Math.max(srcRegionW, srcRegionH);
            desiredMax = Math.max(maxDisplay, maxSrc);
        }
        if (maxDisplay > MAX_WORKING_CACHE_DIM) {
            desiredMax = Math.min(maxDisplay, MAX_DISPLAY_CACHE_DIM);
        } else {
            desiredMax = Math.min(desiredMax, MAX_WORKING_CACHE_DIM);
        }
        return Math.max(0.1f, desiredMax / maxDisplay);
    }

    private int computeSafeInSampleSize(int srcW, int srcH, int targetW, int targetH) {
        int sample = Math.max(1, commonFuncs.getInSampleSize(srcW, srcH, Math.max(1, targetW), Math.max(1, targetH)));
        if (!this.renderMode) {
            while (Math.max(srcW, srcH) / sample > MAX_SOURCE_DECODE_DIM && sample < 32) {
                sample *= 2;
            }
        }
        return sample;
    }

    private void recycleQuietly(Bitmap bitmap) {
        if (bitmap != null && !bitmap.isRecycled()) {
            bitmap.recycle();
        }
    }

    private void loadTexture() {
        if (this.textureSrc.getSourceType() == ImageSource.SourceType.local_file) {
            try {
                int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(this.textureSrc.getPath());
                int rawW = Math.max(1, dimensionsFromPath[0]);
                int rawH = Math.max(1, dimensionsFromPath[1]);
                float effW = rawW * (this.renderMode ? this.texturePortion.width() / 100.0f : 1.0f);
                float effH = rawH * (this.renderMode ? this.texturePortion.height() / 100.0f : 1.0f);
                int targetW;
                int targetH;
                if (this.renderMode) {
                    targetW = Math.max(1, (int) (this.width_f * getRenderScaleF()));
                    targetH = Math.max(1, (int) (this.height_f * getRenderScaleF()));
                } else {
                    float scale = computeWorkingCacheScale();
                    targetW = Math.max(1, Math.min(MAX_WORKING_CACHE_DIM, (int) Math.max(this.width_f * scale, Math.min(effW, MAX_WORKING_CACHE_DIM))));
                    targetH = Math.max(1, Math.min(MAX_WORKING_CACHE_DIM, (int) Math.max(this.height_f * scale, Math.min(effH, MAX_WORKING_CACHE_DIM))));
                }
                int inSample = computeSafeInSampleSize((int) effW, (int) effH, targetW, targetH);
                this.textureBmb = commonFuncs.cropRotBitmap(commonFuncs.getBitmapFromPath(this.textureSrc.getPath(), inSample), this.texturePortion, this.textureInRot, this.textureFlipH, this.textureFlipV);
            } catch (Exception unused) {
                this.textureBmb = null;
            }
        }
    }

    private void makeMeVisible() {
        setX(0.0f);
        setY(0.0f);
    }

    private void recreateBezierMaskPath() {
        Bundle bundle = this.bezierMaskBundle;
        if (bundle == null || bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT) == null) {
            return;
        }
        this.bezierMaskPath = new ArrayList<>();
        for (String str : this.bezierMaskBundle.keySet()) {
            ArrayList<String> stringArrayList = this.bezierMaskBundle.getStringArrayList(str);
            if (appStateConstants.BEZIER_CURVE_RECT.equals(str)) {
                this.bezierMaskRect = commonFuncs.arrToRectF(stringArrayList);
            } else {
                this.bezierMaskPath.add(customBezier.getPathFromStringArrayList(stringArrayList));
            }
        }
    }

    private void rotateShape(float f, boolean z) {
        this.angle = commonFuncs.normalizeAngle(f);
        this.angle = z ? snapAngle(this.angle) : this.angle;
        int i = this.angle;
        this.angle = this.tempDisableRot ? 0 : i;
        setRotation(this.angle);
        this.angle = i;
        if (!z || this.rotationListener == null) {
            return;
        }
        this.rotationListener.rotated(this.angle);
    }

    private void updateHandlePos() {
        PointF pointF = this.resizor;
        pointF.x = this.width_f;
        pointF.y = this.height_f;
        this.rotator.x = 0.0f - (getBigRadius() * 0.3f);
        this.rotator.y = this.height_f + (getBigRadius() * 0.3f);
        PointF pointF2 = this.widthor;
        float f = this.width_f;
        pointF2.x = f;
        float f2 = this.height_f;
        pointF2.y = f2 / 2.0f;
        PointF pointF3 = this.heightor;
        pointF3.x = f / 2.0f;
        pointF3.y = f2;
    }

    public Bitmap EmbossImage(Bitmap bitmap, float f, boolean z) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Bitmap bitmapExtractAlpha = bitmap.extractAlpha(new Paint(1), null);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint();
        paint.setMaskFilter(z ? getCurr3DEmbossEffect() : getCurrEmbossEffect(f));
        paint.setDither(true);
        paint.setAntiAlias(true);
        paint.setFilterBitmap(true);
        if (!z || this.threeDDepthColorAutomatic) {
            paint.setShader(new BitmapShader(bitmap, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT));
        } else {
            int i = this.threeDDepthFillType;
            if (i == 1) {
                paint.setColor(this.threeDDepthColorFill);
            } else if (i == 2) {
                paint.setShader(this.threeDDepthGradientFill.getShader(new Rect(0, getBitmapTopPadding(bitmap), bitmap.getWidth(), bitmap.getHeight() - getBitmapBottomPadding(bitmap))));
            }
        }
        if (Build.VERSION.SDK_INT >= 26 && z && !this.threeDDepthColorAutomatic && this.threeDDepthFillType == 2) {
            paint.setMaskFilter(null);
        }
        canvas.drawBitmap(bitmapExtractAlpha, 0.0f, 0.0f, paint);
        return bitmapCreateBitmap;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x0193  */
    /* JADX WARN: Code duplicated, block: B:54:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:56:0x01c6  */
    /* JADX WARN: Code duplicated, block: B:59:0x01d2  */
    /* JADX WARN: Code duplicated, block: B:61:0x01d6  */
    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean OnCustomTouchEvent(CustomMotionEvent customMotionEvent) {
        OnSelectEventListener_shape onSelectEventListener_shape;
        if (!this.locked && (!isHidden() || this.isSelected)) {
            float rawX = customMotionEvent.getRawX();
            float rawY = customMotionEvent.getRawY();
            float relX = customMotionEvent.getRelX();
            float relY = customMotionEvent.getRelY();
            int actionMasked = customMotionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.dX = 0.0f;
                this.dY = 0.0f;
                this.previousX = rawX;
                this.previousY = rawY;
                float bigRadius = getBigRadius();
                this.oldPosX = getX();
                this.oldPosY = getY();
                float f = this.width_f;
                this.oldWidth = f;
                float f2 = this.height_f;
                this.oldHeight = f2;
                this.oldAngle = this.angle;
                boolean z = relX <= f && relY <= f2 && relY >= 0.0f && relX >= 0.0f;
                if (!this.isSelected && !z) {
                    return false;
                }
                this.dragID = -1;
                if (this.isSelected) {
                    updateHandlePos();
                    float fDist = dist(relX, relY, this.resizor);
                    float fDist2 = dist(relX, relY, this.widthor);
                    float fDist3 = dist(relX, relY, this.heightor);
                    if (fDist <= bigRadius) {
                        this.dragID = 0;
                    } else if (fDist2 <= bigRadius && enoughRoomWidthor()) {
                        this.dragID = 2;
                    } else if (fDist3 <= bigRadius && enoughRoomHeightor()) {
                        this.dragID = 3;
                    } else if (z) {
                        this.dragID = 4;
                    } else {
                        float f3 = bigRadius * 2.0f;
                        if (fDist <= f3) {
                            this.dragID = 0;
                        } else if (enoughRoomWidthor() && fDist2 <= f3) {
                            this.dragID = 2;
                        } else if (enoughRoomHeightor() && fDist3 <= f3) {
                            this.dragID = 3;
                        } else if (dist(relX, relY, this.rotator) <= f3) {
                            this.dragID = 5;
                        }
                    }
                } else if (z) {
                    this.dragID = 4;
                }
                OnSelectEventListener_shape onSelectEventListener_shape2 = this.SelectListener;
                if (onSelectEventListener_shape2 != null && !this.isSelected) {
                    onSelectEventListener_shape2.onEvent_SelectShape(this.assigned_id_shape);
                }
                if (this.dragID == 4 && this.groupId != null && !this.groupId.isEmpty() && (getParent() instanceof textContainer)) {
                    ((textContainer) getParent()).beginGroupMove(this);
                }
                invalidate();
            } else if (actionMasked == 1) {
                MainActivity.helperClass.motionActionUp();
                boolean groupHandledUndo = false;
                if (this.dragID == 4 && this.groupId != null && !this.groupId.isEmpty()
                        && (getX() != this.oldPosX || getY() != this.oldPosY)
                        && (getParent() instanceof textContainer)) {
                    groupHandledUndo = ((textContainer) getParent()).commitGroupMoveUndo(this, geometryToBundle(this.oldPosX, this.oldPosY, this.oldWidth, this.oldHeight, this.oldAngle));
                }
                if (!groupHandledUndo && (getX() == this.oldPosX || getY() != this.oldPosY || this.oldWidth != this.width_f || this.oldHeight != this.height_f || this.oldAngle != this.angle)) {
                    if (this.dragID == 5 || this.rotationListener == null) {
                        onSelectEventListener_shape = this.SelectListener;
                        if (onSelectEventListener_shape != null) {
                            onSelectEventListener_shape.onEvent_ShapeGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldWidth, this.oldHeight, this.oldAngle), this.reference);
                        }
                    } else {
                        this.rotationListener.rotated(this.angle);
                    }
                }
                this.dragID = -1;
                invalidate();
            } else if (actionMasked == 2) {
                if (this.dragID != 5 && this.angle == 0) {
                    relX = MainActivity.helperClass.snapPosX(relX + getX(), false) - getX();
                }
                if (this.dragID != 5 && this.angle == 0) {
                    relY = MainActivity.helperClass.snapPosY(relY + getY(), false) - getY();
                }
                int i = this.dragID;
                if (i == 4) {
                    this.dX = (rawX - this.previousX) / getZoomFactor();
                    this.dY = (rawY - this.previousY) / getZoomFactor();
                    this.previousX = rawX;
                    this.previousY = rawY;
                    float prevX = getX();
                    float prevY = getY();
                    setX(MainActivity.helperClass.snapPosX(getX() + this.dX, this.width_f * 0.5f, true));
                    setY(MainActivity.helperClass.snapPosY(getY() + this.dY, this.height_f * 0.5f, true));
                    float deltaX = getX() - prevX;
                    float deltaY = getY() - prevY;
                    if (this.groupId != null && !this.groupId.isEmpty() && (getParent() instanceof textContainer)) {
                        ((textContainer) getParent()).offsetGroupSiblings(this, deltaX, deltaY);
                    }
                    invalidateParent();
                } else if (i == 5) {
                    float angleThreePoints = commonFuncs.getAngleThreePoints(this.rotator.x, this.rotator.y, this.width_f / 2.0f, this.height_f / 2.0f, relX, relY);
                    if (Math.abs(angleThreePoints) >= 1.0f) {
                        rotateShape(this.angle - angleThreePoints, true);
                    }
                } else {
                    commonFuncs.rotateAroundFloat(0.0f, 0.0f, this.width_f * 0.5f, this.height_f * 0.5f, this.angle, this.tmpPointPre);
                    int i2 = this.dragID;
                    if (i2 == 0) {
                        float fMax = Math.max(this.min_width, relX);
                        float fMax2 = Math.max(this.min_height, relY);
                        float f4 = fMax / fMax2;
                        float f5 = this.width_f;
                        float f6 = this.height_f;
                        float f7 = f4 > f5 / f6 ? fMax2 / f6 : fMax / f5;
                        this.width_f = Math.max(this.width_f * f7, this.min_width);
                        this.height_f = Math.max(this.height_f * f7, this.min_height);
                    } else if (i2 == 2) {
                        this.width_f = Math.max(this.min_width, relX);
                    } else if (i2 == 3) {
                        this.height_f = Math.max(this.min_height, relY);
                    }
                    requestLayout();
                    fullRedraw();
                    commonFuncs.rotateAroundFloat(0.0f, 0.0f, this.width_f * 0.5f, this.height_f * 0.5f, this.angle, this.tmpPointPost);
                    setX(getX() + (this.tmpPointPre[0] - this.tmpPointPost[0]));
                    setY(getY() + (this.tmpPointPre[1] - this.tmpPointPost[1]));
                }
            } else if (actionMasked == 3) {
                MainActivity.helperClass.motionActionUp();
                if (getX() == this.oldPosX) {
                    if (this.dragID == 5) {
                        onSelectEventListener_shape = this.SelectListener;
                        if (onSelectEventListener_shape != null) {
                            onSelectEventListener_shape.onEvent_ShapeGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldWidth, this.oldHeight, this.oldAngle), this.reference);
                        }
                    } else {
                        onSelectEventListener_shape = this.SelectListener;
                        if (onSelectEventListener_shape != null) {
                            onSelectEventListener_shape.onEvent_ShapeGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldWidth, this.oldHeight, this.oldAngle), this.reference);
                        }
                    }
                } else if (this.dragID == 5) {
                    onSelectEventListener_shape = this.SelectListener;
                    if (onSelectEventListener_shape != null) {
                        onSelectEventListener_shape.onEvent_ShapeGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldWidth, this.oldHeight, this.oldAngle), this.reference);
                    }
                } else {
                    onSelectEventListener_shape = this.SelectListener;
                    if (onSelectEventListener_shape != null) {
                        onSelectEventListener_shape.onEvent_ShapeGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldWidth, this.oldHeight, this.oldAngle), this.reference);
                    }
                }
                this.dragID = -1;
                invalidate();
            }
            return true;
        }
        return false;
    }

    public void UnFreezeFullRedraw() {
        this.frozen = false;
        requestLayout();
        fullRedraw();
    }

    Rect absolutePortion(RectF rectF, int i, int i2) {
        float f = i;
        float f2 = i2;
        return new Rect((int) ((rectF.left / 100.0f) * f), (int) ((rectF.top / 100.0f) * f2), (int) ((rectF.right / 100.0f) * f), (int) ((rectF.bottom / 100.0f) * f2));
    }

    public void applyBundle(Bundle bundle, boolean z) {
        ArrayList<String> stringArrayList;
        freezeFullRedraw();
        int i = bundle.getInt("shapeOldContainerWidth");
        int i2 = bundle.getInt("shapeOldContainerHeight");
        float containerWidth = MainActivity.helperClass.getContainerWidth() / i;
        float containerHeight = MainActivity.helperClass.getContainerHeight() / i2;
        float f = Float.parseFloat(bundle.getString(appStateConstants.SHAPE_WIDTH));
        float f2 = Float.parseFloat(bundle.getString(appStateConstants.SHAPE_HEIGHT));
        this.width_f = Math.max(f * containerWidth, this.min_width);
        this.height_f = Math.max(f2 * containerHeight, this.min_height);
        if (!z) {
            setX(bundle.getInt("shapeX") * containerWidth);
            setY(bundle.getInt("shapeY") * containerHeight);
        }
        rotateShape((int) Float.parseFloat(bundle.getString(appStateConstants.SHAPE_ROTATION)));
        if (!bundle.getBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY)) {
            this.hidden = !z && bundle.getBoolean(appStateConstants.OBJECT_HIDDEN);
            this.locked = !z && bundle.getBoolean(appStateConstants.OBJECT_LOCKED);
            this.isClipped = !z && bundle.getBoolean(appStateConstants.OBJECT_CLIPPED, false);
            String gid = !z ? bundle.getString(appStateConstants.OBJECT_GROUP_ID) : null;
            this.groupId = (gid != null && !gid.isEmpty()) ? gid : null;
            setShadow(bundle.getBoolean(appStateConstants.SHAPE_SHADOW_ENABLED), Float.valueOf(bundle.getString(appStateConstants.SHAPE_SHADOW_RADIUS)).floatValue(), bundle.getInt(appStateConstants.SHAPE_SHADOW_DX), bundle.getInt(appStateConstants.SHAPE_SHADOW_DY), bundle.getInt(appStateConstants.SHAPE_SHADOW_COLOR));
            setInnerShadow(bundle.getBoolean(appStateConstants.SHAPE_INNER_ENABLED), bundle.getInt(appStateConstants.SHAPE_INNER_RADIUS), bundle.getInt(appStateConstants.SHAPE_INNER_DX), bundle.getInt(appStateConstants.SHAPE_INNER_DY), bundle.getInt(appStateConstants.SHAPE_INNER_COLOR));
            setEmboss(bundle.getBoolean(appStateConstants.SHAPE_EMBOSS_ENABLED, isEmbossEnabled()), bundle.getInt(appStateConstants.SHAPE_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle.getInt(appStateConstants.SHAPE_EMBOSS_INTENSITY, getEmbossIntensity()), bundle.getInt(appStateConstants.SHAPE_EMBOSS_AMBIENT, getEmbossAmbient()), bundle.getInt(appStateConstants.SHAPE_EMBOSS_HARDNESS, getEmbossHardness()), bundle.getInt(appStateConstants.SHAPE_EMBOSS_BEVEL, getEmbossBevel()));
            rotate3d(bundle.getInt(appStateConstants.SHAPE_ROTATION_X, 0), bundle.getInt(appStateConstants.SHAPE_ROTATION_Y, 0));
            setColorOverlay(bundle.getBoolean(appStateConstants.SHAPE_COLOR_OVERLAY_ENABLED, false), bundle.getInt(appStateConstants.SHAPE_COLOR_OVERLAY_FILL_TYPE, 1), bundle.getInt(appStateConstants.SHAPE_COLOR_OVERLAY_COLOR, -1), new GradientMaker.GradientFill(bundle.getString(appStateConstants.SHAPE_COLOR_OVERLAY_GRADIENT)));
            setStroke(bundle.getBoolean(appStateConstants.SHAPE_STROKE_ENABLED, this.strokeEnabled), bundle.getInt(appStateConstants.SHAPE_STROKE_WIDTH, this.strokeRadius), bundle.getInt(appStateConstants.SHAPE_STROKE_COLOR, this.strokeColor));
            setShapeOpacity(bundle.getInt(appStateConstants.SHAPE_OPACITY, getShapeOpacity()));
            setShapeOpacityShadowInclude(bundle.getBoolean(appStateConstants.SHAPE_OPACITY_SHADOW_INCLUDE, isShapeOpacityShadowInclude()));
            if (bundle.getStringArrayList(appStateConstants.SHAPE_REMOVE_COLOR_CT) != null) {
                stringArrayList = bundle.getStringArrayList(appStateConstants.SHAPE_REMOVE_COLOR_CT);
            } else if (bundle.getInt(appStateConstants.SHAPE_REMOVE_COLOR_COLOR) == 0 || bundle.getInt(appStateConstants.SHAPE_REMOVE_COLOR_TOLERANCE) == 0) {
                stringArrayList = null;
            } else {
                ArrayList<String> arrayList = new ArrayList<>();
                arrayList.add(bundle.getString(appStateConstants.SHAPE_REMOVE_COLOR_COLOR));
                arrayList.add(bundle.getString(appStateConstants.SHAPE_REMOVE_COLOR_TOLERANCE));
                stringArrayList = arrayList;
            }
            setRemoveColorOptionsPacked(bundle.getBoolean(appStateConstants.SHAPE_REMOVE_COLOR_ENABLED, isRemoveColorEnabled()), bundle.getInt(appStateConstants.SHAPE_REMOVE_COLOR_BLUR, getRemoveColorBlur()), stringArrayList);
            setPerspectiveEnabled(bundle.getBoolean(appStateConstants.SHAPE_PERSPECTIVE_ENABLED, isPerspectiveEnabled()));
            if (isPerspectiveEnabled()) {
                setPerspectivePoints(new PointF(bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f)) / 1000.0f), new PointF(bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f)) / 1000.0f), new PointF(bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f)) / 1000.0f), new PointF(bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.SHAPE_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f)) / 1000.0f));
            }
            set3dEnabled(bundle.getBoolean(appStateConstants.SHAPE_THREE_D_ENABLED, isThreeDEnabled()));
            if (isThreeDEnabled()) {
                set3dViewType(bundle.getInt(appStateConstants.SHAPE_THREE_D_VIEW_TYPE, getThreeDViewType()));
                set3dDepth(bundle.getInt(appStateConstants.SHAPE_THREE_D_DEPTH), bundle.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken()), getThreeDQuality(), bundle.getBoolean(appStateConstants.SHAPE_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude()));
                String string = bundle.getString(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_V2);
                set3dDepthColor(bundle.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType()), bundle.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill()), string == null ? new GradientMaker.GradientFill(bundle.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_TYPE, getThreeDDepthGradientFill().getType()), bundle.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_START, getThreeDDepthGradientFill().getStartColor()), bundle.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_END, getThreeDDepthGradientFill().getEndColor())) : new GradientMaker.GradientFill(string), bundle.getBoolean(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic()));
                set3dLighting(bundle.getBoolean(appStateConstants.SHAPE_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled()), bundle.getInt(appStateConstants.SHAPE_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle.getInt(appStateConstants.SHAPE_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity()), bundle.getInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow()), bundle.getInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness()));
                int degrees = bundle.getInt(appStateConstants.SHAPE_THREE_D_OBLIQUE_ANGLE, -1);
                if (degrees == -1) {
                    degrees = (int) Math.toDegrees(Math.atan2(bundle.getInt(appStateConstants.SHAPE_THREE_D_OFFSET_X, 1), bundle.getInt(appStateConstants.SHAPE_THREE_D_OFFSET_Y, 1)));
                }
                set3dObliqueAngle(degrees);
            }
            CropInfo cropInfo = new CropInfo(bundle.getBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_CROP_INFO));
            setNewTextureSrc(new ImageSource(bundle.getBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_SRC)), cropInfo.getRot(), cropInfo.getPortion(), cropInfo.isFlipH(), cropInfo.isFlipV());
            setTextureMaintainAspect(bundle.getBoolean(appStateConstants.SHAPE_TEXTURE_MAINTAIN_ASPECT, false));
            setTextureScale(bundle.getInt(appStateConstants.SHAPE_TEXTURE_SCALE, 10));
            if (bundle.getBoolean(appStateConstants.SHAPE_IMAGE_SRC_V2)) {
                setNewImgSrc(new ImageSource(bundle.getBundle(appStateConstants.SHAPE_IMAGE_SRC)), bundle.getInt(appStateConstants.SHAPE_IMAGE_SHAPE_TYPE));
                setNewImgCropFromBundle(bundle.getBundle(appStateConstants.SHAPE_IMAGE_CROP_INFO));
            } else {
                setNewImgSrc(bundle.getInt(appStateConstants.SHAPE_IMAGE_FILE_TYPE), bundle.getString(appStateConstants.SHAPE_IMAGE_FILE_SRC), bundle.getInt(appStateConstants.SHAPE_IMAGE_SHAPE_TYPE));
            }
            Bundle bundle2 = bundle.getBundle(appStateConstants.SHAPE_BMP_ERASER_MASK);
            setBmpPathMasks(bundle2 != null ? new BmpPathMasks(bundle2) : null);
            setBezierShapeData(bundle.getBundle(appStateConstants.SHAPE_BEZIER_DATA));
            setArrowData(bundle.getBundle(appStateConstants.SHAPE_ARROW_DATA));
            setShapeData(bundle.getBundle(appStateConstants.SHAPE_SHAPE_DATA));
            this.bezierMaskEnabled = bundle.getBoolean(appStateConstants.SHAPE_BEZIER_MASK_ENABLED);
            setBezierMaskIn(bundle.getBoolean(appStateConstants.SHAPE_BEZIER_MASK_IN, true));
            setBezierMaskBundle(bundle.getBundle(appStateConstants.SHAPE_BEZIER_MASK_DATA));
            this.bezierMaskPath = null;
            setEffects(bundle.getInt(appStateConstants.SHAPE_EFFECTS_HUE), bundle.getInt(appStateConstants.SHAPE_EFFECTS_SATURATION), bundle.getInt(appStateConstants.SHAPE_EFFECTS_BRIGHTNESS), bundle.getInt(appStateConstants.SHAPE_EFFECTS_CONTRAST));
        }
        UnFreezeFullRedraw();
    }

    void applyCamera(Canvas canvas, Camera camera) {
        camera.getMatrix(this.mMatrix);
        this.mMatrix.preTranslate((-((getWidth() - getPaddingLeft()) - getPaddingRight())) / 2, (-((getHeight() - getPaddingTop()) - getPaddingBottom())) / 2);
        this.mMatrix.postTranslate(((getWidth() - getPaddingLeft()) - getPaddingRight()) / 2, ((getHeight() - getPaddingTop()) - getPaddingBottom()) / 2);
        canvas.concat(this.mMatrix);
    }

    public void applyEffects() {
        if (this.brightness == 0 && this.contrast == 0 && this.saturation == 0 && this.hue == 0) {
            this.currColorFilter = null;
        } else {
            this.currColorFilter = ColorFilterGenerator.adjustColor(this.brightness, this.contrast, this.saturation, this.hue);
        }
        fullRedraw();
    }

    public Bitmap blurMask(Bitmap bitmap, int i) {
        if (i <= 0) {
            return bitmap;
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Paint paint = new Paint(1);
        paint.setAntiAlias(true);
        paint.setDither(true);
        Canvas canvas = new Canvas();
        canvas.setBitmap(bitmapCreateBitmap);
        paint.setMaskFilter(new BlurMaskFilter(i, BlurMaskFilter.Blur.NORMAL));
        canvas.drawBitmap(bitmap.extractAlpha(), 0.0f, 0.0f, paint);
        paint.setMaskFilter(null);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        return bitmapCreateBitmap;
    }

    public boolean compareCrop(RectF rectF, int i, boolean z, boolean z2, boolean z3) {
        return this.bitmapPortion.equals(rectF) && this.bitmapInRotation == i && isBitmapCircularCrop() == z && this.flipHor == z2 && this.flipVer == z3;
    }

    @Override // android.view.View
    protected void dispatchDraw(Canvas canvas) {
        canvas.setDrawFilter(new PaintFlagsDrawFilter(1, 1));
        super.dispatchDraw(canvas);
    }

    float dist(float f, float f2, PointF pointF) {
        return (float) Math.sqrt(((f - pointF.x) * (f - pointF.x)) + ((f2 - pointF.y) * (f2 - pointF.y)));
    }

    PointF divideVector(PointF pointF, int i) {
        float f = i;
        return new PointF(pointF.x / f, pointF.y / f);
    }

    void drawHandles(Canvas canvas) {
        canvas.drawCircle(this.resizor.x, this.resizor.y, getBigRadius(), this.paintHandlesBorder);
        canvas.drawCircle(this.resizor.x, this.resizor.y, getBigRadius(), this.dragID == 0 ? this.paintHandlesHighlight : this.paintHandles);
        canvas.drawArc(new RectF(this.rotator.x - getBigRadius(), this.rotator.y - getBigRadius(), this.rotator.x + getBigRadius(), this.rotator.y + getBigRadius()), 75.0f, 120.0f, false, this.paintHandleRotateBorder);
        canvas.drawArc(new RectF(this.rotator.x - getBigRadius(), this.rotator.y - getBigRadius(), this.rotator.x + getBigRadius(), this.rotator.y + getBigRadius()), 75.0f, 120.0f, false, this.paintHandleRotate);
        if (enoughRoomWidthor()) {
            canvas.drawCircle(this.widthor.x, this.widthor.y, this.smallBallRadius, this.paintHandlesBorder);
            canvas.drawCircle(this.widthor.x, this.widthor.y, this.smallBallRadius, this.dragID == 2 ? this.paintHandlesHighlight : this.paintHandles);
        }
        if (enoughRoomHeightor()) {
            canvas.drawCircle(this.heightor.x, this.heightor.y, this.smallBallRadius, this.paintHandlesBorder);
            canvas.drawCircle(this.heightor.x, this.heightor.y, this.smallBallRadius, this.dragID == 3 ? this.paintHandlesHighlight : this.paintHandles);
        }
    }

    public void editSrc(int i, ImageSource imageSource, boolean z, float f, float f2) {
        this.shapeType = i;
        this.imgSource = imageSource;
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.circularCrop = false;
        this.currBitmap = null;
        this.bmpMasks = null;
        if (z) {
            this.width_f = Math.max(f, this.min_width);
            this.height_f = Math.max(f2, this.min_height);
            requestLayout();
        }
        fullRedraw();
    }

    boolean enoughRoomHeightor() {
        return this.width_f >= this.bigBallRadius * 3.0f;
    }

    boolean enoughRoomWidthor() {
        return this.height_f >= this.bigBallRadius * 3.0f;
    }

    public void freezeFullRedraw() {
        this.frozen = true;
    }

    public void fullRedraw() {
        this.need_redraw = true;
        invalidate();
    }

    float getBigRadius() {
        float fMax = Math.max(this.width_f, this.height_f);
        float f = this.bigBallRadius;
        return fMax > 2.0f * f ? f : 0.3f * fMax;
    }

    public int getBitmapInRotation() {
        return this.bitmapInRotation;
    }

    public RectF getBitmapPortion(boolean z) {
        return z ? new RectF(this.bitmapPortion) : this.bitmapPortion;
    }

    Bitmap getBitmapToDraw() {
        Bitmap bitmap;
        return (!this.EmbossEnabled || (bitmap = this.bitmap_emboss) == null) ? this.bitmap_cache : bitmap;
    }

    public BmpPathMasks getBmpPathMasks() {
        BmpPathMasks bmpPathMasks = this.bmpMasks;
        if (bmpPathMasks != null) {
            return bmpPathMasks.copy();
        }
        return null;
    }

    public RectF getBoundsRect() {
        return new RectF(getX(), getY(), getX() + this.width_f, getY() + this.height_f);
    }

    public int getBrightness() {
        return this.brightness;
    }

    public int getColorAt(int i, int i2) {
        if (!validImage(this.bitmap_cache)) {
            return 0;
        }
        Bitmap bitmap = this.bitmap_cache;
        float sx = this.width_f > 0.0f ? bitmap.getWidth() / this.width_f : 1.0f;
        float sy = this.height_f > 0.0f ? bitmap.getHeight() / this.height_f : 1.0f;
        int px = Math.max(0, Math.min((int) (i * sx), bitmap.getWidth() - 1));
        int py = Math.max(0, Math.min((int) (i2 * sy), bitmap.getHeight() - 1));
        return bitmap.getPixel(px, py);
    }

    public int getColorOverlayColor() {
        return this.colorOverlayColor;
    }

    public int getColorOverlayFillType() {
        return this.colorOverlayFillType;
    }

    public GradientMaker.GradientFill getColorOverlayGradient() {
        return this.colorOverlayGradient;
    }

    public int getContrast() {
        return this.contrast;
    }

    public Bitmap getCurrBitmap() {
        return this.currBitmap;
    }

    public Bitmap getLayerPreviewBitmap() {
        if (validImage(this.bitmap_thumbnail)) {
            return this.bitmap_thumbnail;
        }
        if (!this.renderMode && validImage(this.bitmap_cache)) {
            return this.bitmap_cache;
        }
        return validImage(this.currBitmap) ? this.currBitmap : null;
    }

    private void updateThumbnailFromCache() {
        Bitmap src = getBitmapToDraw();
        if (!validImage(src)) {
            return;
        }
        int maxThumb = 128;
        int w = src.getWidth();
        int h = src.getHeight();
        float scale = Math.min(1.0f, maxThumb / (float) Math.max(1, Math.max(w, h)));
        int tw = Math.max(1, Math.round(w * scale));
        int th = Math.max(1, Math.round(h * scale));
        Bitmap thumb = Bitmap.createBitmap(tw, th, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(thumb);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
        p.setFilterBitmap(true);
        c.drawBitmap(src, new Rect(0, 0, w, h), new Rect(0, 0, tw, th), p);
        Bitmap oldThumb = this.bitmap_thumbnail;
        this.bitmap_thumbnail = thumb;
        if (oldThumb != null && oldThumb != thumb) {
            recycleQuietly(oldThumb);
        }
        if (this.layersListener != null) {
            this.layersListener.imageChanged(false);
        }
    }

    /**
     * Builds a fresh, RAM-capped ARGB_8888 bitmap representing the visible post-eraser,
     * post-color-key, post-crop/flip/rotation layer for offline Select Subject segmentation.
     */
    public Bitmap createSegmentationInputBitmap(int maxDim) {
        if (!validImage(this.currBitmap)) {
            loadResources();
        }
        if (!validImage(this.currBitmap)) {
            return null;
        }
        if (!this.renderMode && !this.need_redraw && validImage(this.bitmap_cache)) {
            int cw = this.bitmap_cache.getWidth();
            int ch = this.bitmap_cache.getHeight();
            float scale = Math.min(1.0f, maxDim / (float) Math.max(1, Math.max(cw, ch)));
            int outW = Math.max(1, Math.round(cw * scale));
            int outH = Math.max(1, Math.round(ch * scale));
            Bitmap copy = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(copy);
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
            p.setFilterBitmap(true);
            c.drawBitmap(this.bitmap_cache, new Rect(0, 0, cw, ch), new Rect(0, 0, outW, outH), p);
            return copy;
        }

        float maxDisplay = Math.max(1.0f, Math.max(this.width_f, this.height_f));
        float srcRegionW = Math.max(1.0f, this.currBitmap.getWidth() * (this.bitmapPortion.width() / 100.0f));
        float srcRegionH = Math.max(1.0f, this.currBitmap.getHeight() * (this.bitmapPortion.height() / 100.0f));
        float desiredMax = Math.min(Math.max(maxDisplay, Math.max(srcRegionW, srcRegionH)), maxDim);
        float scale = Math.max(0.1f, desiredMax / maxDisplay);
        int outW = Math.max(1, Math.round(this.width_f * scale));
        int outH = Math.max(1, Math.round(this.height_f * scale));
        float sx = outW / Math.max(1.0f, this.width_f);
        float sy = outH / Math.max(1.0f, this.height_f);

        Bitmap result = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(result);
        canvas.scale(sx, sy);

        RectF boundsRect = new RectF(0.0f, 0.0f, this.width_f, this.height_f);
        RectF portion = this.bitmapPortion;
        RectF region = rotateRect(boundsRect, this.bitmapInRotation);
        Rect absRegion = absolutePortion(portion, this.currBitmap.getWidth(), this.currBitmap.getHeight());

        Paint drawPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
        drawPaint.setFilterBitmap(true);
        drawPaint.setColorFilter(this.currColorFilter);

        canvas.save();
        canvas.scale(this.flipHor ? -1.0f : 1.0f, this.flipVer ? -1.0f : 1.0f, boundsRect.centerX(), boundsRect.centerY());
        canvas.rotate(this.bitmapInRotation, boundsRect.centerX(), boundsRect.centerY());
        canvas.drawBitmap(this.currBitmap, absRegion, region, drawPaint);

        Paint clearPaint = new Paint(1);
        clearPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        if (this.circularCrop) {
            canvas.drawPath(getOvalPath(region), clearPaint);
        }
        if (this.bmpMasks != null) {
            canvas.save();
            canvas.translate(region.left, region.top);
            canvas.scale(100.0f / portion.width(), 100.0f / portion.height());
            canvas.translate((portion.left / 100.0f) * (-1.0f) * region.width(), (portion.top / 100.0f) * (-1.0f) * region.height());
            Paint maskPaint = new Paint(1);
            maskPaint.setStyle(Paint.Style.STROKE);
            ImageEraseView.drawMasks(canvas, maskPaint, this.bmpMasks, region, null);
            canvas.restore();
        }
        canvas.restore();

        if (this.bezierMaskEnabled) {
            if (this.bezierMaskPath == null) {
                recreateBezierMaskPath();
            }
            if (this.bezierMaskPath != null && commonFuncs.isValidRect(this.bezierMaskRect)) {
                canvas.save();
                canvas.scale(this.width_f / this.bezierMaskRect.width(), this.height_f / this.bezierMaskRect.height());
                canvas.translate(-this.bezierMaskRect.left, -this.bezierMaskRect.top);
                if (this.bezierMaskIn) {
                    Iterator<Path> it = this.bezierMaskPath.iterator();
                    while (it.hasNext()) {
                        canvas.drawPath(it.next(), clearPaint);
                    }
                } else {
                    canvas.drawPath(commonFuncs.invertPath(this.bezierMaskPath, this.bezierMaskRect.left, this.bezierMaskRect.top, this.bezierMaskRect.right, this.bezierMaskRect.bottom), clearPaint);
                }
                canvas.restore();
            }
        }

        if (this.removeColorEnabled) {
            MakeTransparent(result);
        }
        return result;
    }

    public void replaceWithCutoutImage(ImageSource imageSource) {
        this.shapeType = SHAPE_TYPE_GALLERY;
        this.imgSource = imageSource;
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.bitmapInRotation = 0;
        this.flipHor = false;
        this.flipVer = false;
        this.circularCrop = false;
        this.bezierMaskEnabled = false;
        this.bezierMaskBundle = null;
        this.bezierMaskPath = null;
        this.bmpMasks = null;
        this.removeColorEnabled = false;
        this.currBitmap = null;
        recycleQuietly(this.bitmap_cache);
        this.bitmap_cache = null;
        fullRedraw();
    }

    int[] getCurrBitmapDimensions() {
        Bitmap bitmap = this.currBitmap;
        if (bitmap != null) {
            return new int[]{bitmap.getWidth(), this.currBitmap.getHeight()};
        }
        try {
            if (this.imgSource.getSourceType() != ImageSource.SourceType.assets) {
                return commonFuncs.getDimensionsFromPath(this.imgSource.getPath());
            }
            String path = this.imgSource.getPath();
            if (this.imgSource.isAssetFolder()) {
                path = path + "/" + getContext().getAssets().list(this.imgSource.getPath())[0];
            }
            return commonFuncs.getDimensionsFromAssets(path, getContext());
        } catch (Exception unused) {
            return new int[]{1, 1};
        }
    }

    public int getEmbossAmbient() {
        return this.EmbossAmbient;
    }

    public int getEmbossBevel() {
        return this.EmbossBevel;
    }

    public int getEmbossHardness() {
        return this.EmbossHardness;
    }

    public int getEmbossIntensity() {
        return this.EmbossIntensity;
    }

    public int getEmbossLightAngle() {
        return this.EmbossLightAngle;
    }

    public int getHue() {
        return this.hue;
    }

    public ImageSource getImageSource() {
        return this.imgSource.copy();
    }

    public int getInnerShadowColor() {
        return this.shadow_inner_color;
    }

    public boolean getInnerShadowEnabled() {
        return this.shadow_inner_enabled.booleanValue();
    }

    public int getInnerShadow_dx() {
        return this.shadow_inner_dx;
    }

    public int getInnerShadow_dy() {
        return this.shadow_inner_dy;
    }

    public int getInnerShadow_radius() {
        return this.shadow_inner_radius;
    }

    Path getOvalPath(RectF rectF) {
        Path path = new Path();
        path.addRect(rectF, Path.Direction.CW);
        path.addOval(new RectF((int) Math.ceil(rectF.left), (int) Math.ceil(rectF.top), (int) Math.floor(rectF.right), (int) Math.floor(rectF.bottom)), Path.Direction.CCW);
        return path;
    }

    public int getRemoveColorBlur() {
        return this.removeColorBlur;
    }

    public ArrayList<ColorTolerance> getRemoveColorsTolerances(boolean z) {
        if (!z) {
            return this.removeColorColors;
        }
        ArrayList<ColorTolerance> arrayList = new ArrayList<>(this.removeColorColors.size());
        Iterator<ColorTolerance> it = this.removeColorColors.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().copy());
        }
        return arrayList;
    }

    float getRenderScaleF() {
        if (this.renderMode) {
            return this.renderScaleF;
        }
        return 1.0f;
    }

    public int getSaturation() {
        return this.saturation;
    }

    public int getShadowColor() {
        return this.shadow_color;
    }

    public boolean getShadowEnabled() {
        return this.shadow_enabled.booleanValue();
    }

    public int getShadow_dx() {
        return this.shadow_dx;
    }

    public int getShadow_dy() {
        return this.shadow_dy;
    }

    public int getShadow_radius() {
        return (int) this.shadow_radius;
    }

    public float getShapeHeight() {
        return this.height_f;
    }

    public int getShapeOpacity() {
        return this.shapeOpacity;
    }

    public int getShapeType() {
        return this.shapeType;
    }

    public float getShapeWidth() {
        return this.width_f;
    }

    public int getStrokeColor() {
        return this.strokeColor;
    }

    public boolean getStrokeEnabled() {
        return this.strokeEnabled;
    }

    public int getStrokeRadius() {
        return this.strokeRadius;
    }

    public int getTextRotationX() {
        return this.RotationX;
    }

    public int getTextRotationY() {
        return this.RotationY;
    }

    public int getTextureScale() {
        return this.textureScale;
    }

    public ImageSource getTextureSrc() {
        return this.textureSrc.copy();
    }

    public int getThreeDDepth() {
        return this.threeDDepth;
    }

    public int getThreeDDepthColorFill() {
        return this.threeDDepthColorFill;
    }

    public int getThreeDDepthDarken() {
        return this.threeDDepthDarken;
    }

    public int getThreeDDepthFillType() {
        return this.threeDDepthFillType;
    }

    public GradientMaker.GradientFill getThreeDDepthGradientFill() {
        return this.threeDDepthGradientFill;
    }

    public int getThreeDLightingIntensity() {
        return this.threeDLightingIntensity;
    }

    public int getThreeDLightingShadow() {
        return this.threeDLightingShadow;
    }

    public int getThreeDLightingSpecularHardness() {
        return this.threeDLightingSpecularHardness;
    }

    public int getThreeDObliqueAngle() {
        return this.threeDObliqueAngle;
    }

    public int getThreeDQuality() {
        return this.threeDQuality;
    }

    public int getThreeDViewType() {
        return this.threeDViewType;
    }

    public float getZoomFactor() {
        return MainActivity.helperClass.getZoomFactor();
    }

    public void hideTemp() {
        if (this.hidden) {
            return;
        }
        setHidden(true);
        this.tmpHidden = true;
    }

    @Override // android.view.View
    public void invalidate() {
        if (this.frozen) {
            return;
        }
        super.invalidate();
        invalidateParent();
    }

    @Override // android.view.View
    public void invalidate(int i, int i2, int i3, int i4) {
        if (this.frozen) {
            return;
        }
        super.invalidate(i, i2, i3, i4);
        invalidateParent();
    }

    @Override // android.view.View
    public void invalidate(Rect rect) {
        if (this.frozen) {
            return;
        }
        super.invalidate(rect);
        invalidateParent();
    }

    PointF invertVector(PointF pointF) {
        return new PointF(pointF.x * (-1.0f), pointF.y * (-1.0f));
    }

    public boolean isBezierMaskEnabled() {
        return this.bezierMaskEnabled;
    }

    public boolean isBezierMaskIn() {
        return this.bezierMaskIn;
    }

    public boolean isBitmapCircularCrop() {
        return this.circularCrop;
    }

    public boolean isColorOverlayEnabled() {
        return this.colorOverlayEnabled;
    }

    public boolean isEmbossEnabled() {
        return this.EmbossEnabled;
    }

    public boolean isEmptySticker() {
        return this.imgSource.checkValid() && this.imgSource.getPath().equals("misc/empty") && getShapeType() == SHAPE_TYPE_STICKER;
    }

    public boolean isFlipHor() {
        return this.flipHor;
    }

    public boolean isFlipVer() {
        return this.flipVer;
    }

    public boolean isHidden() {
        return this.hidden;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean hasOuterShadowForClip() {
        return this.shadow_enabled.booleanValue() && this.dragID != 0 && this.dragID != 3 && this.dragID != 2;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean isLayerHidden() {
        return this.hidden;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean isLayerLocked() {
        return this.locked;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean isHandleHit(CustomMotionEvent customMotionEvent) {
        if (!this.isSelected || this.locked) {
            return false;
        }
        updateHandlePos();
        float relX = customMotionEvent.getRelX();
        float relY = customMotionEvent.getRelY();
        boolean inside = relX <= this.width_f && relY <= this.height_f && relY >= 0.0f && relX >= 0.0f;
        float bigRadius = getBigRadius();
        float outerRadius = bigRadius * 2.0f;
        float r = inside ? bigRadius : outerRadius;
        if (dist(relX, relY, this.resizor) <= r) {
            return true;
        }
        if (enoughRoomWidthor() && dist(relX, relY, this.widthor) <= r) {
            return true;
        }
        if (enoughRoomHeightor() && dist(relX, relY, this.heightor) <= r) {
            return true;
        }
        return !inside && dist(relX, relY, this.rotator) <= outerRadius;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean isOpaqueAtLocalPoint(float relX, float relY) {
        if (this.width_f <= 0.0f || this.height_f <= 0.0f) {
            return false;
        }
        float lx = relX;
        float ly = relY;
        if (this.perspectiveEnabled && !this.tempDisablePerspective) {
            float w = this.width_f;
            float h = this.height_f;
            this.tmpHitMatrix.setPolyToPoly(
                    new float[]{0.0f, 0.0f, w, 0.0f, w, h, 0.0f, h}, 0,
                    new float[]{
                            this.perspectivePoint1.x * w, this.perspectivePoint1.y * h,
                            this.perspectivePoint2.x * w, this.perspectivePoint2.y * h,
                            this.perspectivePoint3.x * w, this.perspectivePoint3.y * h,
                            this.perspectivePoint4.x * w, this.perspectivePoint4.y * h
                    }, 0, 4);
            if (this.tmpHitMatrix.invert(this.tmpHitInvMatrix)) {
                this.tmpHitPoint[0] = lx;
                this.tmpHitPoint[1] = ly;
                this.tmpHitInvMatrix.mapPoints(this.tmpHitPoint);
                lx = this.tmpHitPoint[0];
                ly = this.tmpHitPoint[1];
            }
        }
        if (lx < 0.0f || lx > this.width_f || ly < 0.0f || ly > this.height_f) {
            return false;
        }
        Bitmap cache = this.bitmap_cache;
        if (!validImage(cache) || this.need_redraw) {
            return true;
        }
        int bw = cache.getWidth();
        int bh = cache.getHeight();
        int cx = Math.max(0, Math.min(bw - 1, Math.round((lx / this.width_f) * bw)));
        int cy = Math.max(0, Math.min(bh - 1, Math.round((ly / this.height_f) * bh)));
        int minX = Math.max(0, cx - 1);
        int maxX = Math.min(bw - 1, cx + 1);
        int minY = Math.max(0, cy - 1);
        int maxY = Math.min(bh - 1, cy + 1);
        for (int y = minY; y <= maxY; y++) {
            for (int x = minX; x <= maxX; x++) {
                if (Color.alpha(cache.getPixel(x, y)) >= HIT_ALPHA_THRESHOLD) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public void getLocalRenderBounds(RectF rectF, boolean includeOuterShadow) {
        rectF.set(0.0f, 0.0f, this.width_f, this.height_f);
        if (this.perspectiveEnabled && !this.tempDisablePerspective) {
            rectF.union(this.perspectivePoint1.x * this.width_f, this.perspectivePoint1.y * this.height_f);
            rectF.union(this.perspectivePoint2.x * this.width_f, this.perspectivePoint2.y * this.height_f);
            rectF.union(this.perspectivePoint3.x * this.width_f, this.perspectivePoint3.y * this.height_f);
            rectF.union(this.perspectivePoint4.x * this.width_f, this.perspectivePoint4.y * this.height_f);
        }
        if (this.strokeEnabled) {
            rectF.inset(-this.strokeRadius, -this.strokeRadius);
        }
        if (includeOuterShadow && this.shadow_enabled.booleanValue()) {
            int pad = this.strokeEnabled ? this.shadow_padding + this.strokeRadius : this.shadow_padding;
            rectF.union(this.shadow_dx - pad, this.shadow_dy - pad, this.width_f + this.shadow_dx + pad, this.height_f + this.shadow_dy + pad);
        }
        if (this.threeDEnabled) {
            float depthPad = Math.max(1, commonFuncs.dpToPxInt(this.threeDDepth));
            rectF.inset(-depthPad, -depthPad);
        }
        if (this.RotationX != 0 || this.RotationY != 0) {
            float margin = Math.max(this.width_f, this.height_f) * 0.25f;
            rectF.inset(-margin, -margin);
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public void drawSelectionOverlay(Canvas canvas) {
        if (!this.isSelected || this.renderMode || this.hidden) {
            return;
        }
        canvas.drawRect(0.0f, 0.0f, this.width_f, this.height_f, this.paintSelectedBorder);
        canvas.drawRect(0.0f, 0.0f, this.width_f, this.height_f, this.paintSelected);
        drawHandles(canvas);
    }

    public boolean isLocked() {
        return this.locked;
    }

    boolean isNotVisible() {
        if (!MainActivity.helperClass.safetyCheck()) {
            return false;
        }
        Rect rect = new Rect(0, 0, MainActivity.helperClass.getContainerWidth(), MainActivity.helperClass.getContainerHeight());
        Point point = new Point(getLeft(), getTop());
        Point point2 = new Point(getLeft(), getBottom());
        Point point3 = new Point(getRight(), getTop());
        Point point4 = new Point(getRight(), getBottom());
        return (rect.contains(point.x, point.y) || rect.contains(point2.x, point2.y) || rect.contains(point3.x, point3.y) || rect.contains(point4.x, point4.y)) ? false : true;
    }

    public boolean isPerspectiveEnabled() {
        return this.perspectiveEnabled;
    }

    public boolean isRemoveColorEnabled() {
        return this.removeColorEnabled;
    }

    @Override // android.view.View
    public boolean isSelected() {
        return this.isSelected;
    }

    public boolean isShapeOpacityShadowInclude() {
        return this.shapeOpacityShadowInclude;
    }

    public boolean isTextureMaintainAspect() {
        return this.textureMaintainAspect;
    }

    public boolean isThreeDDepthColorAutomatic() {
        return this.threeDDepthColorAutomatic;
    }

    public boolean isThreeDEnabled() {
        return this.threeDEnabled;
    }

    public boolean isThreeDLightingEnabled() {
        return this.threeDLightingEnabled;
    }

    public boolean isThreeDStokeInclude() {
        return this.threeDStokeInclude;
    }

    void loadResources() {
        if (!this.imgSource.checkValid()) {
            this.currBitmap = null;
        } else if (this.imgSource.getSourceType() == ImageSource.SourceType.assets) {
            try {
                String[] list = getContext().getAssets().list(this.imgSource.getPath());
                int iMax = (int) (Math.max(this.width_f, this.height_f) * getRenderScaleF());
                int targetMax = this.renderMode ? iMax : Math.min(MAX_WORKING_CACHE_DIM, Math.max(iMax, 512));
                String str = list[0];
                for (String str2 : list) {
                    if (!str2.contains("thumb")) {
                        int[] dimensionsFromAssets = commonFuncs.getDimensionsFromAssets(this.imgSource.getPath() + "/" + str2, getContext());
                        dimensionsFromAssets[0] = (int) (dimensionsFromAssets[0] * (this.renderMode ? this.bitmapPortion.width() / 100.0f : 1.0f));
                        dimensionsFromAssets[1] = (int) (dimensionsFromAssets[1] * (this.renderMode ? this.bitmapPortion.height() / 100.0f : 1.0f));
                        if (Math.max(dimensionsFromAssets[0], dimensionsFromAssets[1]) >= targetMax) {
                            str = str2;
                            break;
                        }
                    }
                }
                this.currBitmap = commonFuncs.loadBitmapFromAsset(getContext(), this.imgSource.getPath() + "/" + str, 1);
            } catch (Exception unused) {
                this.currBitmap = null;
            }
        } else if (this.imgSource.getSourceType() == ImageSource.SourceType.local_file) {
            try {
                int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(this.imgSource.getPath());
                int rawW = Math.max(1, dimensionsFromPath[0]);
                int rawH = Math.max(1, dimensionsFromPath[1]);
                int effW = Math.max(1, (int) (rawW * (this.renderMode ? this.bitmapPortion.width() / 100.0f : 1.0f)));
                int effH = Math.max(1, (int) (rawH * (this.renderMode ? this.bitmapPortion.height() / 100.0f : 1.0f)));
                int targetW;
                int targetH;
                if (this.renderMode) {
                    targetW = Math.max(1, (int) (this.width_f * getRenderScaleF()));
                    targetH = Math.max(1, (int) (this.height_f * getRenderScaleF()));
                } else {
                    targetW = Math.max(1, (int) Math.max(this.width_f, Math.min(effW, MAX_WORKING_CACHE_DIM)));
                    targetH = Math.max(1, (int) Math.max(this.height_f, Math.min(effH, MAX_WORKING_CACHE_DIM)));
                }
                this.currBitmap = commonFuncs.getBitmapFromPath(this.imgSource.getPath(), computeSafeInSampleSize(effW, effH, targetW, targetH));
            } catch (Exception unused2) {
                this.currBitmap = null;
            }
        }
        OnShapeNotifyLayers onShapeNotifyLayers = this.layersListener;
        if (onShapeNotifyLayers != null) {
            onShapeNotifyLayers.imageChanged(this.renderMode);
        }
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i;
        int i2;
        Rect rect;
        RectF rectF;
        int i3;
        Bitmap bitmap;
        updateHandlePos();
        int iMax = Math.max(1, commonFuncs.dpToPxInt(this.threeDDepth));
        RectF rectF2 = new RectF(0.0f, 0.0f, this.width_f, this.height_f);
        canvas.save();
        if (this.perspectiveEnabled && !this.tempDisablePerspective) {
            Matrix matrix = new Matrix();
            float f = this.width_f;
            float f2 = this.height_f;
            matrix.setPolyToPoly(new float[]{0.0f, 0.0f, f, 0.0f, f, f2, 0.0f, f2}, 0, new float[]{this.perspectivePoint1.x * this.width_f, this.perspectivePoint1.y * this.height_f, this.perspectivePoint2.x * this.width_f, this.perspectivePoint2.y * this.height_f, this.perspectivePoint3.x * this.width_f, this.perspectivePoint3.y * this.height_f, this.perspectivePoint4.x * this.width_f, this.perspectivePoint4.y * this.height_f}, 0, 4);
            canvas.concat(matrix);
        }
        Camera camera = new Camera();
        camera.rotateY(clipAngle(this.RotationY, true));
        camera.rotateX(clipAngle(this.RotationX, true));
        Camera camera2 = new Camera();
        camera2.rotateY(clipAngle(this.RotationY, true));
        camera2.rotateX(clipAngle(this.RotationX, true));
        float f3 = iMax;
        camera2.translate(0.0f, 0.0f, f3);
        canvas.save();
        applyCamera(canvas, camera);
        this.paint.setAntiAlias(true);
        this.paint.setFilterBitmap(true);
        this.paint.setDither(true);
        this.paint.setStrokeJoin(Paint.Join.ROUND);
        this.paint.setStrokeWidth(1.0f);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setColor(Color.parseColor("#000000"));
        if (this.need_redraw && this.currBitmap == null) {
            loadResources();
        }
        if (validImage(this.currBitmap)) {
            if (this.need_redraw && this.dragID == -1) {
                float cacheScale = computeWorkingCacheScale();
                int cacheW = Math.max(1, Math.round(this.width_f * cacheScale));
                int cacheH = Math.max(1, Math.round(this.height_f * cacheScale));
                float effCacheScaleX = cacheW / Math.max(1.0f, this.width_f);
                float effCacheScaleY = cacheH / Math.max(1.0f, this.height_f);
                float effCacheScale = Math.min(effCacheScaleX, effCacheScaleY);
                Bitmap oldCache = this.bitmap_cache;
                this.bitmap_cache = Bitmap.createBitmap(cacheW, cacheH, Bitmap.Config.ARGB_8888);
                if (oldCache != null && oldCache != this.bitmap_cache) {
                    recycleQuietly(oldCache);
                }
                this.tmpCanvas.setBitmap(this.bitmap_cache);
                this.tmpCanvas.save();
                this.tmpCanvas.scale(effCacheScaleX, effCacheScaleY);
                this.paint.setFilterBitmap(true);
                this.paint.setDither(true);
                this.boundsToDraw = new RectF(0.0f, 0.0f, this.width_f, this.height_f);
                RectF rectF3 = this.bitmapPortion;
                this.bmpRegion = rotateRect(this.boundsToDraw, this.bitmapInRotation);
                this.absoluteRegion = absolutePortion(rectF3, this.currBitmap.getWidth(), this.currBitmap.getHeight());
                this.tmpCanvas.save();
                this.tmpCanvas.scale(this.flipHor ? -1.0f : 1.0f, this.flipVer ? -1.0f : 1.0f, this.boundsToDraw.centerX(), this.boundsToDraw.centerY());
                this.tmpCanvas.rotate(this.bitmapInRotation, this.boundsToDraw.centerX(), this.boundsToDraw.centerY());
                this.paint.setColorFilter(this.currColorFilter);
                this.tmpCanvas.drawBitmap(this.currBitmap, this.absoluteRegion, this.bmpRegion, this.paint);
                this.paint.setColorFilter(null);
                Paint paint = new Paint(1);
                paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
                if (this.circularCrop) {
                    this.tmpCanvas.drawPath(getOvalPath(rotateRect(this.boundsToDraw, this.bitmapInRotation)), paint);
                }
                if (this.bmpMasks != null) {
                    this.tmpCanvas.save();
                    this.tmpCanvas.translate(this.bmpRegion.left, this.bmpRegion.top);
                    this.tmpCanvas.scale(100.0f / rectF3.width(), 100.0f / rectF3.height());
                    this.tmpCanvas.translate((rectF3.left / 100.0f) * (-1.0f) * this.bmpRegion.width(), (rectF3.top / 100.0f) * (-1.0f) * this.bmpRegion.height());
                    Paint paint2 = new Paint(1);
                    paint2.setStyle(Paint.Style.STROKE);
                    ImageEraseView.drawMasks(this.tmpCanvas, paint2, this.bmpMasks, this.bmpRegion, null);
                    this.tmpCanvas.restore();
                }
                this.tmpCanvas.restore();
                if (this.bezierMaskEnabled) {
                    if (this.bezierMaskPath == null) {
                        recreateBezierMaskPath();
                    }
                    if (this.bezierMaskPath != null && commonFuncs.isValidRect(this.bezierMaskRect)) {
                        this.tmpCanvas.save();
                        this.tmpCanvas.scale(this.width_f / this.bezierMaskRect.width(), this.height_f / this.bezierMaskRect.height());
                        this.tmpCanvas.translate(-this.bezierMaskRect.left, -this.bezierMaskRect.top);
                        if (this.bezierMaskIn) {
                            Iterator<Path> it = this.bezierMaskPath.iterator();
                            while (it.hasNext()) {
                                this.tmpCanvas.drawPath(it.next(), paint);
                            }
                        } else {
                            this.tmpCanvas.drawPath(commonFuncs.invertPath(this.bezierMaskPath, this.bezierMaskRect.left, this.bezierMaskRect.top, this.bezierMaskRect.right, this.bezierMaskRect.bottom), paint);
                        }
                        this.tmpCanvas.restore();
                    }
                }
                try {
                    this.tmpCanvas.restore();
                } catch (IllegalStateException unused) {
                }
                if (this.renderMode) {
                    this.currBitmap = null;
                }
                // Step 1: Compute base alpha silhouette FIRST (run Erase Color before Texture)
                if (this.removeColorEnabled) {
                    MakeTransparent(this.bitmap_cache);
                }
                // Step 2: Fill Texture strictly inside the base alpha silhouette using SRC_IN
                // (never apply Erase Color to the texture photo itself)
                if (this.textureSrc.checkValid() && this.textureBmb == null) {
                    loadTexture();
                }
                if (this.textureBmb != null && this.textureSrc.checkValid()) {
                    this.tmpCanvas.setBitmap(this.bitmap_cache);
                    BitmapShader bitmapShader = new BitmapShader(this.textureBmb, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
                    Matrix matrix2 = new Matrix();
                    float width = this.width_f / this.textureBmb.getWidth();
                    float height = this.height_f / this.textureBmb.getHeight();
                    if (this.textureMaintainAspect) {
                        matrix2.preScale(width, height);
                    } else {
                        float minScale = Math.min(width, height);
                        matrix2.preScale(minScale, minScale);
                    }
                    int i4 = this.textureScale;
                    matrix2.postScale((i4 * effCacheScaleX) / 10.0f, (i4 * effCacheScaleY) / 10.0f);
                    bitmapShader.setLocalMatrix(matrix2);
                    Paint paint3 = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
                    paint3.setFilterBitmap(true);
                    paint3.setShader(bitmapShader);
                    paint3.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
                    this.tmpCanvas.drawRect(0.0f, 0.0f, this.bitmap_cache.getWidth(), this.bitmap_cache.getHeight(), paint3);
                    paint3.setXfermode(null);
                }
                if (getStrokeEnabled()) {
                    float strokeDim = Math.max(1.0f, Math.max(this.width_f + (this.strokeRadius * 2), this.height_f + (this.strokeRadius * 2)));
                    float strokeScale = this.renderMode ? getRenderScaleF() : Math.max(1.0f, Math.min(effCacheScale, MAX_EFFECT_CACHE_DIM / strokeDim));
                    Bitmap oldStroke = this.bitmap_stroke;
                    this.bitmap_stroke = updateStroke(this.bitmap_cache, strokeScale);
                    if (oldStroke != null && oldStroke != this.bitmap_stroke) {
                        recycleQuietly(oldStroke);
                    }
                }
                if (this.shadow_enabled.booleanValue()) {
                    int totalPad = this.strokeEnabled ? this.shadow_padding + this.strokeRadius : this.shadow_padding;
                    float shadowDim = Math.max(1.0f, Math.max(this.width_f + (totalPad * 2), this.height_f + (totalPad * 2)));
                    float shadowScale = this.renderMode ? getRenderScaleF() : Math.max(1.0f, Math.min(effCacheScale, MAX_EFFECT_CACHE_DIM / shadowDim));
                    Bitmap oldShadow = this.bitmap_shadow;
                    if (!getStrokeEnabled() || (bitmap = this.bitmap_stroke) == null) {
                        this.bitmap_shadow = updateShadow(this.bitmap_cache, shadowScale);
                    } else {
                        this.bitmap_shadow = updateShadow(bitmap, shadowScale);
                    }
                    if (oldShadow != null && oldShadow != this.bitmap_shadow) {
                        recycleQuietly(oldShadow);
                    }
                }
                if (this.colorOverlayEnabled) {
                    this.tmpCanvas.setBitmap(this.bitmap_cache);
                    Paint paint4 = new Paint(1);
                    Rect rect2 = new Rect(0, 0, this.bitmap_cache.getWidth(), this.bitmap_cache.getHeight());
                    int i6 = this.colorOverlayFillType;
                    if (i6 == 1) {
                        paint4.setColor(this.colorOverlayColor);
                    } else if (i6 == 2) {
                        paint4.setShader(this.colorOverlayGradient.getShader(rect2));
                    }
                    paint4.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
                    this.tmpCanvas.drawRect(rect2, paint4);
                }
                if (this.shadow_inner_enabled.booleanValue()) {
                    Bitmap oldInner = this.bitmap_inner_shadow;
                    this.bitmap_inner_shadow = updateInnerShadow(this.bitmap_cache, effCacheScale);
                    if (oldInner != null && oldInner != this.bitmap_inner_shadow) {
                        recycleQuietly(oldInner);
                    }
                }
                if (this.EmbossEnabled) {
                    Bitmap oldEmboss = this.bitmap_emboss;
                    this.bitmap_emboss = EmbossImage(this.bitmap_cache, effCacheScale, false);
                    if (oldEmboss != null && oldEmboss != this.bitmap_emboss) {
                        recycleQuietly(oldEmboss);
                    }
                }
                if (this.threeDEnabled) {
                    Bitmap old3d = this.bitmap_3d_cache;
                    this.bitmap_3d_cache = EmbossImage(this.bitmap_cache, effCacheScale, true);
                    if (old3d != null && old3d != this.bitmap_3d_cache) {
                        recycleQuietly(old3d);
                    }
                }
                this.need_redraw = false;
                if (!this.renderMode) {
                    updateThumbnailFromCache();
                }
            }
            if (!this.hidden && validImage(this.bitmap_cache)) {
                this.paint.setFilterBitmap(true);
                this.paint.setDither(true);
                if (!this.suppressShadowForClip && this.shadow_enabled.booleanValue() && (i3 = this.dragID) != 0 && i3 != 3 && i3 != 2 && validImage(this.bitmap_shadow)) {
                    Paint paint5 = new Paint();
                    paint5.setColorFilter(new PorterDuffColorFilter(solidColor(this.shadow_color), PorterDuff.Mode.SRC_ATOP));
                    paint5.setAlpha(Color.alpha(this.shadow_color));
                    if (isShapeOpacityShadowInclude()) {
                        applyAlphaToPaint(paint5);
                    }
                    paint5.setFilterBitmap(true);
                    paint5.setDither(true);
                    paint5.setAntiAlias(true);
                    if (this.threeDEnabled) {
                        canvas.restore();
                        canvas.save();
                        int i7 = this.threeDViewType;
                        if (i7 == 1) {
                            applyCamera(canvas, camera2);
                        } else if (i7 == 3) {
                            PointF pointF = new PointF(((float) Math.cos(Math.toRadians(this.threeDObliqueAngle))) * f3, ((float) Math.sin(Math.toRadians(this.threeDObliqueAngle))) * (-1.0f) * f3);
                            canvas.translate(pointF.x, pointF.y);
                        }
                    }
                    canvas.save();
                    canvas.translate(this.shadow_dx, this.shadow_dy);
                    int i8 = this.strokeEnabled ? this.shadow_padding + this.strokeRadius : this.shadow_padding;
                    Bitmap bitmap2 = this.bitmap_shadow;
                    float f5 = -i8;
                    float f6 = i8;
                    canvas.drawBitmap(bitmap2, new Rect(0, 0, bitmap2.getWidth(), this.bitmap_shadow.getHeight()), new RectF(f5, f5, this.width_f + f6, this.height_f + f6), paint5);
                    canvas.restore();
                    if (this.threeDEnabled) {
                        canvas.restore();
                        canvas.save();
                        applyCamera(canvas, camera);
                    }
                }
                if (this.shadowOnlyForClip) {
                    canvas.restore();
                    canvas.restore();
                    return;
                }
                if (this.threeDEnabled) {
                    Paint paint6 = new Paint();
                    paint6.setAntiAlias(true);
                    paint6.setDither(true);
                    paint6.setFilterBitmap(true);
                    int iArgb = Color.argb((int) ((this.threeDDepthDarken / 100.0f) * 220.0f), 0, 0, 0);
                    applyAlphaToPaint(paint6);
                    paint6.setColorFilter(new PorterDuffColorFilter(iArgb, PorterDuff.Mode.SRC_ATOP));
                    float fMax = 1.0f / Math.max(this.threeDQuality, 1);
                    int iCeil = (int) Math.ceil(f3 / fMax);
                    Rect rect3 = new Rect(0, 0, this.bitmap_3d_cache.getWidth(), this.bitmap_3d_cache.getHeight());
                    RectF rectF4 = new RectF(0.0f, 0.0f, this.width_f, this.height_f);
                    Paint paint7 = new Paint();
                    paint7.setAlpha(Color.alpha(this.strokeColor));
                    applyAlphaToPaint(paint7);
                    paint7.setFilterBitmap(true);
                    paint7.setDither(true);
                    paint7.setAntiAlias(true);
                    if (this.strokeEnabled) {
                        Rect rect4 = new Rect(new Rect(0, 0, this.bitmap_stroke.getWidth(), this.bitmap_stroke.getHeight()));
                        int i9 = this.strokeRadius;
                        rectF = new RectF(-i9, -i9, this.width_f + i9, this.height_f + i9);
                        rect = rect4;
                    } else {
                        rect = null;
                        rectF = null;
                    }
                    int i10 = this.threeDViewType;
                    if (i10 == 1) {
                        canvas.restore();
                        for (int i11 = 0; i11 < iCeil; i11++) {
                            canvas.save();
                            camera2.translate(0.0f, 0.0f, fMax * (-1.0f));
                            applyCamera(canvas, camera2);
                            if (this.strokeEnabled && this.threeDStokeInclude && rectF != null) {
                                canvas.drawBitmap(this.bitmap_stroke, rect, rectF, paint7);
                            }
                            canvas.drawBitmap(this.bitmap_3d_cache, rect3, rectF4, paint6);
                            canvas.restore();
                        }
                        canvas.save();
                        applyCamera(canvas, camera);
                    } else if (i10 == 3) {
                        canvas.save();
                        PointF pointF2 = new PointF(((float) Math.cos(Math.toRadians(this.threeDObliqueAngle))) * f3, ((float) Math.sin(Math.toRadians(this.threeDObliqueAngle))) * (-1.0f) * f3);
                        PointF pointFInvertVector = invertVector(divideVector(pointF2, iCeil));
                        canvas.translate(pointF2.x, pointF2.y);
                        for (int i12 = 0; i12 < iCeil; i12++) {
                            canvas.translate(pointFInvertVector.x, pointFInvertVector.y);
                            if (this.strokeEnabled && this.threeDStokeInclude && rectF != null) {
                                canvas.drawBitmap(this.bitmap_stroke, rect, rectF, paint7);
                            }
                            canvas.drawBitmap(this.bitmap_3d_cache, rect3, rectF4, paint6);
                        }
                        canvas.restore();
                    }
                } else {
                    rectF2 = rectF2;
                }
                if (this.strokeEnabled && (i2 = this.dragID) != 0 && i2 != 3 && i2 != 2) {
                    Paint paint8 = new Paint();
                    if (this.shapeOpacity == 100) {
                        paint8.setAlpha(Color.alpha(this.strokeColor));
                    } else {
                        applyAlphaToPaint(paint8);
                    }
                    paint8.setFilterBitmap(true);
                    paint8.setDither(true);
                    paint8.setAntiAlias(true);
                    Bitmap bitmap3 = this.bitmap_stroke;
                    int i13 = this.strokeRadius;
                    canvas.drawBitmap(bitmap3, (Rect) null, new RectF(-i13, -i13, this.width_f + i13, this.height_f + i13), paint8);
                }
                canvas.setDrawFilter(new PaintFlagsDrawFilter(0, Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG));
                Paint paint9 = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG | Paint.DITHER_FLAG);
                paint9.setFilterBitmap(true);
                paint9.setDither(true);
                paint9.setAntiAlias(true);
                applyAlphaToPaint(paint9);
                RectF rectF5 = rectF2;
                canvas.drawBitmap(getBitmapToDraw(), (Rect) null, rectF5, paint9);
                if (this.shadow_inner_enabled.booleanValue() && (i = this.dragID) != 0 && i != 3 && i != 2) {
                    Paint paint10 = new Paint();
                    paint10.setColorFilter(new PorterDuffColorFilter(solidColor(this.shadow_inner_color), PorterDuff.Mode.SRC_ATOP));
                    paint10.setAlpha(Color.alpha(this.shadow_inner_color));
                    applyAlphaToPaint(paint10);
                    paint10.setFilterBitmap(true);
                    paint10.setDither(true);
                    paint10.setAntiAlias(true);
                    canvas.drawBitmap(this.bitmap_inner_shadow, (Rect) null, rectF5, paint10);
                }
            }
        } else if (!this.hidden && !this.shadowOnlyForClip) {
            Paint paint11 = new Paint(1);
            paint11.setColor(Color.parseColor("#f44336"));
            canvas.drawRect(rectF2, paint11);
            paint11.setColor(-1);
            paint11.setStrokeWidth(3.0f);
            float f7 = this.width_f;
            float f8 = this.height_f;
            canvas.drawLine(f7 * 0.3f, f8 * 0.3f, f7 * 0.7f, f8 * 0.7f, paint11);
            float f9 = this.width_f;
            float f10 = this.height_f;
            canvas.drawLine(f9 * 0.3f, f10 * 0.7f, f9 * 0.7f, f10 * 0.3f, paint11);
        }
        canvas.restore();
        canvas.restore();
        if (this.shadowOnlyForClip || this.suppressSelectionOverlay || !this.isSelected || this.renderMode || this.hidden) {
            return;
        }
        canvas.drawRect(0.0f, 0.0f, this.width_f, this.height_f, this.paintSelectedBorder);
        canvas.drawRect(0.0f, 0.0f, this.width_f, this.height_f, this.paintSelected);
        drawHandles(canvas);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        int measuredW = (int) Math.max(this.min_width, this.width_f);
        int measuredH = (int) Math.max(this.min_height, this.height_f);
        setMeasuredDimension(measuredW, measuredH);
        setPivotX(measuredW * 0.5f);
        setPivotY(measuredH * 0.5f);
    }

    @Override // android.view.View
    public void postInvalidate() {
        if (this.frozen) {
            return;
        }
        super.postInvalidate();
    }

    @Override // android.view.View
    public void postInvalidate(int i, int i2, int i3, int i4) {
        if (!this.frozen) {
            super.postInvalidate(i, i2, i3, i4);
        }
    }

    public void rearrange(int i, int i2, int i3, int i4) {
        if (i2 != 0 && i != 0 && i3 != 0 && i4 != 0) {
            float x = getX() / i3;
            float y = getY() / i4;
            setX(x * i);
            setY(y * i2);
        }
    }

    public void relativeScale(float f) {
        setDims(this.width_f * f, this.height_f * f);
    }

    public void removeTexture() {
        this.textureBmb = null;
        this.textureSrc = new ImageSource();
        fullRedraw();
    }

    @Override // android.view.View
    public void requestLayout() {
        if (this.frozen) {
            return;
        }
        super.requestLayout();
    }

    public void resetCropPortion() {
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
    }

    public void restorePerspectivePoints() {
        this.perspectivePoint1.set(0.0f, 0.0f);
        this.perspectivePoint2.set(1.0f, 0.0f);
        this.perspectivePoint3.set(1.0f, 1.0f);
        this.perspectivePoint4.set(0.0f, 1.0f);
        invalidate();
    }

    public void restoreRotations() {
        this.tempDisable3DRots = false;
        this.tempDisablePerspective = false;
        if (this.tempDisableRot) {
            this.tempDisableRot = false;
            rotateShape(this.angle);
        }
        invalidate();
    }

    public void rotate3d(int i, int i2) {
        this.RotationX = i;
        this.RotationY = i2;
        fullRedraw();
    }

    RectF rotateRect(RectF rectF, int i) {
        RectF rectF2 = new RectF(rectF);
        Matrix matrix = new Matrix();
        matrix.setRotate(i, rectF.centerX(), rectF.centerY());
        matrix.mapRect(rectF2);
        return rectF2;
    }

    public void rotateShape(int i) {
        rotateShape(i, false);
    }

    public Bundle saveToBundle() {
        Bundle bundle = new Bundle();
        bundle.putString(appStateConstants.SHAPE_REFERENCE, this.reference);
        bundle.putString(appStateConstants.SHAPE_ROTATION, String.valueOf(this.angle));
        bundle.putInt("shapeX", (int) getX());
        bundle.putInt("shapeY", (int) getY());
        bundle.putString(appStateConstants.SHAPE_WIDTH, String.valueOf(this.width_f));
        bundle.putString(appStateConstants.SHAPE_HEIGHT, String.valueOf(this.height_f));
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        bundle.putInt(appStateConstants.SHAPE_IMAGE_SHAPE_TYPE, this.shapeType);
        bundle.putBoolean(appStateConstants.OBJECT_HIDDEN, this.hidden && !this.tmpHidden);
        bundle.putBoolean(appStateConstants.OBJECT_LOCKED, this.locked);
        bundle.putBoolean(appStateConstants.OBJECT_CLIPPED, this.isClipped);
        if (this.groupId != null && !this.groupId.isEmpty()) {
            bundle.putString(appStateConstants.OBJECT_GROUP_ID, this.groupId);
        }
        bundle.putBoolean(appStateConstants.SHAPE_IMAGE_SRC_V2, true);
        bundle.putBundle(appStateConstants.SHAPE_IMAGE_SRC, this.imgSource.toBundle());
        bundle.putBundle(appStateConstants.SHAPE_IMAGE_CROP_INFO, CropInfo.makeBundle(getBitmapPortion(false), getBitmapInRotation(), isBitmapCircularCrop(), this.flipHor, this.flipVer));
        bundle.putInt(appStateConstants.SHAPE_SHADOW_COLOR, this.shadow_color);
        bundle.putString(appStateConstants.SHAPE_SHADOW_RADIUS, String.valueOf(this.shadow_radius));
        bundle.putInt(appStateConstants.SHAPE_SHADOW_DX, this.shadow_dx);
        bundle.putInt(appStateConstants.SHAPE_SHADOW_DY, this.shadow_dy);
        bundle.putBoolean(appStateConstants.SHAPE_SHADOW_ENABLED, this.shadow_enabled.booleanValue());
        bundle.putInt(appStateConstants.SHAPE_INNER_COLOR, this.shadow_inner_color);
        bundle.putInt(appStateConstants.SHAPE_INNER_RADIUS, this.shadow_inner_radius);
        bundle.putInt(appStateConstants.SHAPE_INNER_DX, this.shadow_inner_dx);
        bundle.putInt(appStateConstants.SHAPE_INNER_DY, this.shadow_inner_dy);
        bundle.putBoolean(appStateConstants.SHAPE_INNER_ENABLED, this.shadow_inner_enabled.booleanValue());
        bundle.putBoolean(appStateConstants.SHAPE_EMBOSS_ENABLED, isEmbossEnabled());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_INTENSITY, getEmbossIntensity());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_AMBIENT, getEmbossAmbient());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_HARDNESS, getEmbossHardness());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_BEVEL, getEmbossBevel());
        bundle.putBoolean(appStateConstants.SHAPE_STROKE_ENABLED, this.strokeEnabled);
        bundle.putInt(appStateConstants.SHAPE_STROKE_WIDTH, this.strokeRadius);
        bundle.putInt(appStateConstants.SHAPE_STROKE_COLOR, this.strokeColor);
        bundle.putBoolean(appStateConstants.SHAPE_COLOR_OVERLAY_ENABLED, this.colorOverlayEnabled);
        bundle.putInt(appStateConstants.SHAPE_COLOR_OVERLAY_COLOR, this.colorOverlayColor);
        bundle.putInt(appStateConstants.SHAPE_COLOR_OVERLAY_FILL_TYPE, this.colorOverlayFillType);
        bundle.putString(appStateConstants.SHAPE_COLOR_OVERLAY_GRADIENT, this.colorOverlayGradient.convertToStringV2());
        bundle.putInt(appStateConstants.SHAPE_ROTATION_X, this.RotationX);
        bundle.putInt(appStateConstants.SHAPE_ROTATION_Y, this.RotationY);
        bundle.putBoolean(appStateConstants.SHAPE_REMOVE_COLOR_ENABLED, isRemoveColorEnabled());
        ArrayList<String> arrayList = new ArrayList<>();
        for (ColorTolerance colorTolerance : this.removeColorColors) {
            arrayList.add(String.valueOf(colorTolerance.c));
            arrayList.add(String.valueOf(colorTolerance.t));
        }
        bundle.putStringArrayList(appStateConstants.SHAPE_REMOVE_COLOR_CT, arrayList);
        bundle.putInt(appStateConstants.SHAPE_REMOVE_COLOR_BLUR, getRemoveColorBlur());
        bundle.putInt(appStateConstants.SHAPE_OPACITY, getShapeOpacity());
        bundle.putBoolean(appStateConstants.SHAPE_OPACITY_SHADOW_INCLUDE, isShapeOpacityShadowInclude());
        bundle.putBoolean(appStateConstants.SHAPE_PERSPECTIVE_ENABLED, isPerspectiveEnabled());
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f));
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_ENABLED, isThreeDEnabled());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_VIEW_TYPE, getThreeDViewType());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH, getThreeDDepth());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill());
        bundle.putString(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_V2, getThreeDDepthGradientFill().convertToStringV2());
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken());
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_OBLIQUE_ANGLE, getThreeDObliqueAngle());
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness());
        bundle.putBoolean(appStateConstants.SHAPE_BEZIER_MASK_ENABLED, this.bezierMaskEnabled);
        if (this.bezierMaskEnabled && this.bezierMaskBundle != null) {
            bundle.putBoolean(appStateConstants.SHAPE_BEZIER_MASK_IN, this.bezierMaskIn);
            bundle.putBundle(appStateConstants.SHAPE_BEZIER_MASK_DATA, this.bezierMaskBundle);
        }
        BmpPathMasks bmpPathMasks = this.bmpMasks;
        if (bmpPathMasks != null) {
            bundle.putBundle(appStateConstants.SHAPE_BMP_ERASER_MASK, bmpPathMasks.toBundle());
        }
        Bundle bundle2 = this.bezierShapeBundle;
        if (bundle2 != null) {
            bundle.putBundle(appStateConstants.SHAPE_BEZIER_DATA, bundle2);
        }
        Bundle bundle3 = this.arrowDataBundle;
        if (bundle3 != null) {
            bundle.putBundle(appStateConstants.SHAPE_ARROW_DATA, bundle3);
        }
        Bundle bundle4 = this.shapeDataBundle;
        if (bundle4 != null) {
            bundle.putBundle(appStateConstants.SHAPE_SHAPE_DATA, bundle4);
        }
        bundle.putBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_SRC, this.textureSrc.toBundle());
        RectF rectF = this.texturePortion;
        int i = this.textureInRot;
        boolean z = this.textureFlipH;
        bundle.putBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_CROP_INFO, CropInfo.makeBundle(rectF, i, false, z, z));
        bundle.putBoolean(appStateConstants.SHAPE_TEXTURE_MAINTAIN_ASPECT, isTextureMaintainAspect());
        bundle.putInt(appStateConstants.SHAPE_TEXTURE_SCALE, getTextureScale());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_HUE, getHue());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_SATURATION, getSaturation());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_BRIGHTNESS, getBrightness());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_CONTRAST, getContrast());
        return bundle;
    }

    Bitmap screenBlend(Bitmap bitmap, Bitmap bitmap2) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        int[] iArr = new int[width * height];
        for (int i = 0; i < height; i++) {
            for (int i2 = 0; i2 < width; i2++) {
                int pixel = bitmap.getPixel(i2, i);
                int pixel2 = bitmap2.getPixel(i2, i);
                iArr[(i * width) + i2] = Color.argb(Color.alpha(pixel2), 255 - (((255 - Color.red(pixel)) * (255 - Color.red(pixel2))) / 255), 255 - (((255 - Color.green(pixel)) * (255 - Color.green(pixel2))) / 255), 255 - (((255 - Color.blue(pixel)) * (255 - Color.blue(pixel2))) / 255));
            }
        }
        bitmapCreateBitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return bitmapCreateBitmap;
    }

    public void selectMe() {
        OnSelectEventListener_shape onSelectEventListener_shape = this.SelectListener;
        if (onSelectEventListener_shape == null || this.isSelected) {
            return;
        }
        onSelectEventListener_shape.onEvent_SelectShape(this.assigned_id_shape);
    }

    public void set3dDepth(int i, int i2, int i3, boolean z) {
        this.threeDDepth = i;
        this.threeDDepthDarken = i2;
        this.threeDQuality = i3;
        this.threeDStokeInclude = z;
        fullRedraw();
    }

    public void set3dDepthColor(int i, int i2, GradientMaker.GradientFill gradientFill, boolean z) {
        this.threeDDepthFillType = i;
        this.threeDDepthColorFill = i2;
        this.threeDDepthGradientFill = gradientFill;
        this.threeDDepthColorAutomatic = z;
        fullRedraw();
    }

    public void set3dEnabled(boolean z) {
        this.threeDEnabled = z;
        fullRedraw();
    }

    public void set3dLighting(boolean z, int i, int i2, int i3, int i4) {
        this.threeDLightingEnabled = z;
        this.EmbossLightAngle = i;
        this.threeDLightingIntensity = i2;
        this.threeDLightingShadow = i3;
        this.threeDLightingSpecularHardness = i4;
        fullRedraw();
    }

    public void set3dObliqueAngle(int i) {
        this.threeDObliqueAngle = i;
        fullRedraw();
    }

    public void set3dViewType(int i) {
        this.threeDViewType = i;
        fullRedraw();
    }

    public void setArrowData(Bundle bundle) {
        this.arrowDataBundle = bundle;
    }

    public void setBezierMaskBundle(Bundle bundle) {
        this.bezierMaskBundle = bundle;
    }

    public void setBezierMaskEnabled(boolean z) {
        if (this.bezierMaskEnabled != z) {
            this.bezierMaskEnabled = z;
            fullRedraw();
        }
    }

    public void setBezierMaskIn(boolean z) {
        if (this.bezierMaskIn != z) {
            this.bezierMaskIn = z;
            fullRedraw();
        }
    }

    public void setBezierMaskPath(ArrayList<Path> arrayList) {
        this.bezierMaskPath = arrayList;
        this.bezierMaskRect.set(getX(), getY(), getX() + this.width_f, getY() + this.height_f);
        fullRedraw();
    }

    public void setBezierShapeData(Bundle bundle) {
        this.bezierShapeBundle = bundle;
    }

    public void setBmpPathMasks(BmpPathMasks bmpPathMasks) {
        if (bmpPathMasks == null || bmpPathMasks.isEmpty()) {
            bmpPathMasks = null;
        }
        this.bmpMasks = bmpPathMasks;
        fullRedraw();
    }

    public void setColorOverlay(boolean z, int i, int i2, GradientMaker.GradientFill gradientFill) {
        this.colorOverlayEnabled = z;
        this.colorOverlayColor = i2;
        this.colorOverlayFillType = i;
        this.colorOverlayGradient = gradientFill;
        fullRedraw();
    }

    public void setColorOverlayEnabled(boolean z) {
        this.colorOverlayEnabled = z;
        fullRedraw();
    }

    public void setCrop(RectF rectF, int i, boolean z, boolean z2, boolean z3) {
        int[] currBitmapDimensions = getCurrBitmapDimensions();
        Rect rectAbsolutePortion = absolutePortion(rectF, currBitmapDimensions[0], currBitmapDimensions[1]);
        boolean z4 = (i / 90) % 2 != 0;
        boolean z5 = (this.bitmapInRotation / 90) % 2 != 0;
        float f = !z5 ? this.width_f : this.height_f;
        float f2 = z5 ? this.width_f : this.height_f;
        float fWidth = rectAbsolutePortion.width();
        float fHeight = rectAbsolutePortion.height();
        float fMin = Math.min(f / fWidth, f2 / fHeight);
        this.width_f = Math.max(!z4 ? fWidth * fMin : fHeight * fMin, this.min_width);
        this.height_f = Math.max(z4 ? fWidth * fMin : fHeight * fMin, this.min_height);
        this.bitmapPortion = rectF;
        this.circularCrop = z;
        this.bitmapInRotation = i;
        this.flipHor = z2;
        this.flipVer = z3;
        fullRedraw();
        requestLayout();
    }

    public void setDims(float f, float f2) {
        if (this.width_f == f && this.height_f == f2) {
            return;
        }
        this.width_f = Math.max(this.min_width, f);
        this.height_f = Math.max(this.min_height, f2);
        requestLayout();
        fullRedraw();
    }

    public void setEffects(int i, int i2, int i3, int i4) {
        this.brightness = i3;
        this.contrast = i4;
        this.saturation = i2;
        this.hue = i;
        applyEffects();
    }

    public void setEmboss(boolean z, int i, int i2, int i3, int i4, int i5) {
        this.EmbossEnabled = z;
        this.EmbossLightAngle = i;
        this.EmbossIntensity = i2;
        this.EmbossAmbient = i3;
        this.EmbossHardness = i4;
        this.EmbossBevel = i5;
        fullRedraw();
    }

    public void setFlipHor(boolean z) {
        this.flipHor = z;
        fullRedraw();
    }

    public void setFlipVer(boolean z) {
        this.flipVer = z;
        fullRedraw();
    }

    public void setHidden(boolean z) {
        boolean z2 = this.hidden;
        this.hidden = z;
        if (z2 != this.hidden) {
            invalidate();
            if (getParent() instanceof View) {
                ((View) getParent()).invalidate();
            }
        }
    }

    public void setInnerShadow(boolean z, int i, int i2, int i3, int i4) {
        this.shadow_inner_enabled = Boolean.valueOf(z);
        if (z) {
            this.shadow_inner_radius = i;
            this.shadow_inner_color = i4;
            this.shadow_inner_dx = i2;
            this.shadow_inner_dy = i3;
        }
        fullRedraw();
    }

    public void setLayersListener(OnShapeNotifyLayers onShapeNotifyLayers) {
        this.layersListener = onShapeNotifyLayers;
    }

    public void setLocked(boolean z) {
        boolean z2 = this.hidden;
        this.locked = z;
        if (z2 != this.locked) {
            invalidate();
        }
    }

    void setNewImgCropFromBundle(Bundle bundle) {
        CropInfo cropInfo = new CropInfo(bundle);
        this.bitmapPortion = cropInfo.getPortion();
        this.bitmapInRotation = cropInfo.getRot();
        this.circularCrop = cropInfo.isCircular();
        this.flipHor = cropInfo.isFlipH();
        this.flipVer = cropInfo.isFlipV();
        this.need_redraw = true;
    }

    @Deprecated
    void setNewImgSrc(int i, String str, int i2) {
        if (str == null || str.isEmpty()) {
            setNewImgSrc(new ImageSource(), this.shapeType);
        } else if (i == 1) {
            setNewImgSrc(new ImageSource(str, true), i2);
        } else if (i == 2) {
            setNewImgSrc(new ImageSource(str), i2);
        }
    }

    void setNewImgSrc(ImageSource imageSource, int i) {
        ImageSource imageSourceCopy = this.imgSource.copy();
        this.bmpMasks = null;
        this.imgSource = imageSource;
        this.shapeType = i;
        if (!commonFuncs.compareStrings(imageSourceCopy.getPath(), imageSource.getPath()) || imageSourceCopy.isAssetFolder() != imageSource.isAssetFolder()) {
            this.currBitmap = null;
        }
        this.need_redraw = true;
    }

    public void setNewTextureSrc(ImageSource imageSource, int i, RectF rectF, boolean z, boolean z2) {
        this.textureSrc = imageSource;
        this.textureInRot = i;
        this.texturePortion = rectF;
        this.textureFlipH = z;
        this.textureFlipV = z2;
        this.textureScale = 10;
        this.textureMaintainAspect = false;
        this.textureBmb = null;
        fullRedraw();
    }

    public void setPerspectiveEnabled(boolean z) {
        this.perspectiveEnabled = z;
        invalidate();
    }

    public void setPerspectivePoints(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4) {
        this.perspectivePoint1.set(pointF.x, pointF.y);
        this.perspectivePoint2.set(pointF2.x, pointF2.y);
        this.perspectivePoint3.set(pointF3.x, pointF3.y);
        this.perspectivePoint4.set(pointF4.x, pointF4.y);
        invalidate();
    }

    public void setRemoveColorBlur(int i) {
        this.removeColorBlur = i;
        if (this.removeColorEnabled) {
            fullRedraw();
        }
    }

    public void setRemoveColorEnabled(boolean z) {
        this.removeColorEnabled = z;
        fullRedraw();
    }

    public void setRemoveColorOptions(boolean z, int i, ArrayList<ColorTolerance> arrayList) {
        this.removeColorEnabled = z;
        this.removeColorBlur = i;
        this.removeColorColors = arrayList;
        fullRedraw();
    }

    public void setRemoveColorOptionsPacked(boolean z, int i, ArrayList<String> arrayList) {
        this.removeColorEnabled = z;
        this.removeColorBlur = i;
        this.removeColorColors.clear();
        int i2 = 0;
        while (arrayList != null) {
            int i3 = i2 + 1;
            try {
                if (i3 >= arrayList.size()) {
                    break;
                }
                this.removeColorColors.add(new ColorTolerance(Integer.parseInt(arrayList.get(i2)), Integer.parseInt(arrayList.get(i3))));
                i2 += 2;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        if (this.removeColorColors.isEmpty()) {
            this.removeColorColors.add(new ColorTolerance(-1, 100));
        }
        fullRedraw();
    }

    public void setRenderMode(boolean z, float f) {
        this.renderMode = z;
        this.renderScaleF = f;
        unloadBitmaps();
        this.need_redraw = true;
    }

    public void setShadow(boolean z, float f, int i, int i2, int i3) {
        this.shadow_enabled = Boolean.valueOf(z);
        if (z) {
            this.shadow_radius = f;
            this.shadow_color = i3;
            this.shadow_dx = i;
            this.shadow_dy = i2;
            this.shadow_padding = (int) Math.ceil(f);
        }
        fullRedraw();
    }

    public void setShapeData(Bundle bundle) {
        this.shapeDataBundle = bundle;
    }

    public void setShapeOpacity(int i) {
        this.shapeOpacity = i;
        invalidate();
    }

    public void setShapeOpacityShadowInclude(boolean z) {
        this.shapeOpacityShadowInclude = z;
        invalidate();
    }

    public void setShapeType(int i) {
        this.shapeType = i;
    }

    public void setStroke(boolean z, int i, int i2) {
        this.strokeEnabled = z;
        this.strokeRadius = i;
        this.strokeColor = i2;
        fullRedraw();
    }

    public void setTextureMaintainAspect(boolean z) {
        this.textureMaintainAspect = z;
        fullRedraw();
    }

    public void setTextureScale(int i) {
        this.textureScale = i;
        fullRedraw();
    }

    public void setTouchEventListener(OnSelectEventListener_shape onSelectEventListener_shape) {
        this.SelectListener = onSelectEventListener_shape;
    }

    int solidColor(int i) {
        return Color.argb(255, Color.red(i), Color.green(i), Color.blue(i));
    }

    public void tempDisableRotations(boolean z, boolean z2, boolean z3) {
        this.tempDisablePerspective = z3;
        this.tempDisableRot = z;
        this.tempDisable3DRots = z2;
        if (this.tempDisableRot) {
            rotateShape(this.angle);
        }
        invalidate();
    }

    public void toggleSelect(boolean z) {
        if (this.isSelected != z) {
            this.isSelected = z;
            OnShapeNotifyLayers onShapeNotifyLayers = this.layersListener;
            if (onShapeNotifyLayers != null) {
                onShapeNotifyLayers.selectionChanged(this.isSelected);
            }
            requestLayout();
            invalidate();
        }
    }

    public void unhideTemp() {
        if (this.tmpHidden) {
            setHidden(false);
            this.tmpHidden = false;
        }
    }

    void unloadBitmaps() {
        this.textureBmb = null;
        recycleQuietly(this.bitmap_cache);
        this.bitmap_cache = null;
        recycleQuietly(this.bitmap_shadow);
        this.bitmap_shadow = null;
        recycleQuietly(this.bitmap_inner_shadow);
        this.bitmap_inner_shadow = null;
        recycleQuietly(this.bitmap_emboss);
        this.bitmap_emboss = null;
        recycleQuietly(this.bitmap_stroke);
        this.bitmap_stroke = null;
        recycleQuietly(this.bitmap_3d_cache);
        this.bitmap_3d_cache = null;
        this.currBitmap = null;
        this.need_redraw = true;
    }

    public Bitmap updateInnerShadow(Bitmap bitmap, float f) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Bitmap bitmapCreateBitmap2 = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Bitmap bitmapExtractAlpha = bitmap.extractAlpha();
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint();
        paint.setDither(true);
        paint.setAntiAlias(true);
        paint.setFilterBitmap(true);
        float fMax = Math.min(100.0f, Math.max(0.1f, this.shadow_inner_radius * f));
        canvas.drawColor(ViewCompat.MEASURED_STATE_MASK);
        paint.setMaskFilter(new BlurMaskFilter(fMax, BlurMaskFilter.Blur.NORMAL));
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_OUT));
        canvas.translate(this.shadow_inner_dx * f, this.shadow_inner_dy * f);
        canvas.drawBitmap(bitmapExtractAlpha, new Rect(0, 0, bitmapExtractAlpha.getWidth(), bitmapExtractAlpha.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint);
        paint.setMaskFilter(null);
        Canvas canvas2 = new Canvas(bitmapCreateBitmap2);
        paint.setAlpha(Color.alpha(this.shadow_inner_color));
        canvas2.drawBitmap(bitmapExtractAlpha, new Rect(0, 0, bitmapExtractAlpha.getWidth(), bitmapExtractAlpha.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        canvas2.drawBitmap(bitmapCreateBitmap, new Rect(0, 0, bitmapCreateBitmap.getWidth(), bitmapCreateBitmap.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint);
        recycleQuietly(bitmapExtractAlpha);
        recycleQuietly(bitmapCreateBitmap);
        return bitmapCreateBitmap2;
    }

    public Bitmap updateShadow(Bitmap bitmap, float f) {
        float f2 = (this.strokeEnabled ? this.shadow_padding + this.strokeRadius : this.shadow_padding) * 2;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(Math.max(1, (int) ((this.width_f + f2) * f)), Math.max(1, (int) ((this.height_f + f2) * f)), Bitmap.Config.ARGB_8888);
        Bitmap bitmapExtractAlpha = bitmap.extractAlpha();
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.save();
        int i = this.shadow_padding;
        canvas.translate(i * f, i * f);
        Paint paint = new Paint();
        paint.setDither(true);
        paint.setAntiAlias(true);
        paint.setFilterBitmap(true);
        paint.setMaskFilter(new BlurMaskFilter(Math.min(100.0f, Math.max(0.1f, this.shadow_radius * f)), BlurMaskFilter.Blur.NORMAL));
        float srcLogicalW = this.strokeEnabled ? this.width_f + (this.strokeRadius * 2) : this.width_f;
        float srcLogicalH = this.strokeEnabled ? this.height_f + (this.strokeRadius * 2) : this.height_f;
        canvas.drawBitmap(bitmapExtractAlpha, new Rect(0, 0, bitmapExtractAlpha.getWidth(), bitmapExtractAlpha.getHeight()), new RectF(0.0f, 0.0f, srcLogicalW * f, srcLogicalH * f), paint);
        recycleQuietly(bitmapExtractAlpha);
        return bitmapCreateBitmap;
    }

    public Bitmap updateStroke(Bitmap bitmap, float f) {
        float f2 = this.width_f;
        int i = this.strokeRadius;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(Math.max(1, (int) ((f2 + (i * 2)) * f)), Math.max(1, (int) ((this.height_f + (i * 2)) * f)), Bitmap.Config.ARGB_8888);
        Bitmap bitmapExtractAlpha = bitmap.extractAlpha();
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.save();
        Paint paint = new Paint();
        paint.setDither(true);
        paint.setAntiAlias(true);
        paint.setFilterBitmap(true);
        int i2 = this.strokeRadius;
        canvas.translate(i2 * f, i2 * f);
        int i3 = 0;
        canvas.drawBitmap(bitmapExtractAlpha, new Rect(0, 0, bitmapExtractAlpha.getWidth(), bitmapExtractAlpha.getHeight()), new RectF(0.0f, 0.0f, this.width_f * f, this.height_f * f), paint);
        recycleQuietly(bitmapExtractAlpha);
        int width = bitmapCreateBitmap.getWidth();
        int height = bitmapCreateBitmap.getHeight();
        int[] iArr = new int[width * height];
        bitmapCreateBitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int iMax = (int) Math.max(1.0f, this.strokeRadius * Math.min(f, f));
        for (int i4 = 0; i4 < height; i4++) {
            for (int i5 = 0; i5 < width; i5++) {
                int i6 = (i4 * width) + i5;
                int iAlpha = Color.alpha(iArr[i6]);
                int iMin = Math.min(i4 + iMax, height - 1);
                int iMax2 = iAlpha;
                for (int iMax3 = Math.max(i4 - iMax, 0); iMax3 <= iMin; iMax3++) {
                    iMax2 = Math.max(iMax2, Color.alpha(iArr[(iMax3 * width) + i5]));
                    if (iMax2 == 255) {
                        break;
                    }
                }
                iArr[i6] = Color.argb(iAlpha, iMax2, 255, 255);
            }
        }
        int i7 = 0;
        while (i7 < height) {
            int i8 = 0;
            while (i8 < width) {
                int i9 = i7 * width;
                int i10 = i9 + i8;
                int iRed = Color.red(iArr[i10]);
                int iMin2 = Math.min(i8 + iMax, width - 1);
                int iMax4 = iRed;
                for (int iMax5 = Math.max(i8 - iMax, i3); iMax5 <= iMin2; iMax5++) {
                    iMax4 = Math.max(iMax4, Color.red(iArr[i9 + iMax5]));
                    if (iMax4 == 255) {
                        break;
                    }
                }
                iArr[i10] = Color.argb(255, iRed, iMax4, 255);
                i8++;
                i3 = 0;
            }
            i7++;
            i3 = 0;
        }
        int iRed2 = Color.red(this.strokeColor);
        int iGreen = Color.green(this.strokeColor);
        int iBlue = Color.blue(this.strokeColor);
        for (int i11 = 0; i11 < height; i11++) {
            for (int i12 = 0; i12 < width; i12++) {
                int i13 = (i11 * width) + i12;
                iArr[i13] = Color.argb(Color.green(iArr[i13]), iRed2, iGreen, iBlue);
            }
        }
        bitmapCreateBitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return bitmapCreateBitmap;
    }

    boolean validImage(Bitmap bitmap) {
        return bitmap != null && !bitmap.isRecycled() && bitmap.getWidth() > 0 && bitmap.getHeight() > 0;
    }

    public void visibilityCheck() {
        if (isNotVisible()) {
            makeMeVisible();
        }
    }
}
