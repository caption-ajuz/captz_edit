package com.imaginstudio.imagetools.pixellab.TextObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.EmbossMaskFilter;
import android.graphics.LinearGradient;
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
import android.graphics.Typeface;
import android.os.Build;
import android.os.Bundle;
import android.support.v4.view.ViewCompat;
import android.text.TextPaint;
import android.view.ViewGroup;
import com.imaginstudio.imagetools.pixellab.AbstractComponent;
import com.imaginstudio.imagetools.pixellab.CustomMotionEvent;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.Image.CropInfo;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer;
import com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.functions.interval;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.font.customTypeface;
import com.imaginstudio.imagetools.pixellab.textContainer;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class TextComponent extends AbstractComponent {
    public static final int FILL_TYPE_COLOR = 1;
    public static final int FILL_TYPE_GRADIENT = 2;
    public static final int threeD_TYPE_OBLIQUE = 3;
    public static final int threeD_TYPE_PERSPECTIVE = 1;
    int DRAG_ID_MAX_WIDTHER;
    int DRAG_ID_RESIZER;
    int DRAG_ID_ROTATE;
    int DRAG_ID_WHOLE;
    private int EmbossAmbient;
    private int EmbossBevel;
    private boolean EmbossEnabled;
    private int EmbossHardness;
    private boolean EmbossIncludeStroke;
    private int EmbossIntensity;
    private int EmbossLightAngle;
    OnSelectEventListener SelectListener;
    public int angle;
    public int assigned_id;
    private float background_addHorizontalL;
    private float background_addHorizontalR;
    private float background_addVerticalB;
    private float background_addVerticalT;
    private int background_border_radius;
    private int background_color;
    private int background_fill_type;
    GradientMaker.GradientFill background_usedGradient;
    public Bundle bezierMaskBundle;
    public boolean bezierMaskEnabled;
    public boolean bezierMaskIn;
    private ArrayList<Path> bezierMaskPath;
    private RectF bezierMaskRect;
    float bigBallRadius;
    private Bitmap bitmap_3d_cache;
    private Bitmap bitmap_cache;
    private Bitmap bitmap_cache_reflection;
    private Bitmap bitmap_shadow_3d;
    private Bitmap bitmap_shadow_outer;
    private Bitmap bitmap_shadow_outer_reflection;
    int bottom_padding;
    final float clickTolerance;
    float dX;
    float dY;
    final long doubleClickDuration;
    float downX;
    float downY;
    private int dragID;
    int fill_type;
    private final float floatPrecision;
    private boolean frozen;
    boolean hasInnerShadow;
    private boolean hidden;
    private boolean isBackgroundEnabled;
    boolean isCurved;
    private boolean isSelected;
    long lastClick;
    private OnTextNotifyLayers layersListener;
    int left_padding;
    private boolean locked;
    private Matrix mMatrix;
    PointF maxWidther;
    private boolean need_redraw;
    private boolean neverEdited;
    int oldAngle;
    float oldMaxW;
    float oldPosX;
    float oldPosY;
    float oldTextSize;
    private boolean outer_glow_enabled;
    private int outer_shadow_color;
    private int outer_shadow_dx;
    private int outer_shadow_dy;
    private Boolean outer_shadow_enabled;
    private int outer_shadow_padding;
    private float outer_shadow_radius;
    Paint paint;
    Paint paintHandleRotate;
    Paint paintHandleRotateBorder;
    Paint paintHandles;
    Paint paintHandlesBorder;
    Paint paintHandlesHighlight;
    Paint paintSelected;
    Paint paintSelectedBg;
    Paint paintSelectedBorder;
    private boolean perspectiveEnabled;
    public PointF perspectivePoint1;
    public PointF perspectivePoint2;
    public PointF perspectivePoint3;
    public PointF perspectivePoint4;
    float previousX;
    float previousY;
    public String reference;
    public boolean reflectionEnabled;
    public int reflection_dy;
    boolean renderMode;
    float renderScaleF;
    PointF resizer;
    int right_padding;
    PointF rotator;
    private int shadow_3d_color;
    private boolean shadow_3d_enabled;
    private int shadow_3d_expand;
    private int shadow_3d_radius;
    private int shadow_3d_transparency;
    private boolean tempDisable3DRots;
    private boolean tempDisablePerspective;
    private boolean tempDisableRot;
    CustomTextView textDraw;
    public int textHeight;
    private int textOpacity;
    private boolean textOpacityShadowInclude;
    private int textRotationX;
    private int textRotationY;
    public int textWidth;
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
    int top_padding;
    GradientMaker.GradientFill usedGradient;
    PointF viewCenter;

    public interface OnSelectEventListener {
        void onEvent_SelectText(int i);

        void onEvent_TextGeometryChanged(Bundle bundle, String str);

        void onEvent_doubleTapText();
    }

    public interface OnTextNotifyLayers {
        void selectionChanged(boolean z);

        void textChanged();
    }

    public TextComponent(Context context, int i, String str) {
        super(context);
        this.bezierMaskIn = true;
        this.bezierMaskEnabled = true;
        this.bezierMaskPath = null;
        this.bezierMaskRect = new RectF();
        this.bezierMaskBundle = null;
        this.renderMode = false;
        this.renderScaleF = 1.0f;
        this.floatPrecision = 1000.0f;
        this.neverEdited = true;
        this.viewCenter = new PointF();
        this.fill_type = 1;
        this.top_padding = 0;
        this.bottom_padding = 0;
        this.left_padding = 0;
        this.right_padding = 0;
        this.usedGradient = new GradientMaker.GradientFill();
        this.reflectionEnabled = false;
        this.reflection_dy = 0;
        this.textRotationX = 0;
        this.textRotationY = 0;
        this.bigBallRadius = commonFuncs.dpToPx(10);
        this.tmpCanvas = new Canvas();
        this.outer_glow_enabled = false;
        this.outer_shadow_radius = 10.0f;
        this.outer_shadow_dx = 0;
        this.outer_shadow_dy = 0;
        this.outer_shadow_color = ViewCompat.MEASURED_STATE_MASK;
        this.outer_shadow_padding = 0;
        this.bitmap_shadow_outer = null;
        this.bitmap_shadow_3d = null;
        this.bitmap_cache = null;
        this.bitmap_shadow_outer_reflection = null;
        this.bitmap_cache_reflection = null;
        this.bitmap_3d_cache = null;
        this.outer_shadow_enabled = false;
        this.need_redraw = true;
        this.DRAG_ID_MAX_WIDTHER = 1;
        this.DRAG_ID_ROTATE = 3;
        this.DRAG_ID_RESIZER = 4;
        this.DRAG_ID_WHOLE = 2;
        this.textWidth = 0;
        this.textHeight = 0;
        this.paint = new Paint(1);
        this.paintSelected = new Paint(1);
        this.paintSelectedBorder = new Paint(1);
        this.paintSelectedBg = new Paint(1);
        this.paintHandles = new Paint(1);
        this.paintHandlesBorder = new Paint(1);
        this.paintHandleRotate = new Paint(1);
        this.paintHandleRotateBorder = new Paint(1);
        this.paintHandlesHighlight = new Paint(1);
        this.maxWidther = new PointF();
        this.rotator = new PointF();
        this.resizer = new PointF();
        this.perspectiveEnabled = false;
        this.perspectivePoint1 = new PointF(0.0f, 0.0f);
        this.perspectivePoint2 = new PointF(1.0f, 0.0f);
        this.perspectivePoint3 = new PointF(1.0f, 1.0f);
        this.perspectivePoint4 = new PointF(0.0f, 1.0f);
        this.isSelected = true;
        this.dragID = -1;
        this.hasInnerShadow = false;
        this.isCurved = false;
        this.angle = 0;
        this.background_color = Color.argb(180, 0, 0, 0);
        this.background_addHorizontalL = 0.0f;
        this.background_addHorizontalR = 0.0f;
        this.background_addVerticalT = 0.0f;
        this.background_addVerticalB = 0.0f;
        this.background_border_radius = 0;
        this.background_fill_type = 1;
        this.background_usedGradient = new GradientMaker.GradientFill();
        this.textOpacity = 100;
        this.textOpacityShadowInclude = false;
        this.EmbossEnabled = false;
        this.EmbossLightAngle = 90;
        this.EmbossIntensity = 60;
        this.EmbossAmbient = 50;
        this.EmbossHardness = 40;
        this.EmbossBevel = 30;
        this.EmbossIncludeStroke = false;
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
        this.threeDLightingSpecularHardness = 50;
        this.threeDLightingShadow = 40;
        this.textureBmb = null;
        this.textureSrc = new ImageSource();
        this.texturePortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.textureInRot = 0;
        this.textureFlipH = false;
        this.textureFlipV = false;
        this.textureScale = 10;
        this.textureMaintainAspect = false;
        this.shadow_3d_enabled = false;
        this.shadow_3d_color = ViewCompat.MEASURED_STATE_MASK;
        this.shadow_3d_transparency = 40;
        this.shadow_3d_radius = 25;
        this.shadow_3d_expand = 10;
        this.reference = "0";
        this.hidden = false;
        this.locked = false;
        this.tmpHidden = false;
        this.clickTolerance = commonFuncs.dpToPx(2);
        this.lastClick = 0L;
        this.doubleClickDuration = 300L;
        this.downX = 0.0f;
        this.downY = 0.0f;
        this.tmpPointPre = new float[2];
        this.tmpPointPost = new float[2];
        init(context);
        this.reference = str;
        setColorFill(i);
    }

    public TextComponent(Context context, Bundle bundle, boolean z, String str) {
        super(context);
        this.bezierMaskIn = true;
        this.bezierMaskEnabled = true;
        this.bezierMaskPath = null;
        this.bezierMaskRect = new RectF();
        this.bezierMaskBundle = null;
        this.renderMode = false;
        this.renderScaleF = 1.0f;
        this.floatPrecision = 1000.0f;
        this.neverEdited = true;
        this.viewCenter = new PointF();
        this.fill_type = 1;
        this.top_padding = 0;
        this.bottom_padding = 0;
        this.left_padding = 0;
        this.right_padding = 0;
        this.usedGradient = new GradientMaker.GradientFill();
        this.reflectionEnabled = false;
        this.reflection_dy = 0;
        this.textRotationX = 0;
        this.textRotationY = 0;
        this.bigBallRadius = commonFuncs.dpToPx(10);
        this.tmpCanvas = new Canvas();
        this.outer_glow_enabled = false;
        this.outer_shadow_radius = 10.0f;
        this.outer_shadow_dx = 0;
        this.outer_shadow_dy = 0;
        this.outer_shadow_color = ViewCompat.MEASURED_STATE_MASK;
        this.outer_shadow_padding = 0;
        this.bitmap_shadow_outer = null;
        this.bitmap_shadow_3d = null;
        this.bitmap_cache = null;
        this.bitmap_shadow_outer_reflection = null;
        this.bitmap_cache_reflection = null;
        this.bitmap_3d_cache = null;
        this.outer_shadow_enabled = false;
        this.need_redraw = true;
        this.DRAG_ID_MAX_WIDTHER = 1;
        this.DRAG_ID_ROTATE = 3;
        this.DRAG_ID_RESIZER = 4;
        this.DRAG_ID_WHOLE = 2;
        this.textWidth = 0;
        this.textHeight = 0;
        this.paint = new Paint(1);
        this.paintSelected = new Paint(1);
        this.paintSelectedBorder = new Paint(1);
        this.paintSelectedBg = new Paint(1);
        this.paintHandles = new Paint(1);
        this.paintHandlesBorder = new Paint(1);
        this.paintHandleRotate = new Paint(1);
        this.paintHandleRotateBorder = new Paint(1);
        this.paintHandlesHighlight = new Paint(1);
        this.maxWidther = new PointF();
        this.rotator = new PointF();
        this.resizer = new PointF();
        this.perspectiveEnabled = false;
        this.perspectivePoint1 = new PointF(0.0f, 0.0f);
        this.perspectivePoint2 = new PointF(1.0f, 0.0f);
        this.perspectivePoint3 = new PointF(1.0f, 1.0f);
        this.perspectivePoint4 = new PointF(0.0f, 1.0f);
        this.isSelected = true;
        this.dragID = -1;
        this.hasInnerShadow = false;
        this.isCurved = false;
        this.angle = 0;
        this.background_color = Color.argb(180, 0, 0, 0);
        this.background_addHorizontalL = 0.0f;
        this.background_addHorizontalR = 0.0f;
        this.background_addVerticalT = 0.0f;
        this.background_addVerticalB = 0.0f;
        this.background_border_radius = 0;
        this.background_fill_type = 1;
        this.background_usedGradient = new GradientMaker.GradientFill();
        this.textOpacity = 100;
        this.textOpacityShadowInclude = false;
        this.EmbossEnabled = false;
        this.EmbossLightAngle = 90;
        this.EmbossIntensity = 60;
        this.EmbossAmbient = 50;
        this.EmbossHardness = 40;
        this.EmbossBevel = 30;
        this.EmbossIncludeStroke = false;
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
        this.threeDLightingSpecularHardness = 50;
        this.threeDLightingShadow = 40;
        this.textureBmb = null;
        this.textureSrc = new ImageSource();
        this.texturePortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.textureInRot = 0;
        this.textureFlipH = false;
        this.textureFlipV = false;
        this.textureScale = 10;
        this.textureMaintainAspect = false;
        this.shadow_3d_enabled = false;
        this.shadow_3d_color = ViewCompat.MEASURED_STATE_MASK;
        this.shadow_3d_transparency = 40;
        this.shadow_3d_radius = 25;
        this.shadow_3d_expand = 10;
        this.reference = "0";
        this.hidden = false;
        this.locked = false;
        this.tmpHidden = false;
        this.clickTolerance = commonFuncs.dpToPx(2);
        this.lastClick = 0L;
        this.doubleClickDuration = 300L;
        this.downX = 0.0f;
        this.downY = 0.0f;
        this.tmpPointPre = new float[2];
        this.tmpPointPost = new float[2];
        init(context);
        if (z || bundle.getString(appStateConstants.TEXT_REFERENCE) == null) {
            this.reference = str;
        } else {
            this.reference = bundle.getString(appStateConstants.TEXT_REFERENCE);
        }
        this.neverEdited = false;
        applyBundle(bundle, z);
    }

    private void applyAlphaToPaint(Paint paint) {
        paint.setAlpha((int) ((this.textOpacity / 100.0f) * 255.0f));
    }

    private int clipAngle(int i) {
        if (this.tempDisable3DRots) {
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
        if (i > 90) {
            return 90;
        }
        if (i < -90) {
            return -90;
        }
        return i;
    }

    private Bitmap createShadow3d(int i, int i2, float f) {
        int iDpToPxInt = commonFuncs.dpToPxInt(this.shadow_3d_expand);
        int iDpToPxInt2 = (this.shadow_3d_radius + commonFuncs.dpToPxInt(this.shadow_3d_expand)) * 2;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap((int) ((i + iDpToPxInt2) * f), (int) ((iDpToPxInt2 + i2) * f), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint();
        paint.setDither(true);
        paint.setAntiAlias(true);
        float fMax = Math.max(0.1f, this.shadow_3d_radius);
        int i3 = iDpToPxInt * 2;
        RectF rectF = new RectF(0.0f, 0.0f, i + i3, i2 + i3);
        paint.setMaskFilter(new BlurMaskFilter(fMax, BlurMaskFilter.Blur.NORMAL));
        paint.setColor(ViewCompat.MEASURED_STATE_MASK);
        canvas.scale(f, f);
        int i4 = this.shadow_3d_radius;
        canvas.translate(i4, i4);
        canvas.drawRect(rectF, paint);
        return bitmapCreateBitmap;
    }

    private void draw3dShadow(Canvas canvas, Camera camera, int i, float f) {
        Camera camera2 = new Camera();
        camera2.rotateY(clipAngle(this.textRotationY));
        camera2.rotateX(clipAngle(this.textRotationX) + 90);
        camera2.translate(0.0f, i - this.viewCenter.y, this.viewCenter.y - (this.bottom_padding / f));
        canvas.restore();
        canvas.save();
        applyCamera(canvas, camera2);
        Paint paint = new Paint(1);
        paint.setColorFilter(new PorterDuffColorFilter(this.shadow_3d_color, PorterDuff.Mode.SRC_ATOP));
        paint.setAlpha((int) ((this.shadow_3d_transparency / 100.0f) * 255.0f));
        if (isTextOpacityShadowInclude()) {
            applyAlphaToPaint(paint);
        }
        paint.setDither(true);
        paint.setFilterBitmap(true);
        int iDpToPxInt = this.shadow_3d_radius + commonFuncs.dpToPxInt(this.shadow_3d_expand);
        canvas.save();
        canvas.translate(this.left_padding / f, 0.0f);
        float f2 = -iDpToPxInt;
        canvas.drawBitmap(this.bitmap_shadow_3d, (Rect) null, new RectF(f2, f2, (this.textWidth + iDpToPxInt) - ((this.left_padding + this.right_padding) / f), i + iDpToPxInt), paint);
        canvas.restore();
        canvas.restore();
        canvas.save();
        applyCamera(canvas, camera);
    }

    private void drawHandles(Canvas canvas) {
        if (this.isSelected && !this.isCurved && !this.renderMode) {
            canvas.drawCircle(this.maxWidther.x, this.maxWidther.y, getBigRadius() * 0.7f, this.paintHandlesBorder);
            canvas.drawCircle(this.maxWidther.x, this.maxWidther.y, getBigRadius() * 0.7f, this.dragID == this.DRAG_ID_MAX_WIDTHER ? this.paintHandlesHighlight : this.paintHandles);
            canvas.drawCircle(this.resizer.x, this.resizer.y, getBigRadius() * 0.7f, this.paintHandlesBorder);
            canvas.drawCircle(this.resizer.x, this.resizer.y, getBigRadius() * 0.7f, this.dragID == this.DRAG_ID_RESIZER ? this.paintHandlesHighlight : this.paintHandles);
            canvas.drawArc(new RectF(this.rotator.x - getBigRadius(), this.rotator.y - getBigRadius(), this.rotator.x + getBigRadius(), this.rotator.y + getBigRadius()), 30.0f, 120.0f, false, this.paintHandleRotateBorder);
            canvas.drawArc(new RectF(this.rotator.x - getBigRadius(), this.rotator.y - getBigRadius(), this.rotator.x + getBigRadius(), this.rotator.y + getBigRadius()), 30.0f, 120.0f, false, this.paintHandleRotate);
        }
    }

    private Bitmap drawWithMask(Bitmap bitmap, Path path, int i, float f) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint();
        paint.setFilterBitmap(true);
        paint.setDither(true);
        paint.setAntiAlias(true);
        paint.setColor(-1);
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        canvas.save();
        canvas.scale(f, f);
        float f2 = i;
        canvas.translate(f2, f2);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        canvas.drawPath(path, paint);
        canvas.restore();
        return bitmapCreateBitmap;
    }

    private Bitmap flipBitmap(Bitmap bitmap) {
        float height = (bitmap.getHeight() / this.bitmap_cache.getHeight()) * this.top_padding;
        float height2 = (bitmap.getHeight() / this.bitmap_cache.getHeight()) * this.bottom_padding;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.scale(1.0f, -1.0f, bitmap.getWidth() / 2, bitmap.getHeight() / 2);
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, (Paint) null);
        Paint paint = new Paint();
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        paint.setShader(new LinearGradient(0.0f, height, 0.0f, bitmap.getHeight() - height2, Color.argb(0, 255, 255, 255), Color.argb(140, 255, 255, 255), Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, height, bitmap.getWidth(), bitmap.getHeight() - height2, paint);
        return bitmapCreateBitmap;
    }

    public static Bundle fontIntervalsToBundle(spansIntervals spansintervals) {
        Bundle bundle = new Bundle();
        int i = 1;
        for (interval intervalVar : spansintervals.getIntervals()) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, intervalVar.getStart());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, intervalVar.getEnd());
            bundle2.putString(appStateConstants.TEXTS_SPANS_INTERVALS_FONT, intervalVar.getFont().getPath());
            bundle.putBundle("interval" + i, bundle2);
            i++;
        }
        return bundle;
    }

    private void fullRedrawUpdateParent() {
        fullRedraw();
    }

    private Bundle geometryToBundle(float f, float f2, float f3, float f4, int i) {
        Bundle bundle = new Bundle();
        bundle.putBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY, true);
        bundle.putString(appStateConstants.TEXT_REFERENCE, this.reference);
        bundle.putInt("shapeX", (int) f);
        bundle.putInt("shapeY", (int) f2);
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        bundle.putInt(appStateConstants.TEXT_MAX_WIDTH, (int) f3);
        bundle.putString(appStateConstants.TEXT_TEXT_SIZE, String.valueOf(f4));
        bundle.putString(appStateConstants.TEXT_ROTATION, String.valueOf(i));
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

    private static int getBitmapLeftPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[height];
        for (int i = 0; i < width; i++) {
            bitmap.getPixels(iArr, 0, 1, i, 0, 1, height);
            for (int i2 : iArr) {
                if (Color.alpha(i2) != 0) {
                    return i;
                }
            }
        }
        return -1;
    }

    private static int getBitmapRightPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[height];
        for (int i = width - 1; i >= 0; i--) {
            bitmap.getPixels(iArr, 0, 1, i, 0, 1, height);
            for (int i2 : iArr) {
                if (Color.alpha(i2) != 0) {
                    return width - (i + 1);
                }
            }
        }
        return -1;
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
            return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * (-1.0d)), (float) Math.sin(radians), this.threeDLightingIntensity / 100.0f}, (100 - this.threeDLightingShadow) / 100.0f, (this.threeDLightingSpecularHardness * 6.0f) / 100.0f, 2.5f);
        }
        return null;
    }

    private EmbossMaskFilter getCurrEmbossEffect() {
        double radians = Math.toRadians(this.EmbossLightAngle);
        if (this.EmbossEnabled) {
            return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * (-1.0d)), (float) Math.sin(radians), this.EmbossIntensity / 100.0f}, this.EmbossAmbient / 100.0f, (this.EmbossHardness * 6.0f) / 100.0f, (this.EmbossBevel * 5.0f) / 100.0f);
        }
        return null;
    }

    private void invalidateParent() {
        if (getParent() != null && (Build.VERSION.SDK_INT < 19 || this.isClipped || parentHasClipping())) {
            ((android.view.View) getParent()).invalidate();
        }
    }

    private boolean parentHasClipping() {
        if (!(getParent() instanceof textContainer)) {
            return false;
        }
        return textContainer.ClippingRelationshipEngine.hasAnyClipping((textContainer) getParent());
    }

    private void loadTexture() {
        if (this.textureSrc.getSourceType() == ImageSource.SourceType.local_file) {
            try {
                int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(this.textureSrc.getPath());
                dimensionsFromPath[0] = (int) (dimensionsFromPath[0] * (this.renderMode ? this.texturePortion.width() / 100.0f : 1.0f));
                dimensionsFromPath[1] = (int) (dimensionsFromPath[1] * (this.renderMode ? this.texturePortion.height() / 100.0f : 1.0f));
                this.textureBmb = commonFuncs.cropRotBitmap(commonFuncs.getBitmapFromPath(this.textureSrc.getPath(), commonFuncs.getInSampleSize(dimensionsFromPath[0], dimensionsFromPath[1], (int) (this.textWidth * getRenderScaleF()), (int) (this.textHeight * getRenderScaleF()))), this.texturePortion, this.textureInRot, this.textureFlipH, this.textureFlipV);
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

    public static Bitmap renderPreview(Bundle bundle, Context context, int i) {
        TextComponent textComponent = new TextComponent(context, 0, "0");
        textComponent.applyBundle(bundle, false, true);
        textComponent.setTextSize(i);
        textComponent.setText("SAMPLE", false);
        textComponent.measure(0, 0);
        textComponent.setRenderMode(true, 1.0f);
        int measuredHeight = textComponent.getMeasuredHeight();
        int measuredWidth = textComponent.getMeasuredWidth();
        textComponent.layout(0, 0, measuredWidth, measuredHeight);
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(measuredWidth * 2, measuredHeight * 2, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.translate(measuredWidth / 2.0f, measuredHeight / 2.0f);
        textComponent.draw(canvas);
        Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapCreateBitmap);
        if (autoCropBound.right == -1 || autoCropBound.left == -1 || autoCropBound.top == -1 || autoCropBound.bottom == -1) {
            return null;
        }
        return DrawingPanelRenderer.autoCropBitmap(bitmapCreateBitmap, autoCropBound);
    }

    private void resetAlphaToPaint(Paint paint) {
        paint.setAlpha(255);
    }

    private void restoreTextStyle(int i, boolean z) {
        if (this.fill_type == 1) {
            this.fill_type = 1;
            this.textDraw.getPaint().setShader(null);
            this.textDraw.setTextColor(i);
            this.textDraw.getPaint().setColor(i);
        }
        CustomTextView customTextView = this.textDraw;
        customTextView.stroke_enabled = z;
        customTextView.restoreColorSpans();
    }

    private Point rotatePoint(Point point, Point point2, double d) {
        double d2 = d * 0.017453292519943295d;
        double dCos = Math.cos(d2);
        double dSin = Math.sin(d2);
        Point point3 = new Point();
        double d3 = point.x - point2.x;
        Double.isNaN(d3);
        double d4 = point.y - point2.y;
        Double.isNaN(d4);
        double d5 = (d3 * dCos) - (d4 * dSin);
        double d6 = point2.x;
        Double.isNaN(d6);
        point3.x = (int) Math.floor(d5 + d6);
        double d7 = point.x - point2.x;
        Double.isNaN(d7);
        double d8 = dSin * d7;
        double d9 = point.y - point2.y;
        Double.isNaN(d9);
        double d10 = point2.y;
        Double.isNaN(d10);
        point3.y = (int) Math.floor(d8 + (dCos * d9) + d10);
        return point3;
    }

    private void rotateText(float f, boolean z) {
        this.angle = commonFuncs.normalizeAngle(f);
        this.angle = z ? snapAngle(this.angle) : this.angle;
        int i = this.angle;
        this.angle = this.tempDisableRot ? 0 : i;
        setRotation(this.angle);
        this.angle = i;
    }

    private void updateHandlePos() {
        PointF pointF = this.maxWidther;
        int i = this.textWidth;
        pointF.x = i;
        int i2 = this.textHeight;
        pointF.y = i2 * 0.5f;
        PointF pointF2 = this.rotator;
        pointF2.x = i * 0.5f;
        pointF2.y = i2 + (getBigRadius() * 0.5f);
        this.resizer.y = this.textHeight;
    }

    /* JADX WARN: Code duplicated, block: B:38:0x01be  */
    /* JADX WARN: Code duplicated, block: B:53:0x020f  */
    /* JADX WARN: Code duplicated, block: B:55:0x0215  */
    /* JADX WARN: Code duplicated, block: B:58:0x0221  */
    /* JADX WARN: Code duplicated, block: B:60:0x0227  */
    /* JADX WARN: Code duplicated, block: B:63:0x0231  */
    /* JADX WARN: Code duplicated, block: B:65:0x0235  */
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
        boolean inside = relX >= 0.0f && relX <= ((float) this.textWidth) && relY >= 0.0f && relY <= ((float) this.textHeight);
        if (!this.isCurved && relY >= 0.0f && relY <= ((float) this.textHeight) && Math.abs(this.maxWidther.x - relX) <= getBigRadius() * 2) {
            return true;
        }
        if (!this.isCurved && dist(relX, relY, this.resizer) <= getBigRadius() * 1.5f) {
            return true;
        }
        return !inside && dist(relX, relY, this.rotator) <= getBigRadius() * 2;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean isOpaqueAtLocalPoint(float relX, float relY) {
        return relX >= 0.0f && relX <= ((float) this.textWidth) && relY >= 0.0f && relY <= ((float) this.textHeight);
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean OnCustomTouchEvent(CustomMotionEvent customMotionEvent) {
        OnSelectEventListener onSelectEventListener;
        if (!this.locked && (!isHidden() || this.isSelected)) {
            float rawX = customMotionEvent.getRawX();
            float rawY = customMotionEvent.getRawY();
            float relX = customMotionEvent.getRelX();
            float relY = customMotionEvent.getRelY();
            int action = customMotionEvent.getAction() & 255;
            if (action == 0) {
                this.downX = rawX;
                this.downY = rawY;
                this.dX = 0.0f;
                this.dY = 0.0f;
                this.previousX = rawX;
                this.previousY = rawY;
                this.oldMaxW = (float) this.textDraw.userMaxWidth;
                this.oldTextSize = getTextSize();
                this.oldPosX = getX();
                this.oldPosY = getY();
                this.oldAngle = this.angle;
                boolean z = relX >= 0.0f && relX <= ((float) this.textWidth) && relY >= 0.0f && relY <= ((float) this.textHeight);
                if (!this.isSelected && !z) {
                    return false;
                }
                if (!this.isCurved && relY >= 0.0f && relY <= this.textHeight && Math.abs(this.maxWidther.x - relX) <= getBigRadius() * 2) {
                    this.dragID = this.DRAG_ID_MAX_WIDTHER;
                } else if (!this.isCurved && dist(relX, relY, this.resizer) <= getBigRadius() * 1.5f) {
                    this.dragID = this.DRAG_ID_RESIZER;
                } else if (z) {
                    this.dragID = this.DRAG_ID_WHOLE;
                } else if (dist(relX, relY, this.rotator) <= getBigRadius() * 2) {
                    this.dragID = this.DRAG_ID_ROTATE;
                }
                OnSelectEventListener onSelectEventListener2 = this.SelectListener;
                if (onSelectEventListener2 != null && !this.isSelected) {
                    onSelectEventListener2.onEvent_SelectText(this.assigned_id);
                }
                if (this.dragID == this.DRAG_ID_WHOLE && this.groupId != null && !this.groupId.isEmpty() && (getParent() instanceof textContainer)) {
                    ((textContainer) getParent()).beginGroupMove(this);
                }
                invalidate();
            } else if (action == 1) {
                if (Math.abs(this.downX - rawX) <= this.clickTolerance && Math.abs(this.downY - rawY) <= this.clickTolerance) {
                    clicked();
                }
                MainActivity.helperClass.motionActionUp();
                boolean groupHandledUndo = false;
                if (this.dragID == this.DRAG_ID_WHOLE && this.groupId != null && !this.groupId.isEmpty()
                        && (getX() != this.oldPosX || getY() != this.oldPosY)
                        && (getParent() instanceof textContainer)) {
                    groupHandledUndo = ((textContainer) getParent()).commitGroupMoveUndo(this, geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle));
                }
                if (!groupHandledUndo && (getX() == this.oldPosX || getY() != this.oldPosY || ((float) this.textDraw.userMaxWidth) != this.oldMaxW || this.angle != this.oldAngle || getTextSize() != this.oldTextSize)) {
                    if (this.dragID != this.DRAG_ID_ROTATE && this.rotationListener != null) {
                        this.rotationListener.rotated(this.angle);
                    } else if (this.dragID == this.DRAG_ID_RESIZER || this.resizeListener == null) {
                        onSelectEventListener = this.SelectListener;
                        if (onSelectEventListener != null) {
                            onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                        }
                    } else {
                        this.resizeListener.resized();
                    }
                }
                this.dragID = -1;
                invalidate();
            } else if (action == 2) {
                int i = this.dragID;
                if (i == this.DRAG_ID_WHOLE) {
                    this.dX = (rawX - this.previousX) / getZoomFactor();
                    this.dY = (rawY - this.previousY) / getZoomFactor();
                    float prevX = getX();
                    float prevY = getY();
                    setX(MainActivity.helperClass.snapPosX(getX() + this.dX, this.textWidth * 0.5f, true));
                    setY(MainActivity.helperClass.snapPosY(getY() + this.dY, this.textHeight * 0.5f, true));
                    float deltaX = getX() - prevX;
                    float deltaY = getY() - prevY;
                    if (this.groupId != null && !this.groupId.isEmpty() && (getParent() instanceof textContainer)) {
                        ((textContainer) getParent()).offsetGroupSiblings(this, deltaX, deltaY);
                    }
                    invalidateParent();
                    this.previousX = rawX;
                    this.previousY = rawY;
                } else if (i == this.DRAG_ID_ROTATE) {
                    float angleThreePoints = commonFuncs.getAngleThreePoints(this.rotator.x, this.rotator.y, this.textWidth * 0.5f, this.textHeight * 0.5f, relX, relY);
                    if (Math.abs(angleThreePoints) >= 1.0f) {
                        rotateText(this.angle - angleThreePoints, true);
                    }
                } else if (i == this.DRAG_ID_MAX_WIDTHER) {
                    commonFuncs.rotateAroundFloat(0.0f, 0.0f, this.textWidth * 0.5f, this.textHeight * 0.5f, this.angle, this.tmpPointPre);
                    if (this.angle == 0) {
                        relX = MainActivity.helperClass.snapPosX(relX + getX(), false) - getX();
                    }
                    setMax(relX);
                    this.textDraw.measure(0, 0);
                    if (this.angle != 0) {
                        commonFuncs.rotateAroundFloat(0.0f, 0.0f, this.textDraw.getMeasuredWidth() * 0.5f, this.textDraw.getMeasuredHeight() * 0.5f, this.angle, this.tmpPointPost);
                        setX(getX() + (this.tmpPointPre[0] - this.tmpPointPost[0]));
                        setY(getY() + (this.tmpPointPre[1] - this.tmpPointPost[1]));
                    }
                } else if (i == this.DRAG_ID_RESIZER) {
                    int i2 = this.textWidth;
                    commonFuncs.rotateAroundFloat(i2, 0.0f, i2 * 0.5f, this.textHeight * 0.5f, this.angle, this.tmpPointPre);
                    float textSize = getTextSize();
                    float f = relY / this.textHeight;
                    int i3 = this.textWidth;
                    setTextSize(textSize * Math.min(f, ((-relX) + i3) / i3));
                    if (this.resizeListener != null) {
                        this.resizeListener.resized();
                    }
                    this.textDraw.measure(0, 0);
                    commonFuncs.rotateAroundFloat(this.textDraw.getMeasuredWidth(), 0.0f, this.textDraw.getMeasuredWidth() * 0.5f, this.textDraw.getMeasuredHeight() * 0.5f, this.angle, this.tmpPointPost);
                    setX(getX() + (this.tmpPointPre[0] - this.tmpPointPost[0]));
                    setY(getY() + (this.tmpPointPre[1] - this.tmpPointPost[1]));
                }
            } else if (action == 3) {
                if (Math.abs(this.downX - rawX) <= this.clickTolerance) {
                    clicked();
                }
                MainActivity.helperClass.motionActionUp();
                if (getX() == this.oldPosX) {
                    if (this.dragID != this.DRAG_ID_ROTATE) {
                        if (this.dragID == this.DRAG_ID_RESIZER) {
                            onSelectEventListener = this.SelectListener;
                            if (onSelectEventListener != null) {
                                onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                            }
                        } else {
                            onSelectEventListener = this.SelectListener;
                            if (onSelectEventListener != null) {
                                onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                            }
                        }
                    } else if (this.dragID == this.DRAG_ID_RESIZER) {
                        onSelectEventListener = this.SelectListener;
                        if (onSelectEventListener != null) {
                            onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                        }
                    } else {
                        onSelectEventListener = this.SelectListener;
                        if (onSelectEventListener != null) {
                            onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                        }
                    }
                } else if (this.dragID != this.DRAG_ID_ROTATE) {
                    if (this.dragID == this.DRAG_ID_RESIZER) {
                        onSelectEventListener = this.SelectListener;
                        if (onSelectEventListener != null) {
                            onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                        }
                    } else {
                        onSelectEventListener = this.SelectListener;
                        if (onSelectEventListener != null) {
                            onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                        }
                    }
                } else if (this.dragID == this.DRAG_ID_RESIZER) {
                    onSelectEventListener = this.SelectListener;
                    if (onSelectEventListener != null) {
                        onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                    }
                } else {
                    onSelectEventListener = this.SelectListener;
                    if (onSelectEventListener != null) {
                        onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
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
        this.textDraw.invalidate();
        fullRedraw();
    }

    Bitmap addPadding(Bitmap bitmap, int i) {
        int i2 = i * 2;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth() + i2, bitmap.getHeight() + i2, Bitmap.Config.ARGB_8888);
        new Canvas(bitmapCreateBitmap).drawBitmap(bitmap, (Rect) null, new Rect(i, i, bitmap.getWidth() + i, bitmap.getHeight() + i), (Paint) null);
        return bitmapCreateBitmap;
    }

    public void applyBundle(Bundle bundle, boolean z) {
        applyBundle(bundle, z, false);
    }

    public void applyBundle(Bundle bundle, boolean z, boolean z2) {
        freezeFullRedraw();
        int i = bundle.getInt("shapeOldContainerWidth");
        int i2 = bundle.getInt("shapeOldContainerHeight");
        float containerWidth = MainActivity.helperClass.getContainerWidth() / i;
        float containerHeight = MainActivity.helperClass.getContainerHeight() / i2;
        if (!z && !z2) {
            setX(bundle.getInt("shapeX") * containerWidth);
            setY(bundle.getInt("shapeY") * containerHeight);
        }
        if (!z2) {
            setTextSize(Float.valueOf(bundle.getString(appStateConstants.TEXT_TEXT_SIZE)).floatValue() * containerHeight);
            float f = bundle.getInt(appStateConstants.TEXT_MAX_WIDTH) * containerWidth;
            if (f <= 0.0f) {
                f = -1.0f;
            }
            setMax(f);
        }
        rotateText((int) Float.parseFloat(bundle.getString(appStateConstants.TEXT_ROTATION)));
        if (!bundle.getBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY)) {
            if (!z && !z2) {
                this.hidden = bundle.getBoolean(appStateConstants.OBJECT_HIDDEN);
                this.locked = bundle.getBoolean(appStateConstants.OBJECT_LOCKED);
                this.isClipped = bundle.getBoolean(appStateConstants.OBJECT_CLIPPED, false);
                String gid = bundle.getString(appStateConstants.OBJECT_GROUP_ID);
                this.groupId = (gid != null && !gid.isEmpty()) ? gid : null;
            } else if (z && !z2) {
                this.groupId = null;
            }
            set3dEnabled(bundle.getBoolean(appStateConstants.TEXT_THREE_D_ENABLED, isThreeDEnabled()));
            if (isThreeDEnabled()) {
                set3dViewType(bundle.getInt(appStateConstants.TEXT_THREE_D_VIEW_TYPE, getThreeDViewType()));
                set3dDepth(bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken()), getThreeDQuality(), bundle.getBoolean(appStateConstants.TEXT_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude()));
                String string = bundle.getString(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_V2);
                set3dDepthColor(bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType()), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill()), string == null ? new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_TYPE, getThreeDDepthGradientFill().getType()), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_START, getThreeDDepthGradientFill().getStartColor()), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_END, getThreeDDepthGradientFill().getEndColor())) : new GradientMaker.GradientFill(string), bundle.getBoolean(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic()));
                set3dLighting(bundle.getBoolean(appStateConstants.TEXT_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled()), bundle.getInt(appStateConstants.TEXT_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle.getInt(appStateConstants.TEXT_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity()), bundle.getInt(appStateConstants.TEXT_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow()), bundle.getInt(appStateConstants.TEXT_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness()));
                int degrees = bundle.getInt(appStateConstants.TEXT_THREE_D_OBLIQUE_ANGLE, -1);
                if (degrees == -1) {
                    degrees = (int) Math.toDegrees(Math.atan2(bundle.getInt(appStateConstants.TEXT_THREE_D_OFFSET_X, 1), bundle.getInt(appStateConstants.TEXT_THREE_D_OFFSET_Y, 1)));
                }
                set3dObliqueAngle(degrees);
            }
            setPerspectiveEnabled(bundle.getBoolean(appStateConstants.TEXT_PERSPECTIVE_ENABLED, isPerspectiveEnabled()));
            if (isPerspectiveEnabled()) {
                setPerspectivePoints(new PointF(bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f)) / 1000.0f), new PointF(bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f)) / 1000.0f), new PointF(bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f)) / 1000.0f), new PointF(bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f)) / 1000.0f, bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f)) / 1000.0f));
            }
            setEmboss(bundle.getBoolean(appStateConstants.TEXT_EMBOSS_ENABLED, isEmbossEnabled()), bundle.getInt(appStateConstants.TEXT_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle.getInt(appStateConstants.TEXT_EMBOSS_INTENSITY, getEmbossIntensity()), bundle.getInt(appStateConstants.TEXT_EMBOSS_AMBIENT, getEmbossAmbient()), bundle.getInt(appStateConstants.TEXT_EMBOSS_HARDNESS, getEmbossHardness()), bundle.getInt(appStateConstants.TEXT_EMBOSS_BEVEL, getEmbossBevel()));
            setEmbossIncludeStroke(bundle.getBoolean(appStateConstants.TEXT_EMBOSS_INCLUDE_STROKE, isEmbossIncludeStroke()));
            setTextOpacity(bundle.getInt(appStateConstants.TEXT_OPACITY, getTextOpacity()));
            setTextOpacityShadowInclude(bundle.getBoolean(appStateConstants.TEXT_OPACITY_SHADOW_INCLUDE, isTextOpacityShadowInclude()));
            if (bundle.getBoolean(appStateConstants.TEXT_TEXTURE_IMAGE_SRC_V2)) {
                CropInfo cropInfo = new CropInfo(bundle.getBundle(appStateConstants.TEXT_TEXTURE_IMAGE_CROP_INFO));
                setNewTextureSrc(new ImageSource(bundle.getBundle(appStateConstants.TEXT_TEXTURE_IMAGE_SRC)), cropInfo.getRot(), cropInfo.getPortion(), cropInfo.isFlipH(), cropInfo.isFlipV());
            } else {
                setNewTextureSrc(bundle.getString(appStateConstants.TEXT_TEXTURE_IMAGE_PATH));
            }
            setTextureMaintainAspect(bundle.getBoolean(appStateConstants.TEXT_TEXTURE_MAINTAIN_ASPECT, isTextureMaintainAspect()));
            setTextureScale(bundle.getInt(appStateConstants.TEXT_TEXTURE_SCALE, getTextureScale()));
            setColors(bundleToColorIntervals(bundle.getBundle(appStateConstants.TEXT_TEXT_COLOR)));
            setFonts(bundleToFontIntervals(bundle.getBundle(appStateConstants.TEXT_TEXT_FONT)));
            setBolds(bundleToStyleIntervals(bundle.getBundle(appStateConstants.TEXT_BOLD)));
            setItalics(bundleToStyleIntervals(bundle.getBundle(appStateConstants.TEXT_ITALIC)));
            setUnders(bundleToStyleIntervals(bundle.getBundle(appStateConstants.TEXT_UNDER)));
            setLineSpacing(bundle.getInt(appStateConstants.TEXT_LINE_SPACING));
            setSpaceWords(bundle.getBoolean(appStateConstants.TEXT_LETTER_SPACE_WORDS));
            setTextAlign(bundle.getInt(appStateConstants.TEXT_ALIGNMENT));
            setJustify(bundle.getBoolean(appStateConstants.TEXT_JUSTIFY));
            if (z2) {
                setText(returnText(), false, bundle.getString(appStateConstants.TEXT_TEXT_STRING).length());
            } else {
                setText(bundle.getString(appStateConstants.TEXT_TEXT_STRING), false);
            }
            String string2 = bundle.getString(appStateConstants.TEXT_BG_GRADIENT_V2);
            updateBackground(bundle.getBoolean(appStateConstants.TEXT_BG_ENABLED), bundle.getInt(appStateConstants.TEXT_BG_FILL_TYPE), bundle.getInt(appStateConstants.TEXT_BG_COLOR), string2 == null ? new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_BG_GRADIENT_TYPE), bundle.getInt(appStateConstants.TEXT_BG_GRADIENT_START_COLOR), bundle.getInt(appStateConstants.TEXT_BG_GRADIENT_END_COLOR)) : new GradientMaker.GradientFill(string2), bundle.getInt(appStateConstants.TEXT_BG_PADDING_LEFT) * containerWidth, bundle.getInt(appStateConstants.TEXT_BG_PADDING_RIGHT) * containerHeight, bundle.getInt(appStateConstants.TEXT_BG_PADDING_TOP) * containerHeight, bundle.getInt(appStateConstants.TEXT_BG_PADDING_BOTTOM) * containerHeight, bundle.getInt(appStateConstants.TEXT_BG_BORDER_RADIUS));
            String string3 = bundle.getString(appStateConstants.TEXT_STROKE_GRADIENT_V2);
            GradientMaker.GradientFill gradientFill = string3 == null ? new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_STROKE_GRADIENT_TYPE, getStrokeGradient().getType()), bundle.getInt(appStateConstants.TEXT_STROKE_GRADIENT_START, getStrokeGradient().getStartColor()), bundle.getInt(appStateConstants.TEXT_STROKE_GRADIENT_END, getStrokeGradient().getEndColor())) : new GradientMaker.GradientFill(string3);
            setShadow3d(bundle.getBoolean(appStateConstants.TEXT_THREE_D_SHADOW_ENABLED, isShadow_3d_enabled()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_COLOR, getShadow_3d_color()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_TRANSPARENCY, getShadow_3d_transparency()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_BLUR, getShadow_3d_radius()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_EXPAND, getShadow_3d_expand()));
            setStroke(bundle.getBoolean(appStateConstants.TEXT_STROKE_ENABLED, false), Float.valueOf(bundle.getString(appStateConstants.TEXT_STROKE_WIDTH)).floatValue(), bundle.getInt(appStateConstants.TEXT_STROKE_FILL_TYPE, getStrokeFillType()), bundle.getInt(appStateConstants.TEXT_STROKE_COLOR, getStrokeColor()), gradientFill);
            setInnerShadow(bundle.getBoolean(appStateConstants.TEXT_INNER_ENABLED), Float.valueOf(bundle.getString(appStateConstants.TEXT_INNER_RADIUS)).floatValue(), Float.valueOf(bundle.getString(appStateConstants.TEXT_INNER_DX)).floatValue(), Float.valueOf(bundle.getString(appStateConstants.TEXT_INNER_DY)).floatValue(), bundle.getInt(appStateConstants.TEXT_INNER_COLOR));
            setOuterShadow(bundle.getBoolean(appStateConstants.TEXT_OUTER_ENABLED), bundle.getBoolean(appStateConstants.TEXT_OUTER_GLOW_ENABLED), Float.valueOf(bundle.getString(appStateConstants.TEXT_OUTER_RADIUS)).floatValue(), bundle.getInt(appStateConstants.TEXT_OUTER_DX), bundle.getInt(appStateConstants.TEXT_OUTER_DY), bundle.getInt(appStateConstants.TEXT_OUTER_COLOR));
            rotate3d(bundle.getInt(appStateConstants.TEXT_ROTATION_X), bundle.getInt(appStateConstants.TEXT_ROTATION_Y));
            String string4 = bundle.getString(appStateConstants.TEXT_TEXT_GRADIENT_V2);
            setGradientFill(string4 == null ? new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_TEXT_GRADIENT_TYPE), bundle.getInt(appStateConstants.TEXT_TEXT_GRADIENT_START_COLOR), bundle.getInt(appStateConstants.TEXT_TEXT_GRADIENT_END_COLOR)) : new GradientMaker.GradientFill(string4));
            this.fill_type = bundle.getInt(appStateConstants.TEXT_TEXT_FILL_TYPE);
            setCurve(bundle.getInt(appStateConstants.TEXT_TEXT_CURVE));
            setReflection(bundle.getBoolean(appStateConstants.TEXT_REFLECTION_ENABLED), bundle.getInt(appStateConstants.TEXT_REFLECTION_OFFSET));
            this.bezierMaskEnabled = bundle.getBoolean(appStateConstants.TEXT_BEZIER_MASK_ENABLED);
            setBezierMaskIn(bundle.getBoolean(appStateConstants.TEXT_BEZIER_MASK_IN, true));
            setBezierMaskBundle(bundle.getBundle(appStateConstants.TEXT_BEZIER_MASK_DATA));
            this.bezierMaskPath = null;
            setLetterSpacing(bundle.getInt(appStateConstants.TEXT_LETTER_SPACING));
            setInPadding((int) (bundle.getInt(appStateConstants.TEXT_PADDING_LEFT, 0) * containerWidth), (int) (bundle.getInt(appStateConstants.TEXT_PADDING_RIGHT, 0) * containerWidth));
        }
        UnFreezeFullRedraw();
        this.textDraw.requestLayout();
    }

    void applyCamera(Canvas canvas, Camera camera) {
        camera.getMatrix(this.mMatrix);
        this.mMatrix.preTranslate(-this.viewCenter.x, -this.viewCenter.y);
        this.mMatrix.postTranslate(this.viewCenter.x, this.viewCenter.y);
        canvas.concat(this.mMatrix);
    }

    public Bitmap blurMask(Bitmap bitmap) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Paint paint = new Paint(1);
        paint.setAntiAlias(true);
        paint.setDither(true);
        Canvas canvas = new Canvas();
        canvas.setBitmap(bitmapCreateBitmap);
        paint.setMaskFilter(new BlurMaskFilter(2.0f, BlurMaskFilter.Blur.INNER));
        canvas.drawBitmap(bitmap.extractAlpha(), 0.0f, 0.0f, paint);
        paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint);
        return bitmapCreateBitmap;
    }

    spansIntervals bundleToColorIntervals(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        spansIntervals spansintervals = new spansIntervals();
        for (String str : bundle.keySet()) {
            if (bundle.get(str) instanceof Bundle) {
                Bundle bundle2 = bundle.getBundle(str);
                spansintervals.addIntervalNoCheck(new interval(bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, 0), bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, 0), bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_COLOR, ViewCompat.MEASURED_STATE_MASK)));
            }
        }
        return spansintervals;
    }

    spansIntervals bundleToFontIntervals(Bundle bundle) {
        Bundle bundle2;
        if (bundle == null) {
            return null;
        }
        spansIntervals spansintervals = new spansIntervals();
        for (String str : bundle.keySet()) {
            if ((bundle.get(str) instanceof Bundle) && (bundle2 = bundle.getBundle(str)) != null) {
                int i = bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, 0);
                int i2 = bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, 0);
                String string = bundle2.getString(appStateConstants.TEXTS_SPANS_INTERVALS_FONT);
                if (string == null) {
                    string = "";
                }
                spansintervals.addIntervalNoCheck(new interval(i, i2, new customTypeface(string, createFontFromPath(string))));
            }
        }
        return spansintervals;
    }

    spansIntervals bundleToStyleIntervals(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        spansIntervals spansintervals = new spansIntervals();
        for (String str : bundle.keySet()) {
            if (bundle.get(str) instanceof Bundle) {
                Bundle bundle2 = bundle.getBundle(str);
                spansintervals.addIntervalNoCheck(new interval(bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, 0), bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, 0)));
            }
        }
        return spansintervals;
    }

    public void clearInnerShadow() {
        this.hasInnerShadow = false;
        this.textDraw.setInnerShadow(false, 0.0f, 0.0f, 0.0f, -1);
        fullRedraw();
    }

    public void clearStroke() {
        this.textDraw.clearStroke();
        requestLayout();
        fullRedraw();
    }

    public void clearStyles(int i, int i2) {
        this.textDraw.clearStyles(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    void clicked() {
        OnSelectEventListener onSelectEventListener;
        if (System.currentTimeMillis() - this.lastClick <= 300 && (onSelectEventListener = this.SelectListener) != null) {
            onSelectEventListener.onEvent_doubleTapText();
        }
        this.lastClick = System.currentTimeMillis();
    }

    Bundle colorIntervalsToBundle(spansIntervals spansintervals) {
        Bundle bundle = new Bundle();
        int i = 1;
        for (interval intervalVar : spansintervals.getIntervals()) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, intervalVar.getStart());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, intervalVar.getEnd());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_COLOR, intervalVar.getColor());
            bundle.putBundle("interval" + i, bundle2);
            i++;
        }
        return bundle;
    }

    int countLines(String str) {
        int iIndexOf = 0;
        int i = 1;
        while (true) {
            iIndexOf = str.indexOf("\n", iIndexOf) + 1;
            if (iIndexOf == 0) {
                return i;
            }
            i++;
        }
    }

    public Typeface createFontFromPath(String str) {
        Typeface typefaceCreateFromFile = Typeface.DEFAULT;
        try {
            try {
                typefaceCreateFromFile = Typeface.createFromAsset(getContext().getAssets(), str);
            } catch (Exception unused) {
            }
        } catch (Exception unused2) {
            typefaceCreateFromFile = Typeface.createFromFile(str);
        }
        return typefaceCreateFromFile;
    }

    public Bitmap dilate(Bitmap bitmap, int i) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width * height];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        for (int i2 = 0; i2 < height; i2++) {
            for (int i3 = 0; i3 < width; i3++) {
                int i4 = (i2 * width) + i3;
                int iAlpha = Color.alpha(iArr[i4]);
                int iMin = Math.min(i2 + i, height - 1);
                int iMax = iAlpha;
                for (int iMax2 = Math.max(i2 - i, 0); iMax2 <= iMin; iMax2++) {
                    iMax = Math.max(iMax, Color.alpha(iArr[(iMax2 * width) + i3]));
                    if (iMax == 255) {
                        break;
                    }
                }
                iArr[i4] = Color.argb(iAlpha, iMax, 255, 255);
            }
        }
        for (int i5 = 0; i5 < height; i5++) {
            for (int i6 = 0; i6 < width; i6++) {
                int i7 = i5 * width;
                int i8 = i7 + i6;
                int iRed = Color.red(iArr[i8]);
                int iMin2 = Math.min(i6 + i, width - 1);
                int iMax3 = iRed;
                for (int iMax4 = Math.max(i6 - i, 0); iMax4 <= iMin2; iMax4++) {
                    iMax3 = Math.max(iMax3, Color.red(iArr[i7 + iMax4]));
                    if (iMax3 == 255) {
                        break;
                    }
                }
                iArr[i8] = Color.argb(255, iRed, iMax3, 255);
            }
        }
        for (int i9 = 0; i9 < height; i9++) {
            for (int i10 = 0; i10 < width; i10++) {
                int i11 = (i9 * width) + i10;
                iArr[i11] = Color.argb(Color.green(iArr[i11]), 255, 255, 255);
            }
        }
        bitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return bitmap;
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

    public void freezeFullRedraw() {
        this.frozen = true;
    }

    public void fullRedraw() {
        this.need_redraw = true;
        if (this.frozen) {
            return;
        }
        invalidate();
    }

    public float getBackground_addHorizontalL() {
        return this.background_addHorizontalL;
    }

    public float getBackground_addHorizontalR() {
        return this.background_addHorizontalR;
    }

    public float getBackground_addVerticalB() {
        return this.background_addVerticalB;
    }

    public float getBackground_addVerticalT() {
        return this.background_addVerticalT;
    }

    public int getBackground_border_radius() {
        return this.background_border_radius;
    }

    public int getBackground_color() {
        return this.background_color;
    }

    public boolean getBackground_enabled() {
        return this.isBackgroundEnabled;
    }

    public GradientMaker.GradientFill getBackground_usedGradient() {
        return this.background_usedGradient;
    }

    public int getBackground_usedType() {
        return this.background_fill_type;
    }

    int getBigRadius() {
        return (int) Math.min(Math.min(this.textHeight, this.textWidth) * 0.45f, this.bigBallRadius);
    }

    public spansIntervals getBolds() {
        return this.textDraw.boldIds.copy();
    }

    public RectF getBoundsRect() {
        return new RectF(getX(), getY(), getX() + this.textWidth, getY() + this.textHeight);
    }

    public spansIntervals getColors() {
        return this.textDraw.colorIds.copy();
    }

    public int getCurve() {
        return this.textDraw.curveDegree;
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

    public int getFill_type() {
        return this.fill_type;
    }

    public spansIntervals getFonts() {
        return this.textDraw.fontsIds;
    }

    public GradientMaker.GradientFill getGradientFill() {
        return this.usedGradient;
    }

    public int getInPaddingLeft() {
        return this.textDraw.inPaddingLeft;
    }

    public int getInPaddingRight() {
        return this.textDraw.inPaddingRight;
    }

    public int getInnerColor() {
        return this.textDraw.inner_color;
    }

    public int getInnerDx() {
        return (int) this.textDraw.inner_dx;
    }

    public int getInnerDy() {
        return (int) this.textDraw.inner_dy;
    }

    public boolean getInnerEnabled() {
        return this.textDraw.inner_enabled;
    }

    public int getInnerRadius() {
        return (int) this.textDraw.inner_r;
    }

    public spansIntervals getItalics() {
        return this.textDraw.italicIds.copy();
    }

    public int getLetterSpacing() {
        return this.textDraw.getLetterSpace();
    }

    public int getLineSpacing() {
        return this.textDraw.spacing;
    }

    public Typeface getMainFont() {
        interval lastAttr = this.textDraw.fontsIds.getLastAttr();
        if (lastAttr != null) {
            return lastAttr.getFont().getTypeface();
        }
        return null;
    }

    public boolean getOuterGlowEnabled() {
        return this.outer_glow_enabled;
    }

    public int getOuterShadowColor() {
        return this.outer_shadow_color;
    }

    public boolean getOuterShadowEnabled() {
        return this.outer_shadow_enabled.booleanValue();
    }

    public int getOuter_shadow_color() {
        return this.outer_shadow_color;
    }

    public int getOuter_shadow_dx() {
        return this.outer_shadow_dx;
    }

    public int getOuter_shadow_dy() {
        return this.outer_shadow_dy;
    }

    public float getOuter_shadow_radius() {
        return this.outer_shadow_radius;
    }

    float getRenderScaleF() {
        return this.renderMode ? this.renderScaleF : 1.0f;
    }

    public int getShadow_3d_color() {
        return this.shadow_3d_color;
    }

    public int getShadow_3d_expand() {
        return this.shadow_3d_expand;
    }

    public int getShadow_3d_radius() {
        return this.shadow_3d_radius;
    }

    public int getShadow_3d_transparency() {
        return this.shadow_3d_transparency;
    }

    public int getStrokeColor() {
        return this.textDraw.strokeColor;
    }

    public boolean getStrokeEnabled() {
        return this.textDraw.stroke_enabled;
    }

    public int getStrokeFillType() {
        return this.textDraw.strokeFillType;
    }

    public GradientMaker.GradientFill getStrokeGradient() {
        return this.textDraw.strokeGradient;
    }

    public int getStrokeRadius() {
        return (int) this.textDraw.strokeWidth;
    }

    public int getTextAlign() {
        return this.textDraw.getGravity();
    }

    public boolean getTextJustify() {
        return this.textDraw.isJustifyAlign();
    }

    public int getTextOpacity() {
        return this.textOpacity;
    }

    public int getTextRotationX() {
        return this.textRotationX;
    }

    public int getTextRotationY() {
        return this.textRotationY;
    }

    public float getTextSize() {
        return this.textDraw.userTextSize;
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

    public spansIntervals getUnders() {
        return this.textDraw.underIds.copy();
    }

    public TextPaint getUsedTextPaint() {
        return this.textDraw.getPaint();
    }

    public float getZoomFactor() {
        return MainActivity.helperClass.getZoomFactor();
    }

    public void hideTemp() {
        if (!this.hidden) {
            this.tmpHidden = true;
            setHidden(true);
        }
    }

    void init(Context context) {
        this.paintSelected.setColor(-1);
        this.paintSelected.setStyle(Paint.Style.STROKE);
        this.paintSelected.setStrokeWidth(commonFuncs.dpToPx(1));
        this.paintSelectedBorder.setColor(Color.argb(70, 0, 0, 0));
        this.paintSelectedBorder.setStyle(Paint.Style.STROKE);
        this.paintSelectedBorder.setStrokeWidth(commonFuncs.dpToPx(2));
        this.paintSelectedBg.setColor(Color.argb(40, 255, 255, 255));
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
        this.textDraw = new CustomTextView(context, Math.max(MainActivity.helperClass.getContainerHeight(), MainActivity.helperClass.getContainerWidth()) * 2);
        this.textDraw.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
        this.textDraw.setTypeface(Typeface.DEFAULT);
        this.mMatrix = new Matrix();
        this.paint = new Paint();
    }

    @Override // android.view.View
    public void invalidate() {
        if (!this.frozen) {
            super.invalidate();
            invalidateParent();
        }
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

    public boolean isEmbossEnabled() {
        return this.EmbossEnabled;
    }

    public boolean isEmbossIncludeStroke() {
        return this.EmbossIncludeStroke;
    }

    public boolean isHidden() {
        return this.hidden;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean hasOuterShadowForClip() {
        return this.outer_shadow_enabled.booleanValue() || this.shadow_3d_enabled;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public boolean isLayerHidden() {
        return this.hidden;
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public void getLocalRenderBounds(RectF rectF, boolean includeOuterShadow) {
        rectF.set(0.0f, 0.0f, this.textWidth, this.textHeight);
        if (this.perspectiveEnabled && !this.tempDisablePerspective) {
            rectF.union(this.perspectivePoint1.x * this.textWidth, this.perspectivePoint1.y * this.textHeight);
            rectF.union(this.perspectivePoint2.x * this.textWidth, this.perspectivePoint2.y * this.textHeight);
            rectF.union(this.perspectivePoint3.x * this.textWidth, this.perspectivePoint3.y * this.textHeight);
            rectF.union(this.perspectivePoint4.x * this.textWidth, this.perspectivePoint4.y * this.textHeight);
        }
        if (this.isBackgroundEnabled) {
            rectF.union(-this.background_addHorizontalL, -this.background_addVerticalT, this.textWidth + this.background_addHorizontalR, this.textHeight + this.background_addVerticalB);
        }
        if (this.reflectionEnabled) {
            rectF.union(0.0f, this.textHeight + this.reflection_dy, this.textWidth, (this.textHeight * 2) + this.reflection_dy);
        }
        if (includeOuterShadow && this.outer_shadow_enabled.booleanValue()) {
            int pad = this.outer_shadow_padding;
            rectF.union(this.outer_shadow_dx - pad, this.outer_shadow_dy - pad, this.textWidth + this.outer_shadow_dx + pad, this.textHeight + this.outer_shadow_dy + pad);
        }
        if (this.threeDEnabled) {
            float depthPad = Math.max(1, commonFuncs.dpToPxInt(this.threeDDepth));
            rectF.inset(-depthPad, -depthPad);
            if (this.shadow_3d_enabled) {
                float sPad = this.shadow_3d_radius + commonFuncs.dpToPxInt(this.shadow_3d_expand) + depthPad;
                rectF.inset(-sPad, -sPad);
            }
        }
        if (this.textRotationX != 0 || this.textRotationY != 0) {
            float margin = Math.max(this.textWidth, this.textHeight) * 0.25f;
            rectF.inset(-margin, -margin);
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent
    public void drawSelectionOverlay(Canvas canvas) {
        if (this.isSelected && !this.renderMode) {
            canvas.drawRect(0.0f, 0.0f, this.textWidth, this.textHeight, this.paintSelectedBg);
            canvas.drawRect(0.0f, 0.0f, this.textWidth, this.textHeight, this.paintSelectedBorder);
            canvas.drawRect(0.0f, 0.0f, this.textWidth, this.textHeight, this.paintSelected);
        }
        drawHandles(canvas);
    }

    public boolean isLocked() {
        return this.locked;
    }

    public boolean isNeverEdited() {
        return this.neverEdited;
    }

    boolean isNotVisible() {
        boolean z = false;
        if (!MainActivity.helperClass.safetyCheck()) {
            return false;
        }
        Rect rect = new Rect(0, 0, MainActivity.helperClass.getContainerWidth(), MainActivity.helperClass.getContainerHeight());
        Point point = new Point(getLeft(), getTop());
        Point point2 = new Point(getLeft(), getBottom());
        Point point3 = new Point(getRight(), getTop());
        Point point4 = new Point(getRight(), getBottom());
        if (!rect.contains(point.x, point.y) && !rect.contains(point2.x, point2.y) && !rect.contains(point3.x, point3.y) && !rect.contains(point4.x, point4.y)) {
            z = true;
        }
        return z;
    }

    public boolean isPerspectiveEnabled() {
        return this.perspectiveEnabled;
    }

    @Override // android.view.View
    public boolean isSelected() {
        return this.isSelected;
    }

    public boolean isShadow_3d_enabled() {
        return this.shadow_3d_enabled;
    }

    public boolean isSpaceWords() {
        return this.textDraw.isWordSpacing();
    }

    public boolean isTextOpacityShadowInclude() {
        return this.textOpacityShadowInclude;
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

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        int i = this.textWidth;
        if (i <= 0) {
            i = 1;
        }
        this.textWidth = i;
        int i2 = this.textHeight;
        if (i2 <= 0) {
            i2 = 1;
        }
        this.textHeight = i2;
        this.viewCenter.set(this.textWidth * 0.5f, this.textHeight * 0.5f);
        int iMax = Math.max(1, commonFuncs.dpToPxInt(this.threeDDepth));
        updateHandlePos();
        this.paint.setAntiAlias(true);
        this.paint.setDither(true);
        this.paint.setStrokeJoin(Paint.Join.ROUND);
        this.paint.setStrokeWidth(1.0f);
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setColor(Color.parseColor("#40FFFFFF"));
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setColor(Color.parseColor("#007de3"));
        CustomTextView customTextView = this.textDraw;
        customTextView.layout(0, 0, this.textWidth + customTextView.getPaddingRight(), this.textHeight);
        canvas.save();
        if (this.perspectiveEnabled && !this.tempDisablePerspective) {
            Matrix matrix = new Matrix();
            int i3 = this.textWidth;
            int i4 = this.textHeight;
            matrix.setPolyToPoly(new float[]{0.0f, 0.0f, i3, 0.0f, i3, i4, 0.0f, i4}, 0, new float[]{this.perspectivePoint1.x * this.textWidth, this.perspectivePoint1.y * this.textHeight, this.perspectivePoint2.x * this.textWidth, this.perspectivePoint2.y * this.textHeight, this.perspectivePoint3.x * this.textWidth, this.perspectivePoint3.y * this.textHeight, this.perspectivePoint4.x * this.textWidth, this.perspectivePoint4.y * this.textHeight}, 0, 4);
            canvas.concat(matrix);
        }
        Camera camera = new Camera();
        camera.rotateY(clipAngle(this.textRotationY));
        camera.rotateX(clipAngle(this.textRotationX));
        Camera camera2 = new Camera();
        camera2.rotateY(clipAngle(this.textRotationY));
        camera2.rotateX(clipAngle(this.textRotationX));
        float f = iMax;
        camera2.translate(0.0f, 0.0f, f);
        canvas.save();
        applyCamera(canvas, camera);
        if (this.isBackgroundEnabled && !this.hidden && !this.shadowOnlyForClip) {
            Paint paint = new Paint(1);
            paint.setDither(true);
            paint.setStyle(Paint.Style.FILL);
            RectF rectF = new RectF(-this.background_addHorizontalL, -this.background_addVerticalT, this.textWidth + this.background_addHorizontalR, this.textHeight + this.background_addVerticalB);
            int i5 = this.background_fill_type;
            if (i5 == 1) {
                paint.setColor(this.background_color);
                if (Color.alpha(this.background_color) == 255) {
                    applyAlphaToPaint(paint);
                }
            } else if (i5 == 2) {
                paint.setShader(this.background_usedGradient.getShader(rectF));
                if (!this.background_usedGradient.hasAlpha()) {
                    applyAlphaToPaint(paint);
                }
            }
            if (this.threeDEnabled) {
                canvas.restore();
                canvas.save();
                applyCamera(canvas, camera2);
            }
            int i6 = this.background_border_radius;
            canvas.drawRoundRect(rectF, i6, i6, paint);
            if (this.threeDEnabled) {
                canvas.restore();
                canvas.save();
                applyCamera(canvas, camera);
            }
        }
        if (this.textureSrc.checkValid() && this.textureBmb == null) {
            loadTexture();
        }
        if (this.textureBmb == null || !this.textureSrc.checkValid()) {
            this.textDraw.setTextureShader(null);
        } else {
            BitmapShader bitmapShader = new BitmapShader(this.textureBmb, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
            Matrix matrix2 = new Matrix();
            float width = this.textWidth / this.textureBmb.getWidth();
            float height = this.textHeight / this.textureBmb.getHeight();
            if (this.textureMaintainAspect) {
                matrix2.preScale(width, height);
            } else {
                matrix2.preScale(Math.min(width, height), Math.min(width, height));
            }
            int i7 = this.textureScale;
            matrix2.postScale(i7 / 10.0f, i7 / 10.0f);
            bitmapShader.setLocalMatrix(matrix2);
            this.textDraw.setTextureShader(bitmapShader);
        }
        boolean shouldRebuildCache = (this.need_redraw && this.dragID != this.DRAG_ID_WHOLE) || (this.renderMode && !(this.suppressShadowForClip && this.bitmap_cache != null && !this.bitmap_cache.isRecycled()));
        if (shouldRebuildCache) {
            this.bitmap_cache = Bitmap.createBitmap((int) (this.textWidth * getRenderScaleF()), (int) (this.textHeight * getRenderScaleF()), Bitmap.Config.ARGB_8888);
            this.tmpCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
            this.tmpCanvas.setBitmap(this.bitmap_cache);
            this.tmpCanvas.save();
            this.tmpCanvas.scale(getRenderScaleF(), getRenderScaleF());
            this.paint.setFilterBitmap(true);
            this.paint.setDither(true);
            this.textDraw.setMaskFilter(getCurrEmbossEffect());
            this.textDraw.setIncludeEmbossInStroke(isEmbossIncludeStroke());
            CustomTextView customTextView2 = this.textDraw;
            customTextView2.gradient_bounds = null;
            if (this.fill_type == 2) {
                customTextView2.removeColorSpans();
            }
            this.textDraw.drawMaskListener = null;
            if (this.bezierMaskEnabled) {
                if (this.bezierMaskPath == null) {
                    recreateBezierMaskPath();
                }
                if (this.bezierMaskPath != null && commonFuncs.isValidRect(this.bezierMaskRect)) {
                    final Paint paint2 = new Paint(1);
                    paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
                    this.textDraw.drawMaskListener = new CustomTextView.onFinishDraw() { // from class: com.imaginstudio.imagetools.pixellab.TextObject.TextComponent.1
                        @Override // com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView.onFinishDraw
                        public void done(Canvas canvas2) {
                            canvas2.save();
                            canvas2.scale(TextComponent.this.textWidth / TextComponent.this.bezierMaskRect.width(), TextComponent.this.textHeight / TextComponent.this.bezierMaskRect.height());
                            canvas2.translate(-TextComponent.this.bezierMaskRect.left, -TextComponent.this.bezierMaskRect.top);
                            if (TextComponent.this.bezierMaskIn) {
                                Iterator it = TextComponent.this.bezierMaskPath.iterator();
                                while (it.hasNext()) {
                                    canvas2.drawPath((Path) it.next(), paint2);
                                }
                            } else {
                                canvas2.drawPath(commonFuncs.invertPath((ArrayList<Path>) TextComponent.this.bezierMaskPath, TextComponent.this.bezierMaskRect.left, TextComponent.this.bezierMaskRect.top, TextComponent.this.bezierMaskRect.right, TextComponent.this.bezierMaskRect.bottom), paint2);
                            }
                            canvas2.restore();
                        }
                    };
                }
            }
            this.textDraw.draw(this.tmpCanvas);
            if (this.bitmap_cache != null && (this.fill_type == 2 || ((this.threeDEnabled && this.threeDDepthFillType == 2) || ((this.textDraw.stroke_enabled && this.textDraw.strokeFillType == 2) || this.reflectionEnabled || this.shadow_3d_enabled)))) {
                this.top_padding = getBitmapTopPadding(this.bitmap_cache);
                this.bottom_padding = getBitmapBottomPadding(this.bitmap_cache);
            }
            Rect rect = new Rect(0, 0, this.textWidth, this.textHeight);
            if (this.bitmap_cache != null && (this.fill_type == 2 || ((this.threeDEnabled && this.threeDDepthFillType == 2) || (this.textDraw.stroke_enabled && this.textDraw.strokeFillType == 2)))) {
                rect = new Rect(this.textDraw.getPaddingLeft(), (int) (this.top_padding / getRenderScaleF()), ((int) (this.bitmap_cache.getWidth() / getRenderScaleF())) - this.textDraw.getPaddingRight(), (int) ((this.bitmap_cache.getHeight() - this.bottom_padding) / getRenderScaleF()));
                if (this.fill_type == 2 || this.textDraw.strokeFillType == 2) {
                    if (this.fill_type == 2) {
                        this.textDraw.setBlack();
                        this.textDraw.getPaint().setShader(this.usedGradient.getShader(rect));
                    }
                    if (this.textDraw.strokeFillType == 2) {
                        this.textDraw.gradient_bounds = new Rect(rect.left, rect.top, rect.right, rect.bottom);
                    }
                    this.tmpCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
                    this.textDraw.draw(this.tmpCanvas);
                }
            }
            this.textDraw.setIncludeEmbossInStroke(true);
            try {
                this.tmpCanvas.restore();
            } catch (IllegalStateException unused) {
            }
            if (this.threeDEnabled) {
                this.bitmap_3d_cache = Bitmap.createBitmap((int) (this.textWidth * getRenderScaleF()), (int) (this.textHeight * getRenderScaleF()), Bitmap.Config.ARGB_8888);
                Canvas canvas2 = new Canvas(this.bitmap_3d_cache);
                canvas2.scale(getRenderScaleF(), getRenderScaleF());
                canvas2.drawColor(0, PorterDuff.Mode.CLEAR);
                int color = this.textDraw.getPaint().getColor();
                boolean strokeEnabled = getStrokeEnabled();
                if (!this.threeDStokeInclude) {
                    this.textDraw.stroke_enabled = false;
                }
                this.textDraw.setMaskFilter(getCurr3DEmbossEffect());
                if (!this.threeDDepthColorAutomatic) {
                    this.textDraw.removeColorSpans();
                    this.textDraw.setTextureShader(null);
                    int i8 = this.threeDDepthFillType;
                    if (i8 == 1) {
                        CustomTextView customTextView3 = this.textDraw;
                        customTextView3.tmp_drawing3DDepth = true;
                        customTextView3.getPaint().setShader(null);
                        this.textDraw.setTextColor(this.threeDDepthColorFill);
                        this.textDraw.getPaint().setColor(this.threeDDepthColorFill);
                    } else if (i8 == 2) {
                        this.textDraw.getPaint().setShader(this.threeDDepthGradientFill.getShader(rect));
                    }
                }
                this.textDraw.draw(canvas2);
                this.textDraw.tmp_drawing3DDepth = false;
                restoreTextStyle(color, strokeEnabled);
                this.bitmap_3d_cache = blurMask(this.bitmap_3d_cache);
            }
            this.textDraw.drawMaskListener = null;
            if (this.outer_shadow_enabled.booleanValue()) {
                this.bitmap_shadow_outer = updateOuter_Shadow(this.bitmap_cache, getRenderScaleF());
            }
            if (this.shadow_3d_enabled) {
                this.left_padding = getBitmapLeftPadding(this.bitmap_cache);
                this.right_padding = getBitmapRightPadding(this.bitmap_cache);
                this.bitmap_shadow_3d = createShadow3d((int) (this.textWidth - ((this.left_padding + this.right_padding) / getRenderScaleF())), iMax, getRenderScaleF());
            }
            if (this.reflectionEnabled) {
                this.bitmap_cache_reflection = flipBitmap(this.bitmap_cache);
                if (this.outer_shadow_enabled.booleanValue()) {
                    this.bitmap_shadow_outer_reflection = flipBitmap(this.bitmap_shadow_outer);
                }
            }
            this.textDraw.setMaskFilter(null);
            this.need_redraw = false;
        }
        if (!this.hidden) {
            if (this.shadow_3d_enabled && !this.suppressShadowForClip) {
                draw3dShadow(canvas, camera, iMax, getRenderScaleF());
            }
            if (this.threeDEnabled) {
                Paint paint3 = new Paint();
                paint3.setAntiAlias(true);
                paint3.setDither(true);
                paint3.setFilterBitmap(true);
                applyAlphaToPaint(paint3);
                paint3.setColorFilter(new PorterDuffColorFilter(Color.argb((int) ((this.threeDDepthDarken / 100.0f) * 220.0f), 0, 0, 0), PorterDuff.Mode.SRC_ATOP));
                float fMax = 1.0f / Math.max(this.threeDQuality, 1);
                int iCeil = (int) Math.ceil(f / fMax);
                Rect rect2 = new Rect(0, 0, this.bitmap_3d_cache.getWidth(), this.bitmap_3d_cache.getHeight());
                Rect rect3 = new Rect(0, 0, this.textWidth, this.textHeight);
                int i9 = this.threeDViewType;
                if (i9 == 1) {
                    canvas.restore();
                    if (this.outer_shadow_enabled.booleanValue() && !this.suppressShadowForClip && this.bitmap_shadow_outer != null) {
                        canvas.save();
                        applyCamera(canvas, camera2);
                        Paint paint4 = new Paint();
                        paint4.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                        paint4.setFilterBitmap(true);
                        paint4.setDither(true);
                        paint4.setAlpha(Color.alpha(this.outer_shadow_color));
                        if (isTextOpacityShadowInclude()) {
                            applyAlphaToPaint(paint4);
                        }
                        canvas.save();
                        canvas.translate(this.outer_shadow_dx, this.outer_shadow_dy);
                        Bitmap bitmap = this.bitmap_shadow_outer;
                        Rect rect4 = new Rect(0, 0, bitmap.getWidth(), this.bitmap_shadow_outer.getHeight());
                        int i10 = this.outer_shadow_padding;
                        canvas.drawBitmap(bitmap, rect4, new Rect(-i10, -i10, this.textWidth + i10, this.textHeight + i10), paint4);
                        canvas.restore();
                        canvas.restore();
                    }
                    if (!this.shadowOnlyForClip) {
                        for (int i11 = 0; i11 < iCeil; i11++) {
                            canvas.save();
                            camera2.translate(0.0f, 0.0f, fMax * (-1.0f));
                            applyCamera(canvas, camera2);
                            canvas.drawBitmap(this.bitmap_3d_cache, rect2, rect3, paint3);
                            canvas.restore();
                        }
                    }
                    canvas.save();
                    applyCamera(canvas, camera);
                } else if (i9 == 3) {
                    canvas.save();
                    PointF pointF = new PointF(((float) Math.cos(Math.toRadians(this.threeDObliqueAngle))) * f, ((float) Math.sin(Math.toRadians(this.threeDObliqueAngle))) * (-1.0f) * f);
                    PointF pointFInvertVector = invertVector(divideVector(pointF, iCeil));
                    canvas.translate(pointF.x, pointF.y);
                    if (this.outer_shadow_enabled.booleanValue() && !this.suppressShadowForClip && this.bitmap_shadow_outer != null) {
                        Paint paint5 = new Paint();
                        paint5.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                        paint5.setFilterBitmap(true);
                        paint5.setAlpha(Color.alpha(this.outer_shadow_color));
                        if (isTextOpacityShadowInclude()) {
                            applyAlphaToPaint(paint5);
                        }
                        paint5.setDither(true);
                        canvas.save();
                        canvas.translate(this.outer_shadow_dx, this.outer_shadow_dy);
                        Bitmap bitmap2 = this.bitmap_shadow_outer;
                        Rect rect5 = new Rect(0, 0, bitmap2.getWidth(), this.bitmap_shadow_outer.getHeight());
                        int i12 = this.outer_shadow_padding;
                        canvas.drawBitmap(bitmap2, rect5, new Rect(-i12, -i12, this.textWidth + i12, this.textHeight + i12), paint5);
                        canvas.restore();
                    }
                    if (!this.shadowOnlyForClip) {
                        for (int i13 = 0; i13 < iCeil; i13++) {
                            canvas.translate(pointFInvertVector.x, pointFInvertVector.y);
                            canvas.drawBitmap(this.bitmap_3d_cache, (Rect) null, rect3, paint3);
                        }
                    }
                    canvas.restore();
                }
            }
            if (this.reflectionEnabled && !this.threeDEnabled) {
                canvas.save();
                canvas.translate(0.0f, ((this.bitmap_cache.getHeight() - (this.bottom_padding * 2)) / getRenderScaleF()) + this.reflection_dy);
                if (this.outer_shadow_enabled.booleanValue() && !this.suppressShadowForClip && this.bitmap_shadow_outer_reflection != null && this.bitmap_shadow_outer != null) {
                    Paint paint6 = new Paint();
                    paint6.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                    paint6.setFilterBitmap(true);
                    paint6.setDither(true);
                    paint6.setAlpha(Color.alpha(this.outer_shadow_color));
                    if (isTextOpacityShadowInclude()) {
                        applyAlphaToPaint(paint6);
                    }
                    canvas.save();
                    canvas.translate(this.outer_shadow_dx, this.outer_shadow_dy);
                    Bitmap bitmap3 = this.bitmap_shadow_outer_reflection;
                    Rect rect6 = new Rect(0, 0, this.bitmap_shadow_outer.getWidth(), this.bitmap_shadow_outer.getHeight());
                    int i14 = this.outer_shadow_padding;
                    canvas.drawBitmap(bitmap3, rect6, new Rect(-i14, -i14, this.textWidth + i14, this.textHeight + i14), paint6);
                    canvas.restore();
                }
                canvas.restore();
            }
            this.paint.setColorFilter(null);
            this.paint.setXfermode(null);
            this.paint.setFilterBitmap(true);
            if (this.outer_shadow_enabled.booleanValue() && !this.threeDEnabled && !this.suppressShadowForClip && this.bitmap_shadow_outer != null) {
                Paint paint7 = new Paint();
                paint7.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                paint7.setAlpha(Color.alpha(this.outer_shadow_color));
                paint7.setFilterBitmap(true);
                paint7.setDither(true);
                if (isTextOpacityShadowInclude()) {
                    applyAlphaToPaint(paint7);
                }
                canvas.save();
                canvas.translate(this.outer_shadow_dx, this.outer_shadow_dy);
                Bitmap bitmap4 = this.bitmap_shadow_outer;
                Rect rect7 = new Rect(0, 0, bitmap4.getWidth(), this.bitmap_shadow_outer.getHeight());
                int i15 = this.outer_shadow_padding;
                canvas.drawBitmap(bitmap4, rect7, new Rect(-i15, -i15, this.textWidth + i15, this.textHeight + i15), paint7);
                canvas.restore();
            }
            if (this.shadowOnlyForClip) {
                canvas.restore();
                canvas.restore();
                return;
            }
            if (this.reflectionEnabled) {
                canvas.save();
                canvas.translate(0.0f, ((this.bitmap_cache.getHeight() - (this.bottom_padding * 2)) / getRenderScaleF()) + this.reflection_dy);
                this.paint.setFilterBitmap(true);
                this.paint.setDither(true);
                applyAlphaToPaint(this.paint);
                canvas.drawBitmap(this.bitmap_cache_reflection, new Rect(0, 0, this.bitmap_cache.getWidth(), this.bitmap_cache.getHeight()), new Rect(0, 0, this.textWidth, this.textHeight), this.paint);
                resetAlphaToPaint(this.paint);
                canvas.restore();
            }
            this.paint.setFilterBitmap(true);
            this.paint.setDither(true);
            this.paint.setAntiAlias(true);
            applyAlphaToPaint(this.paint);
            canvas.drawBitmap(this.bitmap_cache, (Rect) null, new Rect(0, 0, this.textWidth, this.textHeight), this.paint);
            resetAlphaToPaint(this.paint);
        }
        canvas.restore();
        canvas.restore();
        if (this.shadowOnlyForClip || this.suppressSelectionOverlay) {
            return;
        }
        if (this.isSelected && !this.renderMode) {
            canvas.drawRect(0.0f, 0.0f, this.textWidth, this.textHeight, this.paintSelectedBg);
            canvas.drawRect(0.0f, 0.0f, this.textWidth, this.textHeight, this.paintSelectedBorder);
            canvas.drawRect(0.0f, 0.0f, this.textWidth, this.textHeight, this.paintSelected);
        }
        drawHandles(canvas);
    }

    @Override // android.view.View
    protected void onMeasure(int i, int i2) {
        this.textDraw.measure(0, 0);
        this.textWidth = this.textDraw.getMeasuredWidth();
        this.textHeight = this.textDraw.getMeasuredHeight();
        setMeasuredDimension(this.textWidth, this.textHeight);
        setPivotX(this.textWidth / 2.0f);
        setPivotY(this.textHeight / 2.0f);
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
        if (this.frozen) {
            return;
        }
        super.postInvalidate(i, i2, i3, i4);
    }

    public void rearrange(int i, int i2, int i3, int i4) {
        if (i2 == 0 || i == 0) {
            return;
        }
        if (i3 == 0) {
            i3 = i;
        }
        if (i4 == 0) {
            i4 = i2;
        }
        float x = getX() / i3;
        float y = getY() / i4;
        setX(x * i);
        setY(y * i2);
    }

    public void relativeScale(float f) {
        setTextSize(getTextSize() * f);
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
            rotateText(this.angle);
        }
        invalidate();
    }

    public String returnText() {
        return this.textDraw.returnActualText();
    }

    public void rotate3d(int i, int i2) {
        this.textRotationX = i;
        this.textRotationY = i2;
        fullRedraw();
    }

    public void rotateText(int i) {
        rotateText(i, false);
    }

    public Bundle saveToBundle() {
        Bundle bundle = new Bundle();
        bundle.putString(appStateConstants.TEXT_REFERENCE, this.reference);
        bundle.putInt("shapeX", (int) getX());
        bundle.putInt("shapeY", (int) getY());
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        bundle.putInt(appStateConstants.TEXT_MAX_WIDTH, (int) this.textDraw.userMaxWidth);
        bundle.putString(appStateConstants.TEXT_TEXT_SIZE, String.valueOf(getTextSize()));
        bundle.putString(appStateConstants.TEXT_ROTATION, String.valueOf(this.angle));
        bundle.putBoolean(appStateConstants.OBJECT_HIDDEN, this.hidden);
        bundle.putBoolean(appStateConstants.OBJECT_LOCKED, this.locked);
        bundle.putBoolean(appStateConstants.OBJECT_CLIPPED, this.isClipped);
        if (this.groupId != null && !this.groupId.isEmpty()) {
            bundle.putString(appStateConstants.OBJECT_GROUP_ID, this.groupId);
        }
        bundle.putString(appStateConstants.TEXT_TEXT_STRING, returnText());
        bundle.putBundle(appStateConstants.TEXT_TEXT_FONT, fontIntervalsToBundle(this.textDraw.fontsIds));
        bundle.putBundle(appStateConstants.TEXT_BOLD, styleIntervalsToBundle(this.textDraw.boldIds));
        bundle.putBundle(appStateConstants.TEXT_ITALIC, styleIntervalsToBundle(this.textDraw.italicIds));
        bundle.putBundle(appStateConstants.TEXT_UNDER, styleIntervalsToBundle(this.textDraw.underIds));
        bundle.putInt(appStateConstants.TEXT_ALIGNMENT, getTextAlign());
        bundle.putInt(appStateConstants.TEXT_LETTER_SPACING, getLetterSpacing());
        bundle.putBoolean(appStateConstants.TEXT_LETTER_SPACE_WORDS, this.textDraw.isWordSpacing());
        bundle.putBoolean(appStateConstants.TEXT_JUSTIFY, getTextJustify());
        bundle.putInt(appStateConstants.TEXT_LINE_SPACING, getLineSpacing());
        bundle.putBoolean(appStateConstants.TEXT_BG_ENABLED, getBackground_enabled());
        bundle.putInt(appStateConstants.TEXT_BG_COLOR, this.background_color);
        bundle.putString(appStateConstants.TEXT_BG_GRADIENT_V2, this.background_usedGradient.convertToStringV2());
        bundle.putInt(appStateConstants.TEXT_BG_FILL_TYPE, this.background_fill_type);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_LEFT, (int) this.background_addHorizontalL);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_RIGHT, (int) this.background_addHorizontalR);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_TOP, (int) this.background_addVerticalT);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_BOTTOM, (int) this.background_addVerticalB);
        bundle.putInt(appStateConstants.TEXT_BG_BORDER_RADIUS, this.background_border_radius);
        bundle.putBoolean(appStateConstants.TEXT_STROKE_ENABLED, getStrokeEnabled());
        bundle.putString(appStateConstants.TEXT_STROKE_WIDTH, String.valueOf(this.textDraw.strokeWidth));
        bundle.putInt(appStateConstants.TEXT_STROKE_COLOR, getStrokeColor());
        bundle.putInt(appStateConstants.TEXT_STROKE_FILL_TYPE, getStrokeFillType());
        bundle.putString(appStateConstants.TEXT_STROKE_GRADIENT_V2, getStrokeGradient().convertToStringV2());
        bundle.putBoolean(appStateConstants.TEXT_INNER_ENABLED, getInnerEnabled());
        bundle.putString(appStateConstants.TEXT_INNER_RADIUS, String.valueOf(this.textDraw.inner_r));
        bundle.putInt(appStateConstants.TEXT_INNER_COLOR, getInnerColor());
        bundle.putString(appStateConstants.TEXT_INNER_DX, String.valueOf(this.textDraw.inner_dx));
        bundle.putString(appStateConstants.TEXT_INNER_DY, String.valueOf(this.textDraw.inner_dy));
        bundle.putBoolean(appStateConstants.TEXT_OUTER_ENABLED, getOuterShadowEnabled());
        bundle.putBoolean(appStateConstants.TEXT_OUTER_GLOW_ENABLED, getOuterGlowEnabled());
        bundle.putString(appStateConstants.TEXT_OUTER_RADIUS, String.valueOf(this.outer_shadow_radius));
        bundle.putInt(appStateConstants.TEXT_OUTER_COLOR, getOuterShadowColor());
        bundle.putInt(appStateConstants.TEXT_OUTER_DX, this.outer_shadow_dx);
        bundle.putInt(appStateConstants.TEXT_OUTER_DY, this.outer_shadow_dy);
        bundle.putInt(appStateConstants.TEXT_ROTATION_X, this.textRotationX);
        bundle.putInt(appStateConstants.TEXT_ROTATION_Y, this.textRotationY);
        bundle.putBundle(appStateConstants.TEXT_TEXT_COLOR, colorIntervalsToBundle(this.textDraw.colorIds));
        bundle.putBoolean(appStateConstants.TEXT_EMBOSS_ENABLED, isEmbossEnabled());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_INTENSITY, getEmbossIntensity());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_AMBIENT, getEmbossAmbient());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_HARDNESS, getEmbossHardness());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_BEVEL, getEmbossBevel());
        bundle.putBoolean(appStateConstants.TEXT_EMBOSS_INCLUDE_STROKE, isEmbossIncludeStroke());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_ENABLED, isThreeDEnabled());
        bundle.putInt(appStateConstants.TEXT_THREE_D_VIEW_TYPE, getThreeDViewType());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH, getThreeDDepth());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill());
        bundle.putString(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_V2, getThreeDDepthGradientFill().convertToStringV2());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude());
        bundle.putInt(appStateConstants.TEXT_THREE_D_OBLIQUE_ANGLE, getThreeDObliqueAngle());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled());
        bundle.putInt(appStateConstants.TEXT_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity());
        bundle.putInt(appStateConstants.TEXT_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow());
        bundle.putInt(appStateConstants.TEXT_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness());
        bundle.putInt(appStateConstants.TEXT_OPACITY, getTextOpacity());
        bundle.putBoolean(appStateConstants.TEXT_OPACITY_SHADOW_INCLUDE, isTextOpacityShadowInclude());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_SHADOW_ENABLED, isShadow_3d_enabled());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_COLOR, getShadow_3d_color());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_TRANSPARENCY, getShadow_3d_transparency());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_BLUR, getShadow_3d_radius());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_EXPAND, getShadow_3d_expand());
        bundle.putBoolean(appStateConstants.TEXT_PERSPECTIVE_ENABLED, isPerspectiveEnabled());
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f));
        bundle.putString(appStateConstants.TEXT_TEXT_GRADIENT_V2, this.usedGradient.convertToStringV2());
        bundle.putInt(appStateConstants.TEXT_TEXT_FILL_TYPE, this.fill_type);
        bundle.putInt(appStateConstants.TEXT_TEXT_CURVE, getCurve());
        bundle.putBoolean(appStateConstants.TEXT_REFLECTION_ENABLED, this.reflectionEnabled);
        bundle.putInt(appStateConstants.TEXT_REFLECTION_OFFSET, this.reflection_dy);
        bundle.putBoolean(appStateConstants.TEXT_TEXTURE_IMAGE_SRC_V2, true);
        bundle.putBundle(appStateConstants.TEXT_TEXTURE_IMAGE_SRC, this.textureSrc.toBundle());
        bundle.putBundle(appStateConstants.TEXT_TEXTURE_IMAGE_CROP_INFO, CropInfo.makeBundle(this.texturePortion, this.textureInRot, false, this.textureFlipH, this.textureFlipV));
        bundle.putBoolean(appStateConstants.TEXT_TEXTURE_MAINTAIN_ASPECT, isTextureMaintainAspect());
        bundle.putInt(appStateConstants.TEXT_TEXTURE_SCALE, getTextureScale());
        bundle.putBoolean(appStateConstants.TEXT_BEZIER_MASK_ENABLED, this.bezierMaskEnabled);
        if (this.bezierMaskEnabled && this.bezierMaskBundle != null) {
            bundle.putBoolean(appStateConstants.TEXT_BEZIER_MASK_IN, this.bezierMaskIn);
            bundle.putBundle(appStateConstants.TEXT_BEZIER_MASK_DATA, this.bezierMaskBundle);
        }
        bundle.putInt(appStateConstants.TEXT_PADDING_LEFT, getInPaddingLeft());
        bundle.putInt(appStateConstants.TEXT_PADDING_RIGHT, getInPaddingRight());
        return bundle;
    }

    public void selectMe() {
        OnSelectEventListener onSelectEventListener = this.SelectListener;
        if (onSelectEventListener != null && !this.isSelected) {
            onSelectEventListener.onEvent_SelectText(this.assigned_id);
        }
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
        this.bezierMaskRect.set(getX(), getY(), getX() + this.textWidth, getY() + this.textHeight);
        fullRedraw();
    }

    public void setBold(int i, int i2) {
        this.textDraw.setBoldToSelection(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void setBolds(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.boldIds = spansintervals;
        }
    }

    public void setColorFill(int i) {
        setColorFill(i, 0, this.textDraw.getTextLength());
    }

    public void setColorFill(int i, int i2, int i3) {
        this.fill_type = 1;
        this.textDraw.getPaint().setShader(null);
        this.textDraw.setColorToSelection(i, i2, i3);
        this.textDraw.invalidate();
        fullRedraw();
    }

    public void setColors(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.fill_type = 1;
            this.textDraw.getPaint().setShader(null);
            this.textDraw.colorIds = spansintervals;
        }
    }

    public void setCurve(int i) {
        this.isCurved = i != 0;
        this.textDraw.setCurve(i);
        fullRedraw();
        requestLayout();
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

    public void setEmbossIncludeStroke(boolean z) {
        this.EmbossIncludeStroke = z;
        fullRedraw();
    }

    public void setFill_type(int i) {
        this.fill_type = i;
    }

    public void setFonts(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.fontsIds = spansintervals;
        }
    }

    public void setGradientFill(GradientMaker.GradientFill gradientFill) {
        this.fill_type = 2;
        this.usedGradient = gradientFill != null ? gradientFill.copy() : null;
        fullRedraw();
    }

    public void setHidden(boolean z) {
        boolean z2 = this.hidden;
        this.hidden = z;
        if (z2 != this.hidden) {
            invalidate();
            if (getParent() instanceof android.view.View) {
                ((android.view.View) getParent()).invalidate();
            }
        }
    }

    public void setInPadding(int i, int i2) {
        CustomTextView customTextView = this.textDraw;
        customTextView.inPaddingLeft = i;
        customTextView.inPaddingRight = i2;
        customTextView.updatePaddings();
        fullRedraw();
        requestLayout();
    }

    public void setInnerShadow(boolean z, float f, float f2, float f3, int i) {
        this.hasInnerShadow = z;
        this.textDraw.setInnerShadow(z, f, f2, f3, i);
        fullRedraw();
    }

    public void setItalic(int i, int i2) {
        this.textDraw.setItalicToSelection(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void setItalics(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.italicIds = spansintervals;
        }
    }

    public void setJustify(boolean z) {
        this.textDraw.setJustifyAlign(z);
        requestLayout();
        fullRedraw();
    }

    public void setLayersListener(OnTextNotifyLayers onTextNotifyLayers) {
        this.layersListener = onTextNotifyLayers;
    }

    public void setLetterSpacing(int i) {
        this.textDraw.setLetterSpace(i);
        fullRedraw();
        requestLayout();
    }

    public void setLineSpacing(int i) {
        this.textDraw.setLineSpacing(i, 1.0f);
        this.textDraw.spacing = i;
        requestLayout();
        fullRedraw();
    }

    public void setLocked(boolean z) {
        boolean z2 = this.hidden;
        this.locked = z;
        if (z2 != this.locked) {
            invalidate();
        }
    }

    public void setMax(float f) {
        float fMax;
        CustomTextView customTextView = this.textDraw;
        customTextView.userMaxWidth = f;
        if (f <= 0.0f) {
            customTextView.userMaxWidth = -1.0d;
            fMax = 2.1474836E9f;
        } else {
            fMax = Math.max(f, customTextView.getPaddingRight() + this.textDraw.getPaddingLeft());
        }
        this.textDraw.setMaxWidth((int) fMax);
        fullRedraw();
        requestLayout();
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

    @Deprecated
    public void setNewTextureSrc(String str) {
        if (str == null || str.isEmpty()) {
            this.textureSrc = new ImageSource();
        } else {
            this.textureSrc = new ImageSource(str);
        }
        this.textureBmb = null;
        fullRedraw();
    }

    public void setOuterShadow(boolean z, boolean z2, float f, int i, int i2, int i3) {
        this.outer_shadow_enabled = Boolean.valueOf(z);
        if (z) {
            this.outer_glow_enabled = z2;
            this.outer_shadow_radius = f;
            this.outer_shadow_color = i3;
            this.outer_shadow_dx = i;
            this.outer_shadow_dy = i2;
            this.outer_shadow_padding = (int) (Math.ceil(f) * 2.0d);
            if (f < 1.0f) {
                this.outer_shadow_padding = 0;
            }
        }
        fullRedraw();
    }

    public void setOuterShadowColor(int i) {
        this.outer_shadow_color = i;
        invalidate();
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

    public void setReflection(boolean z, int i) {
        this.reflectionEnabled = z;
        this.reflection_dy = i;
        fullRedraw();
    }

    public void setRenderMode(boolean z, float f) {
        this.renderMode = z;
        this.renderScaleF = f;
        unloadBitmaps();
        this.need_redraw = true;
    }

    public void setShadow3d(boolean z, int i, int i2, int i3, int i4) {
        this.shadow_3d_enabled = z;
        this.shadow_3d_color = i;
        this.shadow_3d_transparency = i2;
        this.shadow_3d_radius = i3;
        this.shadow_3d_expand = i4;
        fullRedraw();
    }

    public void setShadow_3d_color(int i) {
        this.shadow_3d_color = i;
        invalidate();
    }

    public void setShadow_3d_enabled(boolean z) {
        this.shadow_3d_enabled = z;
        fullRedrawUpdateParent();
    }

    public void setShadow_3d_expand(int i) {
        this.shadow_3d_expand = i;
        fullRedrawUpdateParent();
    }

    public void setShadow_3d_radius(int i) {
        this.shadow_3d_radius = i;
        fullRedrawUpdateParent();
    }

    public void setShadow_3d_transparency(int i) {
        this.shadow_3d_transparency = i;
        invalidate();
    }

    public void setSpaceWords(boolean z) {
        this.textDraw.setWordSpacing(z);
        fullRedraw();
        requestLayout();
    }

    public void setStroke(boolean z, float f, int i, int i2, GradientMaker.GradientFill gradientFill) {
        this.textDraw.setStrokeFill(z, f, i, i2, gradientFill);
        requestLayout();
        fullRedraw();
    }

    public void setText(String str, boolean z) {
        setText(str, z, -1);
    }

    public void setText(String str, boolean z, int i) {
        int iCountLines = countLines(this.textDraw.returnActualText());
        int lineCount = this.textDraw.getLineCount();
        this.textDraw.updateText(str, i);
        this.neverEdited = false;
        if (lineCount == iCountLines) {
            CustomTextView customTextView = this.textDraw;
            customTextView.userMaxWidth = -1.0d;
            customTextView.setMaxWidth(Integer.MAX_VALUE);
        }
        this.textDraw.measure(0, 0);
        this.textWidth = this.textDraw.getMeasuredWidth();
        this.textHeight = this.textDraw.getMeasuredHeight();
        if (z) {
            float containerWidth = MainActivity.helperClass.getContainerWidth() - getX();
            if (this.textWidth > containerWidth) {
                CustomTextView customTextView2 = this.textDraw;
                customTextView2.userMaxWidth = containerWidth;
                customTextView2.setMaxWidth((int) containerWidth);
            }
        }
        OnTextNotifyLayers onTextNotifyLayers = this.layersListener;
        if (onTextNotifyLayers != null) {
            onTextNotifyLayers.textChanged();
        }
        requestLayout();
        fullRedraw();
    }

    public void setTextAlign(int i) {
        this.textDraw.setGravity(i);
        requestLayout();
        fullRedraw();
    }

    public void setTextFont(Bundle bundle) {
        if (bundle != null) {
            setTextFont(bundleToFontIntervals(bundle));
        }
    }

    public void setTextFont(spansIntervals spansintervals) {
        this.textDraw.setFonts(spansintervals);
        requestLayout();
        fullRedraw();
    }

    public void setTextOpacity(int i) {
        this.textOpacity = i;
        invalidate();
    }

    public void setTextOpacityShadowInclude(boolean z) {
        this.textOpacityShadowInclude = z;
        invalidate();
    }

    public void setTextSize(float f) {
        if (f <= 0.0f) {
            f = 1.0f;
        }
        this.textDraw.updateTextSize(f);
        requestLayout();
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

    public void setTouchEventListener(OnSelectEventListener onSelectEventListener) {
        this.SelectListener = onSelectEventListener;
    }

    public void setUnderline(int i, int i2) {
        this.textDraw.setUnderToSelection(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void setUnders(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.underIds = spansintervals;
        }
    }

    int solidColor(int i) {
        return Color.argb(255, Color.red(i), Color.green(i), Color.blue(i));
    }

    Bundle styleIntervalsToBundle(spansIntervals spansintervals) {
        Bundle bundle = new Bundle();
        int i = 1;
        for (interval intervalVar : spansintervals.getIntervals()) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, intervalVar.getStart());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, intervalVar.getEnd());
            bundle.putBundle("interval" + i, bundle2);
            i++;
        }
        return bundle;
    }

    public void tempDisableRotations(boolean z, boolean z2, boolean z3) {
        this.tempDisablePerspective = z3;
        this.tempDisableRot = z;
        this.tempDisable3DRots = z2;
        if (this.tempDisableRot) {
            rotateText(this.angle);
        }
        invalidate();
    }

    public void toggleSelect(boolean z) {
        if (z != this.isSelected) {
            this.isSelected = z;
            OnTextNotifyLayers onTextNotifyLayers = this.layersListener;
            if (onTextNotifyLayers != null) {
                onTextNotifyLayers.selectionChanged(this.isSelected);
            }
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
        this.bitmap_cache = null;
        this.bitmap_shadow_outer = null;
        this.bitmap_shadow_3d = null;
        this.bitmap_shadow_outer_reflection = null;
        this.bitmap_cache_reflection = null;
        this.bitmap_3d_cache = null;
        this.need_redraw = true;
    }

    public void updateBackground(boolean z, int i, int i2, GradientMaker.GradientFill gradientFill, float f, float f2, float f3, float f4, int i3) {
        this.isBackgroundEnabled = z;
        if (this.isBackgroundEnabled) {
            this.background_fill_type = i;
            this.background_usedGradient = gradientFill != null ? gradientFill.copy() : null;
            this.background_color = i2;
            this.background_addHorizontalL = f;
            this.background_addHorizontalR = f2;
            this.background_addVerticalT = f3;
            this.background_addVerticalB = f4;
            this.background_border_radius = i3;
        }
        invalidate();
    }

    public Bitmap updateOuter_Shadow(Bitmap bitmap, float f) {
        Bitmap bitmapExtractAlpha;
        if (this.outer_shadow_radius < 1.0f) {
            return bitmap;
        }
        int i = this.textWidth;
        int i2 = this.outer_shadow_padding;
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap((int) ((i + (i2 * 2)) * f), (int) ((this.textHeight + (i2 * 2)) * f), Bitmap.Config.ARGB_8888);
        float f2 = this.outer_shadow_radius;
        float f3 = (f2 / 2.0f) * f;
        if (this.outer_glow_enabled) {
            int i3 = (int) f3;
            Bitmap bitmapAddPadding = addPadding(bitmap, i3);
            dilate(bitmapAddPadding, i3);
            bitmapExtractAlpha = bitmapAddPadding.extractAlpha();
        } else {
            f3 = f2 * f;
            bitmapExtractAlpha = bitmap.extractAlpha();
        }
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        Paint paint = new Paint();
        paint.setDither(true);
        paint.setAntiAlias(true);
        paint.setMaskFilter(new BlurMaskFilter(f3, BlurMaskFilter.Blur.NORMAL));
        Rect rect = new Rect(0, 0, bitmapExtractAlpha.getWidth(), bitmapExtractAlpha.getHeight());
        rect.offset((int) ((bitmapCreateBitmap.getWidth() / 2.0f) - rect.exactCenterX()), (int) ((bitmapCreateBitmap.getHeight() / 2.0f) - rect.exactCenterY()));
        canvas.drawBitmap(bitmapExtractAlpha, (Rect) null, rect, paint);
        return bitmapCreateBitmap;
    }

    public void updateSpans(boolean z) {
        this.textDraw.applySpans();
        if (!z) {
            this.textDraw.invalidate();
            fullRedraw();
        } else {
            this.textDraw.textUpdated();
            requestLayout();
            fullRedraw();
        }
    }

    public void visibilityCheck() {
        if (isNotVisible()) {
            makeMeVisible();
        }
    }
}
