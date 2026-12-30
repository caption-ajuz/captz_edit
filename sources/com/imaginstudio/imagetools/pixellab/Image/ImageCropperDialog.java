package com.imaginstudio.imagetools.pixellab.Image;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.RectF;
import android.os.Bundle;
import android.support.v7.widget.AppCompatCheckBox;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ZoomWidget;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton;
import com.imaginstudio.imagetools.pixellab.controls.widgets.aspectButton;

/* JADX INFO: loaded from: classes.dex */
public class ImageCropperDialog extends AlertDialog implements View.OnClickListener {
    int[] actualImSize;
    int[] actualImSizeCropped;
    private LinearLayout aspectButtonsHolder;
    private ImageButton cancelButton;
    private ImageButton circleButton;
    OnCropEventListener cropListener;
    private View dialogLayout;
    private ImageButton flipHButton;
    private ImageButton flipVButton;
    private Bitmap image;
    private ImageCropPreview imagePreview;
    private LinearLayout.LayoutParams lParamsAspectButtons;
    private ImageButton lockButton;
    private ImageButton maximizeButton;
    private ImageButton okButton;
    private ImageButton rotateCCWButton;
    private ImageButton rotateCWButton;
    private TextView sizeIndicator;
    AppCompatCheckBox useNewDims;
    ZoomButton zoomButton;
    private ZoomWidget zoomWidget;

    public interface OnCropEventListener {
        void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr);
    }

    public ImageCropperDialog(Context context, final ImageSource imageSource, final RectF rectF, final int i, final boolean z, final boolean z2, final boolean z3, final boolean z4, boolean z5) {
        super(context);
        this.actualImSizeCropped = new int[2];
        this.cropListener = null;
        this.dialogLayout = getLayoutInflater().inflate(R.layout.image_cropper_dialog, (ViewGroup) null);
        setView(this.dialogLayout);
        this.imagePreview = (ImageCropPreview) this.dialogLayout.findViewById(R.id.cropper_preview);
        this.imagePreview.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.3
            @Override // java.lang.Runnable
            public void run() {
                int w = ImageCropperDialog.this.imagePreview.getWidth();
                int h = ImageCropperDialog.this.imagePreview.getHeight();
                if (w > 0 && h > 0) {
                    ImageCropperDialog.this.loadImage(imageSource, w, h);
                    if (ImageCropperDialog.this.image != null) {
                        ImageCropperDialog.this.imagePreview.setImage(ImageCropperDialog.this.image, z2 ? rectF : new RectF(0.0f, 0.0f, 100.0f, 100.0f), i, z, z3, z4);
                    }
                } else {
                    ImageCropperDialog.this.imagePreview.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.3.1
                        @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
                        public void onGlobalLayout() {
                            int gw = ImageCropperDialog.this.imagePreview.getWidth();
                            int gh = ImageCropperDialog.this.imagePreview.getHeight();
                            if (gw <= 0 || gh <= 0) {
                                return;
                            }
                            ImageCropperDialog.this.imagePreview.getViewTreeObserver().removeOnGlobalLayoutListener(this);
                            ImageCropperDialog.this.loadImage(imageSource, gw, gh);
                            if (ImageCropperDialog.this.image != null) {
                                ImageCropperDialog.this.imagePreview.setImage(ImageCropperDialog.this.image, z2 ? rectF : new RectF(0.0f, 0.0f, 100.0f, 100.0f), i, z, z3, z4);
                            }
                        }
                    });
                }
            }
        });
        this.rotateCWButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_rot_cw);
        this.rotateCWButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.rotateImg(true);
            }
        });
        this.rotateCCWButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_rot_ccw);
        this.rotateCCWButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.5
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.rotateImg(false);
            }
        });
        this.okButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_ok);
        this.lockButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_lock);
        this.circleButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_circle);
        this.lockButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.toggleLockAspect(!ImageCropperDialog.this.imagePreview.lockAspect);
                ImageCropperDialog.this.lockButton.setSelected(ImageCropperDialog.this.imagePreview.lockAspect);
            }
        });
        this.circleButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.circularCrop = !ImageCropperDialog.this.imagePreview.circularCrop;
                ImageCropperDialog.this.imagePreview.invalidate();
                ImageCropperDialog.this.circleButton.setSelected(ImageCropperDialog.this.imagePreview.circularCrop);
            }
        });
        this.circleButton.setSelected(z);
        this.cancelButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_cancel);
        this.cancelButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.dismiss();
            }
        });
        this.maximizeButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_all);
        this.maximizeButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.9
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.maximize();
            }
        });
        this.flipHButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_flip_h);
        this.flipVButton = (ImageButton) this.dialogLayout.findViewById(R.id.crop_flip_v);
        this.flipHButton.setSelected(z3);
        this.flipVButton.setSelected(z4);
        this.flipHButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.10
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.flipH = !ImageCropperDialog.this.imagePreview.flipH;
                ImageCropperDialog.this.imagePreview.invalidate();
                ImageCropperDialog.this.flipHButton.setSelected(ImageCropperDialog.this.imagePreview.flipH);
            }
        });
        this.flipVButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.11
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                ImageCropperDialog.this.imagePreview.flipV = !ImageCropperDialog.this.imagePreview.flipV;
                ImageCropperDialog.this.imagePreview.invalidate();
                ImageCropperDialog.this.flipVButton.setSelected(ImageCropperDialog.this.imagePreview.flipV);
            }
        });
        this.aspectButtonsHolder = (LinearLayout) this.dialogLayout.findViewById(R.id.aspect_buttons_holder);
        this.lParamsAspectButtons = new LinearLayout.LayoutParams(commonFuncs.dpToPxInt(40), commonFuncs.dpToPxInt(40));
        LinearLayout.LayoutParams layoutParams = this.lParamsAspectButtons;
        int iDpToPxInt = commonFuncs.dpToPxInt(2);
        layoutParams.leftMargin = iDpToPxInt;
        layoutParams.topMargin = iDpToPxInt;
        layoutParams.bottomMargin = iDpToPxInt;
        layoutParams.rightMargin = iDpToPxInt;
        addAspect(1, 1);
        addAspect(16, 9);
        addAspect(4, 3);
        addAspect(3, 2);
        addAspect(9, 16);
        addAspect(3, 4);
        addAspect(2, 3);
        addAspect(4, 6);
        addAspect(6, 8);
        this.sizeIndicator = (TextView) this.dialogLayout.findViewById(R.id.newsize_indicator);
        this.imagePreview.setListener(new ImageCropPreview.OnCropPreviewAction() { // from class: com.imaginstudio.imagetools.pixellab.Image.-$$Lambda$ImageCropperDialog$_rWYoT7rhbl2ziIlhvx-f7vrbLY
            @Override // com.imaginstudio.imagetools.pixellab.Image.ImageCropPreview.OnCropPreviewAction
            public final void cropSizeChanged(float f, float f2, boolean z6) {
                ImageCropperDialog.this.lambda$new$0$ImageCropperDialog(f, f2, z6);
            }
        });
        this.zoomWidget = (ZoomWidget) this.dialogLayout.findViewById(R.id.cropper_zoomWidget);
        this.zoomWidget.setChild(this.imagePreview);
        this.imagePreview.setZoomWidget(this.zoomWidget);
        this.zoomButton = (ZoomButton) this.dialogLayout.findViewById(R.id.cropper_zoomButton);
        this.zoomWidget.setNotifyOnChange(this.zoomButton);
        this.zoomButton.setZoomListener(new ZoomButton.OnZoomEvent() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.12
            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.OnZoomEvent
            public void zoomReset() {
                ImageCropperDialog.this.zoomWidget.resetZoom(false);
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.OnZoomEvent
            public void zoomToggle(boolean z6) {
                ImageCropperDialog.this.zoomWidget.toggleZoom(z6);
            }
        });
        this.useNewDims = (AppCompatCheckBox) this.dialogLayout.findViewById(R.id.cropper_use_newdims);
        if (!z5) {
            this.sizeIndicator.setVisibility(8);
            this.useNewDims.setVisibility(8);
        }
        this.okButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.Image.-$$Lambda$ImageCropperDialog$zyUnKIouKDm2-l6fwji_A9S676s
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                ImageCropperDialog.this.lambda$new$1$ImageCropperDialog(view);
            }
        });
    }

    private void addAspect(int i, int i2) {
        aspectButton aspectbutton = new aspectButton(this.dialogLayout.getContext(), i, i2, this);
        aspectbutton.setBackgroundDrawable(this.dialogLayout.getResources().getDrawable(R.drawable.crop_button));
        this.aspectButtonsHolder.addView(aspectbutton, this.lParamsAspectButtons);
    }

    public /* synthetic */ void lambda$new$0$ImageCropperDialog(float f, float f2, boolean z) {
        int[] iArr = this.actualImSize;
        if (iArr != null) {
            int[] iArr2 = this.actualImSizeCropped;
            iArr2[0] = (int) ((f / 100.0f) * iArr[z ? 1 : 0]);
            iArr2[1] = (int) ((f2 / 100.0f) * iArr[!z ? 1 : 0]);
            this.sizeIndicator.setText(this.actualImSizeCropped[0] + "x" + this.actualImSizeCropped[1]);
        }
    }

    public /* synthetic */ void lambda$new$1$ImageCropperDialog(View view) {
        RectF cropBounds;
        if (this.cropListener != null && (cropBounds = this.imagePreview.getCropBounds()) != null && cropBounds.width() > 0.0f && cropBounds.height() > 0.0f) {
            this.cropListener.cropDone(cropBounds, this.imagePreview.getImageRotation(), this.imagePreview.circularCrop, this.imagePreview.flipH, this.imagePreview.flipV, this.useNewDims.isChecked() ? this.actualImSizeCropped : null);
        }
        dismiss();
    }

    void loadImage(ImageSource imageSource, int i, int i2) {
        try {
            if (imageSource != null && imageSource.checkValid()) {
                int targetW = i > 0 ? i : this.dialogLayout.getResources().getDisplayMetrics().widthPixels;
                int targetH = i2 > 0 ? i2 : this.dialogLayout.getResources().getDisplayMetrics().heightPixels;
                if (imageSource.getSourceType() == ImageSource.SourceType.local_file) {
                    this.actualImSize = commonFuncs.getDimensionsFromPath(imageSource.getPath());
                    if (this.actualImSize != null && this.actualImSize[0] > 0 && this.actualImSize[1] > 0) {
                        int sample = commonFuncs.getInSampleSize(this.actualImSize[0], this.actualImSize[1], targetW, targetH);
                        this.image = commonFuncs.getBitmapFromPath(imageSource.getPath(), Math.max(1, sample));
                        if (this.image == null && sample > 1) {
                            this.image = commonFuncs.getBitmapFromPath(imageSource.getPath(), 1);
                        }
                    }
                } else if (imageSource.getSourceType() == ImageSource.SourceType.assets) {
                    String path = imageSource.getPath();
                    if (imageSource.isAssetFolder()) {
                        path = path + "/" + getContext().getAssets().list(imageSource.getPath())[0];
                    }
                    this.actualImSize = commonFuncs.getDimensionsFromAssets(path, this.dialogLayout.getContext());
                    if (this.actualImSize != null && this.actualImSize[0] > 0 && this.actualImSize[1] > 0) {
                        int sample = commonFuncs.getInSampleSize(this.actualImSize[0], this.actualImSize[1], targetW, targetH);
                        this.image = commonFuncs.loadBitmapFromAsset(this.dialogLayout.getContext(), path, Math.max(1, sample));
                    }
                }
            }
            if (this.image == null) {
                Toast.makeText(this.dialogLayout.getContext(), "Error loading image", 0).show();
                dismiss();
            }
        } catch (Exception e) {
            Toast.makeText(this.dialogLayout.getContext(), "Error loading image", 0).show();
            dismiss();
        }
    }

    @Override // android.app.Dialog, android.content.DialogInterface
    public void dismiss() {
        if (this.imagePreview != null) {
            this.imagePreview.clearImage();
        }
        if (this.image != null && !this.image.isRecycled()) {
            this.image.recycle();
        }
        this.image = null;
        super.dismiss();
    }

    public void lockAspect(final boolean z) {
        ImageCropPreview imageCropPreview = this.imagePreview;
        if (imageCropPreview != null) {
            imageCropPreview.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.2
                @Override // java.lang.Runnable
                public void run() {
                    ImageCropperDialog.this.imagePreview.toggleLockAspect(z);
                }
            });
            this.lockButton.setSelected(z);
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        if (view instanceof aspectButton) {
            aspectButton aspectbutton = (aspectButton) view;
            ImageCropPreview imageCropPreview = this.imagePreview;
            if (imageCropPreview != null) {
                imageCropPreview.setAspectAndLock(aspectbutton.aspectX, aspectbutton.aspectY);
                this.lockButton.setSelected(this.imagePreview.lockAspect);
            }
        }
    }

    @Override // android.app.AlertDialog, android.app.Dialog
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (getWindow() != null) {
            getWindow().setLayout(-1, -1);
            getWindow().setFlags(1024, 1024);
        }
    }

    public void setAspectAndLock(final int i, final int i2) {
        ImageCropPreview imageCropPreview = this.imagePreview;
        if (imageCropPreview != null) {
            imageCropPreview.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.1
                @Override // java.lang.Runnable
                public void run() {
                    ImageCropperDialog.this.imagePreview.setAspectAndLock(i, i2);
                }
            });
            this.lockButton.setSelected(true);
        }
    }

    public void setCircularSupported(boolean z) {
        this.circleButton.setVisibility(z ? 0 : 8);
    }

    public void setCropListener(OnCropEventListener onCropEventListener) {
        this.cropListener = onCropEventListener;
    }
}
