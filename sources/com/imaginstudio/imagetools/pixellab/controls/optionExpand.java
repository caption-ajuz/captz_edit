package com.imaginstudio.imagetools.pixellab.controls;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.support.v4.app.Fragment;
import android.support.v4.content.ContextCompat;
import android.support.v4.view.ViewCompat;
import android.support.v7.widget.helper.ItemTouchHelper;
import android.util.Log;
import android.util.TypedValue;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.CompoundButton;
import android.widget.HorizontalScrollView;
import android.widget.ImageButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.ScrollView;
import android.widget.Toast;
import com.arasthel.asyncjob.AsyncJob;
import com.imaginstudio.imagetools.pixellab.AbstractComponent;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer;
import com.imaginstudio.imagetools.pixellab.ShapeObject.PerspectiveTool;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreator;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreatorRenderer;
import com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.appDefault;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.functions.interval;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.controls.functions.uniformScale;
import com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools;
import com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_toggle;
import com.imaginstudio.imagetools.pixellab.controls.widgets.preset_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.presets_holder;
import com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools;
import com.imaginstudio.imagetools.pixellab.controls.widgets.scrollableLinearLayout;
import com.imaginstudio.imagetools.pixellab.controls.widgets.section_title;
import com.imaginstudio.imagetools.pixellab.controls.widgets.seekArc_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textSelector;
import com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import com.imaginstudio.imagetools.pixellab.font.fontDialogFragment;
import com.imaginstudio.imagetools.pixellab.textContainer;
import com.imaginstudio.imagetools.pixellab.undo.History;
import com.imaginstudio.imagetools.pixellab.undo.HistoryType;
import info.hoang8f.android.segmented.SegmentedGroup;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class optionExpand extends Fragment {
    static final int STICKER_TYPE_EMOJI = 2;
    static final int STICKER_TYPE_PRO = 4;
    static final int STICKER_TYPE_STICKER = 1;
    private MainActivity callback;
    ImageButton cancelAbility;
    Runnable cancelAction;
    View.OnClickListener cancelButtonListener;
    LinearLayout controlsLayout;
    ImageButton doneAbility;
    View.OnClickListener doneButtonListener;
    int newShapeSize;
    Runnable positiveAction;
    ArrayList<String> references;
    ImageButton resetAbility;
    View v;
    boolean cancelled = false;
    int currentStickersJob = 1;

    /* JADX INFO: renamed from: com.imaginstudio.imagetools.pixellab.controls.optionExpand$1, reason: invalid class name */
    class AnonymousClass1 implements AsyncJob.OnBackgroundJob {
        final /* synthetic */ AssetManager val$assetManager;
        final /* synthetic */ String val$pathSuffix;
        final /* synthetic */ presets_holder val$presetsHolder;
        final /* synthetic */ int val$stickerType;

        AnonymousClass1(int i, AssetManager assetManager, String str, presets_holder presets_holderVar) {
            this.val$stickerType = i;
            this.val$assetManager = assetManager;
            this.val$pathSuffix = str;
            this.val$presetsHolder = presets_holderVar;
        }

        @Override // com.arasthel.asyncjob.AsyncJob.OnBackgroundJob
        public void doOnBackground() {
            String[] list = new String[0];
            try {
                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && this.val$stickerType == optionExpand.this.currentStickersJob) {
                    list = this.val$assetManager.list(this.val$pathSuffix);
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
            String[] strArr = list;
            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && this.val$stickerType == optionExpand.this.currentStickersJob) {
                for (String str : strArr) {
                    if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && this.val$stickerType == optionExpand.this.currentStickersJob) {
                        final String str2 = this.val$pathSuffix + "/" + str;
                        String[] list2 = new String[0];
                        try {
                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && this.val$stickerType == optionExpand.this.currentStickersJob) {
                                list2 = this.val$assetManager.list(str2);
                            }
                        } catch (IOException e2) {
                            e2.printStackTrace();
                        }
                        String str3 = "";
                        boolean z = false;
                        for (String str4 : list2) {
                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && this.val$stickerType == optionExpand.this.currentStickersJob && !z && str4.contains("thumb")) {
                                str3 = str2 + "/" + str4;
                                z = true;
                            }
                        }
                        if (!z) {
                            for (String str5 : list2) {
                                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && this.val$stickerType == optionExpand.this.currentStickersJob && !z && str5.contains("1")) {
                                    str3 = str2 + "/" + str5;
                                    z = true;
                                }
                            }
                        }
                        if (z && !str3.isEmpty() && !optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                            final preset_ui preset_uiVar = new preset_ui(optionExpand.this.v.getContext(), optionExpand.this.dpToPixels(55), optionExpand.this.dpToPixels(55), optionExpand.this.dpToPixels(3), true);
                            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.1.1
                                @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                                public void doInUIThread() {
                                    if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && AnonymousClass1.this.val$stickerType == optionExpand.this.currentStickersJob) {
                                        AnonymousClass1.this.val$presetsHolder.addPreset(preset_uiVar);
                                    }
                                }
                            });
                            Bitmap bitmapDecodeStream = null;
                            try {
                                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && this.val$stickerType == optionExpand.this.currentStickersJob) {
                                    bitmapDecodeStream = BitmapFactory.decodeStream(this.val$assetManager.open(str3));
                                }
                            } catch (IOException unused) {
                                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.1.2
                                    @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                                    public void doInUIThread() {
                                        if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && AnonymousClass1.this.val$stickerType == optionExpand.this.currentStickersJob) {
                                            AnonymousClass1.this.val$presetsHolder.removeView(preset_uiVar);
                                        }
                                    }
                                });
                            }
                            final Bitmap bitmap = bitmapDecodeStream;
                            if (bitmap != null) {
                                final float width = bitmap.getWidth();
                                final float height = bitmap.getHeight();
                                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.1.3
                                    @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                                    public void doInUIThread() {
                                        if (optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null || AnonymousClass1.this.val$stickerType != optionExpand.this.currentStickersJob) {
                                            return;
                                        }
                                        preset_uiVar.setContent(bitmap, new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.1.3.1
                                            @Override // android.view.View.OnClickListener
                                            public void onClick(View view) {
                                                if (optionExpand.this.getTextContainer() != null) {
                                                    optionExpand.this.getTextContainer().editCurrShape(ShapeComponent.SHAPE_TYPE_STICKER, new ImageSource(str2, true), true, (int) ((optionExpand.this.newShapeSize * width) / Math.max(width, height)), (int) ((optionExpand.this.newShapeSize * height) / Math.max(width, height)));
                                                }
                                            }
                                        });
                                    }
                                });
                            }
                        }
                    }
                }
            }
            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.1.4
                @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                public void doInUIThread() {
                    if (optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null || AnonymousClass1.this.val$stickerType != optionExpand.this.currentStickersJob) {
                        return;
                    }
                    AnonymousClass1.this.val$presetsHolder.hideProgress();
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.imaginstudio.imagetools.pixellab.controls.optionExpand$2, reason: invalid class name */
    class AnonymousClass2 implements AsyncJob.OnBackgroundJob {
        final /* synthetic */ AssetManager val$assetManager;
        final /* synthetic */ presets_holder val$presetsHolder;

        AnonymousClass2(AssetManager assetManager, presets_holder presets_holderVar) {
            this.val$assetManager = assetManager;
            this.val$presetsHolder = presets_holderVar;
        }

        @Override // com.arasthel.asyncjob.AsyncJob.OnBackgroundJob
        public void doOnBackground() {
            int i = 0;
            String[] list = new String[0];
            try {
                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                    list = this.val$assetManager.list("bg");
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                int length = list.length;
                int i2 = 0;
                while (i2 < length) {
                    String str = list[i2];
                    if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                        String str2 = "bg/" + str;
                        String[] list2 = new String[i];
                        try {
                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                                list2 = this.val$assetManager.list(str2);
                            }
                        } catch (IOException e2) {
                            e2.printStackTrace();
                        }
                        Bitmap decodedBitmap = null;
                        String str3 = null;
                        String bgFilePath = null;
                        boolean z = false;
                        for (String str5 : list2) {
                            if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                                if (str5.contains("thumb")) {
                                    str3 = str2 + "/" + str5;
                                    z = true;
                                } else {
                                    bgFilePath = str2 + "/" + str5;
                                }
                            }
                        }
                        if (!z) {
                            for (String str6 : list2) {
                                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null && str6.contains("1")) {
                                    str3 = str2 + "/" + str6;
                                    z = true;
                                }
                            }
                        }
                        if (z && str3 != null && bgFilePath != null && !optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                            final String str4 = bgFilePath;
                            final preset_ui preset_uiVar = new preset_ui(optionExpand.this.v.getContext());
                            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.2.1
                                @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                                public void doInUIThread() {
                                    if (optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null) {
                                        return;
                                    }
                                    AnonymousClass2.this.val$presetsHolder.addPreset(preset_uiVar);
                                }
                            });
                            try {
                                if (!optionExpand.this.cancelled && optionExpand.this.v != null && optionExpand.this.v.getContext() != null) {
                                    decodedBitmap = BitmapFactory.decodeStream(this.val$assetManager.open(str3));
                                }
                            } catch (IOException unused) {
                                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.2.2
                                    @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                                    public void doInUIThread() {
                                        if (optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null) {
                                            return;
                                        }
                                        AnonymousClass2.this.val$presetsHolder.removeView(preset_uiVar);
                                    }
                                });
                            }
                            final Bitmap bitmapDecodeStream = decodedBitmap;
                            if (bitmapDecodeStream != null) {
                                bitmapDecodeStream.getWidth();
                                bitmapDecodeStream.getHeight();
                                AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.2.3
                                    @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                                    public void doInUIThread() {
                                        if (optionExpand.this.cancelled || optionExpand.this.v == null || optionExpand.this.v.getContext() == null) {
                                            return;
                                        }
                                        preset_uiVar.setContent(bitmapDecodeStream, new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.2.3.1
                                            @Override // android.view.View.OnClickListener
                                            public void onClick(View view) {
                                                if (optionExpand.this.callback != null) {
                                                    try {
                                                        optionExpand.this.callback.usedImage.setAsBitmapAssets(optionExpand.this.v.getContext(), str4);
                                                        optionExpand.this.callback.updateBackground(true);
                                                    } catch (Exception e3) {
                                                        e3.printStackTrace();
                                                        Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_invalid), 0).show();
                                                    }
                                                }
                                            }
                                        });
                                    }
                                });
                            }
                        }
                    }
                    i2++;
                    i = 0;
                }
            }
            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.2.4
                @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                public void doInUIThread() {
                    AnonymousClass2.this.val$presetsHolder.hideProgress();
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.imaginstudio.imagetools.pixellab.controls.optionExpand$3, reason: invalid class name */
    class AnonymousClass3 implements View.OnClickListener {
        final /* synthetic */ int val$message;

        AnonymousClass3(int i) {
            this.val$message = i;
        }

        void continueCancel() {
            if (optionExpand.this.cancelAction != null) {
                optionExpand.this.cancelAction.run();
            }
            if (optionExpand.this.callback != null) {
                optionExpand.this.callback.undoAddLastHistory();
                optionExpand.this.callback.doneEditing();
            }
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            if (this.val$message >= 0) {
                continueCancel();
                return;
            }
            AlertDialog.Builder builder = new AlertDialog.Builder(optionExpand.this.v.getContext());
            builder.setTitle(optionExpand.this.getString(R.string.operation_confirmation));
            builder.setMessage(R.string.confirm_stop_op);
            builder.setPositiveButton(optionExpand.this.v.getContext().getString(android.R.string.yes), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.3.1
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    AnonymousClass3.this.continueCancel();
                }
            });
            builder.setNegativeButton(optionExpand.this.v.getContext().getString(android.R.string.no), (DialogInterface.OnClickListener) null);
            builder.show();
        }
    }

    /* JADX WARN: Code duplicated, block: B:103:0x0f77  */
    /* JADX WARN: Code duplicated, block: B:105:0x0f7d  */
    /* JADX WARN: Code duplicated, block: B:106:0x1206  */
    /* JADX WARN: Code duplicated, block: B:109:0x120e  */
    /* JADX WARN: Code duplicated, block: B:115:0x1233  */
    /* JADX WARN: Code duplicated, block: B:117:0x125b  */
    /* JADX WARN: Code duplicated, block: B:119:0x125f  */
    /* JADX WARN: Code duplicated, block: B:122:0x128b  */
    /* JADX WARN: Code duplicated, block: B:130:0x12d6  */
    /* JADX WARN: Code duplicated, block: B:131:0x12e5  */
    /* JADX WARN: Code duplicated, block: B:134:0x1324  */
    /* JADX WARN: Code duplicated, block: B:135:0x1327  */
    /* JADX WARN: Code duplicated, block: B:240:0x2b34  */
    /* JADX WARN: Code duplicated, block: B:242:0x2b3c  */
    /* JADX WARN: Code duplicated, block: B:243:0x2ba3  */
    /* JADX WARN: Code duplicated, block: B:245:0x2ba7  */
    /* JADX WARN: Code duplicated, block: B:246:0x2d26  */
    /* JADX WARN: Code duplicated, block: B:248:0x2d2d  */
    /* JADX WARN: Code duplicated, block: B:249:0x2ece  */
    /* JADX WARN: Code duplicated, block: B:251:0x2ed2  */
    /* JADX WARN: Code duplicated, block: B:252:0x2fde  */
    /* JADX WARN: Code duplicated, block: B:254:0x2fe2  */
    /* JADX WARN: Code duplicated, block: B:255:0x3083  */
    /* JADX WARN: Code duplicated, block: B:257:0x3087  */
    /* JADX WARN: Code duplicated, block: B:258:0x312c  */
    /* JADX WARN: Code duplicated, block: B:260:0x3130  */
    /* JADX WARN: Code duplicated, block: B:261:0x3179  */
    /* JADX WARN: Code duplicated, block: B:263:0x317d  */
    /* JADX WARN: Code duplicated, block: B:264:0x3208  */
    /* JADX WARN: Code duplicated, block: B:266:0x320c  */
    /* JADX WARN: Code duplicated, block: B:268:0x3225  */
    /* JADX WARN: Code duplicated, block: B:269:0x322b  */
    /* JADX WARN: Code duplicated, block: B:271:0x32ad  */
    /* JADX WARN: Code duplicated, block: B:273:0x32b1  */
    /* JADX WARN: Code duplicated, block: B:275:0x3306  */
    /* JADX WARN: Code duplicated, block: B:276:0x3309  */
    /* JADX WARN: Code duplicated, block: B:278:0x3559  */
    /* JADX WARN: Code duplicated, block: B:280:0x355d  */
    /* JADX WARN: Code duplicated, block: B:281:0x3729  */
    /* JADX WARN: Code duplicated, block: B:283:0x372d  */
    /* JADX WARN: Code duplicated, block: B:285:0x37be  */
    /* JADX WARN: Code duplicated, block: B:286:0x37c2  */
    /* JADX WARN: Code duplicated, block: B:289:0x37d5  */
    /* JADX WARN: Code duplicated, block: B:290:0x37d8  */
    /* JADX WARN: Code duplicated, block: B:292:0x3863  */
    /* JADX WARN: Code duplicated, block: B:294:0x3867  */
    /* JADX WARN: Code duplicated, block: B:296:0x38cb  */
    /* JADX WARN: Code duplicated, block: B:297:0x38d1  */
    /* JADX WARN: Code duplicated, block: B:301:0x38f8  */
    /* JADX WARN: Code duplicated, block: B:303:0x393c  */
    /* JADX WARN: Code duplicated, block: B:305:0x3940  */
    /* JADX WARN: Code duplicated, block: B:306:0x39a5  */
    /* JADX WARN: Code duplicated, block: B:308:0x39a9  */
    /* JADX WARN: Code duplicated, block: B:309:0x3a1d  */
    /* JADX WARN: Code duplicated, block: B:311:0x3a21  */
    /* JADX WARN: Code duplicated, block: B:313:0x3a56  */
    /* JADX WARN: Code duplicated, block: B:314:0x3a59  */
    /* JADX WARN: Code duplicated, block: B:316:0x3b6d  */
    /* JADX WARN: Code duplicated, block: B:318:0x3b71  */
    /* JADX WARN: Code duplicated, block: B:320:0x3bb3  */
    /* JADX WARN: Code duplicated, block: B:321:0x3bb6  */
    /* JADX WARN: Code duplicated, block: B:323:0x3db2  */
    /* JADX WARN: Code duplicated, block: B:325:0x3db6  */
    /* JADX WARN: Code duplicated, block: B:327:0x3e91  */
    /* JADX WARN: Code duplicated, block: B:328:0x3e94  */
    /* JADX WARN: Code duplicated, block: B:331:0x3f1d  */
    /* JADX WARN: Code duplicated, block: B:332:0x3f1f  */
    /* JADX WARN: Code duplicated, block: B:335:0x3f37  */
    /* JADX WARN: Code duplicated, block: B:336:0x3f39  */
    /* JADX WARN: Code duplicated, block: B:339:0x4238  */
    /* JADX WARN: Code duplicated, block: B:340:0x4246  */
    /* JADX WARN: Code duplicated, block: B:342:0x424e  */
    /* JADX WARN: Code duplicated, block: B:345:0x4356  */
    /* JADX WARN: Code duplicated, block: B:347:0x4406  */
    /* JADX WARN: Code duplicated, block: B:349:0x440d  */
    /* JADX WARN: Code duplicated, block: B:350:0x454a  */
    /* JADX WARN: Code duplicated, block: B:352:0x454e  */
    /* JADX WARN: Code duplicated, block: B:354:0x459b  */
    /* JADX WARN: Code duplicated, block: B:357:0x471b  */
    /* JADX WARN: Code duplicated, block: B:359:0x477a  */
    /* JADX WARN: Code duplicated, block: B:361:0x477e  */
    /* JADX WARN: Code duplicated, block: B:363:0x47b3  */
    /* JADX WARN: Code duplicated, block: B:365:0x490f  */
    /* JADX WARN: Code duplicated, block: B:367:0x4913  */
    /* JADX WARN: Code duplicated, block: B:369:0x4948  */
    /* JADX WARN: Code duplicated, block: B:371:0x49de  */
    /* JADX WARN: Code duplicated, block: B:373:0x49e2  */
    /* JADX WARN: Code duplicated, block: B:374:0x4a84  */
    /* JADX WARN: Code duplicated, block: B:376:0x4a8a  */
    /* JADX WARN: Code duplicated, block: B:378:0x4aa3  */
    /* JADX WARN: Code duplicated, block: B:388:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:75:0x092e  */
    /* JADX WARN: Code duplicated, block: B:82:0x09d7  */
    /* JADX WARN: Code duplicated, block: B:86:0x0c4d  */
    /* JADX WARN: Code duplicated, block: B:88:0x0c55  */
    /* JADX WARN: Code duplicated, block: B:90:0x0c81  */
    /* JADX WARN: Code duplicated, block: B:92:0x0caa  */
    /* JADX WARN: Code duplicated, block: B:99:0x0cc5  */
    /* JADX WARN: Instruction removed from duplicated block: B:292:0x3863, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:347:0x4406, please report this as an issue */
    private void addControlsForMessage(int i) {
        int i2;
        final int i3 = i;
        final optionExpand optionexpand;
        final boolean zIsEmbossIncludeStroke;
        final LinearLayout linearLayout;
        final int iDpToPixels;
        final int iSqrt;
        final boolean zIsThreeDEnabled;
        final int threeDViewType;
        final int threeDDepthFillType;
        final LinearLayout linearLayout2;
        int i4;
        RadioButton radioButton;
        RadioButton radioButton2;
        int i5;
        int i6;
        View option_labelVar;
        View option_toggleVar;
        final LinearLayout linearLayout3;
        LinearLayout linearLayout4;
        final LinearLayout linearLayout5;
        int i7;
        int i8;
        boolean zIsSpaceWords;
        RadioButton radioButton3;
        int i9;
        RadioButton radioButton4;
        RadioButton radioButton5;
        int i10;
        int i11;
        interval lastAttr;
        int color;
        int i12;
        int i13;
        int i14;
        final optionExpand optionexpand2 = this;
        History.ComponentType componentType = (History.ComponentType) getArguments().getSerializable("type");
        if (optionexpand2.v != null && optionexpand2.callback != null) {
            if (componentType == History.ComponentType.multiple) {
                optionexpand2.cancelAbility.setVisibility(8);
                if (i == 74) {
                    scrollableLinearLayout scrollablelinearlayout = new scrollableLinearLayout(optionexpand2.v.getContext());
                    scrollableLinearLayout scrollablelinearlayout2 = new scrollableLinearLayout(optionexpand2.v.getContext());
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                    ImageButton imageButton = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton2 = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton3 = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton4 = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton5 = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton6 = new ImageButton(optionexpand2.v.getContext());
                    imageButton.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton3.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton4.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton6.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton2.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton5.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton.setColorFilter(appDefault.blueHighlightColor);
                    imageButton3.setColorFilter(appDefault.blueHighlightColor);
                    imageButton4.setColorFilter(appDefault.blueHighlightColor);
                    imageButton6.setColorFilter(appDefault.blueHighlightColor);
                    imageButton2.setColorFilter(appDefault.blueHighlightColor);
                    imageButton5.setColorFilter(appDefault.blueHighlightColor);
                    imageButton.setImageDrawable(getResources().getDrawable(R.drawable.align_left_controls));
                    imageButton3.setImageDrawable(getResources().getDrawable(R.drawable.align_right_controls));
                    imageButton4.setImageDrawable(getResources().getDrawable(R.drawable.align_top_controls));
                    imageButton6.setImageDrawable(getResources().getDrawable(R.drawable.align_bottom_controls));
                    imageButton2.setImageDrawable(getResources().getDrawable(R.drawable.align_horizontal_center));
                    imageButton5.setImageDrawable(getResources().getDrawable(R.drawable.align_vertical_center));
                    imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.5
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.left);
                        }
                    });
                    imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.6
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.center_hor);
                        }
                    });
                    imageButton3.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.7
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.right);
                        }
                    });
                    imageButton4.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.8
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.top);
                        }
                    });
                    imageButton5.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.9
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.center_ver);
                        }
                    });
                    imageButton6.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.10
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().relativePosObjects(optionExpand.this.references, textContainer.floatObject.bottom);
                        }
                    });
                    layoutParams2.rightMargin = optionexpand2.dpToPixels(5);
                    layoutParams2.leftMargin = optionexpand2.dpToPixels(5);
                    layoutParams.gravity = 17;
                    layoutParams.topMargin = optionexpand2.dpToPixels(7);
                    scrollablelinearlayout.add(imageButton, layoutParams2);
                    scrollablelinearlayout.add(imageButton2, layoutParams2);
                    scrollablelinearlayout.add(imageButton3, layoutParams2);
                    scrollablelinearlayout2.add(imageButton4, layoutParams2);
                    scrollablelinearlayout2.add(imageButton5, layoutParams2);
                    scrollablelinearlayout2.add(imageButton6, layoutParams2);
                    optionexpand2.controlsLayout.addView(scrollablelinearlayout, layoutParams);
                    optionexpand2.controlsLayout.addView(scrollablelinearlayout2, layoutParams);
                } else if (i == 70) {
                    slider_ui slider_uiVar = new slider_ui(optionexpand2.v.getContext(), 6, 70, 20);
                    final option_label option_labelVar2 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_size), true, 100, 2);
                    slider_uiVar.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.11
                        float oldFactor = 1.0f;

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z) {
                            float fScaleObjects = uniformScale.scaleObjects(i15);
                            option_labelVar2.setValue((int) fScaleObjects);
                            float f = fScaleObjects / 100.0f;
                            optionExpand.this.getTextContainer().scaleObjects(optionExpand.this.references, f / this.oldFactor);
                            this.oldFactor = f;
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    optionexpand2.controlsLayout.addView(option_labelVar2);
                    optionexpand2.controlsLayout.addView(slider_uiVar);
                } else if (i == 73) {
                    scrollableLinearLayout scrollablelinearlayout3 = new scrollableLinearLayout(optionexpand2.v.getContext());
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-2, -2);
                    LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                    ImageButton imageButton7 = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton8 = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton9 = new ImageButton(optionexpand2.v.getContext());
                    ImageButton imageButton10 = new ImageButton(optionexpand2.v.getContext());
                    imageButton7.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton8.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton9.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton10.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton7.setColorFilter(appDefault.blueHighlightColor);
                    imageButton8.setColorFilter(appDefault.blueHighlightColor);
                    imageButton9.setColorFilter(appDefault.blueHighlightColor);
                    imageButton10.setColorFilter(appDefault.blueHighlightColor);
                    imageButton7.setImageDrawable(getResources().getDrawable(R.drawable.controls_left));
                    imageButton8.setImageDrawable(getResources().getDrawable(R.drawable.controls_right));
                    imageButton9.setImageDrawable(getResources().getDrawable(R.drawable.controls_top));
                    imageButton10.setImageDrawable(getResources().getDrawable(R.drawable.controls_bottom));
                    final option_label option_labelVar3 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_move_by), true, optionexpand2.dpToPixels(3), 5);
                    final slider_ui slider_uiVar2 = new slider_ui(optionexpand2.v.getContext(), 1, optionexpand2.dpToPixels(10), optionexpand2.dpToPixels(3));
                    slider_uiVar2.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.12
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z) {
                            option_labelVar3.setValue(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    imageButton7.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.13
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, -slider_uiVar2.getBarValue(), 0.0f);
                        }
                    });
                    imageButton8.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.14
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, slider_uiVar2.getBarValue(), 0.0f);
                        }
                    });
                    imageButton9.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.15
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, 0.0f, -slider_uiVar2.getBarValue());
                        }
                    });
                    imageButton10.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.16
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getTextContainer().positionObjects(optionExpand.this.references, 0.0f, slider_uiVar2.getBarValue());
                        }
                    });
                    layoutParams4.rightMargin = optionexpand2.dpToPixels(5);
                    layoutParams4.leftMargin = optionexpand2.dpToPixels(5);
                    layoutParams3.gravity = 17;
                    layoutParams3.topMargin = optionexpand2.dpToPixels(7);
                    scrollablelinearlayout3.add(imageButton7, layoutParams4);
                    scrollablelinearlayout3.add(imageButton8, layoutParams4);
                    scrollablelinearlayout3.add(imageButton9, layoutParams4);
                    scrollablelinearlayout3.add(imageButton10, layoutParams4);
                    optionexpand2.controlsLayout.addView(option_labelVar3);
                    optionexpand2.controlsLayout.addView(slider_uiVar2);
                    optionexpand2.controlsLayout.addView(scrollablelinearlayout3, layoutParams3);
                } else if (i == 68) {
                    slider_ui slider_uiVar3 = new slider_ui(optionexpand2.v.getContext(), -180, 180, 0);
                    final option_label option_labelVar4 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_angle), true, 0, 1);
                    slider_uiVar3.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.17
                        int oldVal = 0;

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z) {
                            optionExpand.this.getTextContainer().rotateObjects(optionExpand.this.references, i15 - this.oldVal);
                            option_labelVar4.setValue(i15);
                            this.oldVal = i15;
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    optionexpand2.controlsLayout.addView(option_labelVar4);
                    optionexpand2.controlsLayout.addView(slider_uiVar3);
                }
            }
            if (optionexpand2.callback.bg_layout != null) {
                if (i == 53) {
                    final int brightness = optionexpand2.callback.bg_layout.getBrightness();
                    final slider_ui slider_uiVar4 = new slider_ui(optionexpand2.v.getContext(), -100, 100, brightness);
                    final option_label option_labelVar5 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_brightness), true, brightness, 3);
                    slider_uiVar4.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.18
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z) {
                            optionExpand.this.callback.bg_layout.setBrightness(i15);
                            option_labelVar5.setValue(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    optionexpand2.controlsLayout.addView(option_labelVar5);
                    optionexpand2.controlsLayout.addView(slider_uiVar4);
                    optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.19
                        @Override // java.lang.Runnable
                        public void run() {
                            optionExpand.this.callback.bg_layout.setBrightness(brightness);
                        }
                    };
                    optionexpand2.resetAbility.setVisibility(0);
                    optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.20
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            slider_uiVar4.setBarValue(0);
                        }
                    });
                } else if (i == 54) {
                    final int contrast = optionexpand2.callback.bg_layout.getContrast();
                    final slider_ui slider_uiVar5 = new slider_ui(optionexpand2.v.getContext(), 0, 100, contrast);
                    final option_label option_labelVar6 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_contrast), true, contrast, 3);
                    slider_uiVar5.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.21
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z) {
                            optionExpand.this.callback.bg_layout.setContrast(i15);
                            option_labelVar6.setValue(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    optionexpand2.controlsLayout.addView(option_labelVar6);
                    optionexpand2.controlsLayout.addView(slider_uiVar5);
                    optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.22
                        @Override // java.lang.Runnable
                        public void run() {
                            optionExpand.this.callback.bg_layout.setContrast(contrast);
                        }
                    };
                    optionexpand2.resetAbility.setVisibility(0);
                    optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.23
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            slider_uiVar5.setBarValue(0);
                        }
                    });
                }
                if (i == 56) {
                    final int saturation = optionexpand2.callback.bg_layout.getSaturation();
                    final slider_ui slider_uiVar6 = new slider_ui(optionexpand2.v.getContext(), -100, 100, saturation);
                    final option_label option_labelVar7 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_saturation), true, saturation, 3);
                    slider_uiVar6.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.24
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z) {
                            optionExpand.this.callback.bg_layout.setSaturation(i15);
                            option_labelVar7.setValue(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    optionexpand2.controlsLayout.addView(option_labelVar7);
                    optionexpand2.controlsLayout.addView(slider_uiVar6);
                    optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.25
                        @Override // java.lang.Runnable
                        public void run() {
                            optionExpand.this.callback.bg_layout.setSaturation(saturation);
                        }
                    };
                    optionexpand2.resetAbility.setVisibility(0);
                    optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.26
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            slider_uiVar6.setBarValue(0);
                        }
                    });
                }
            }
            if (i == 55) {
                final int hue = optionexpand2.callback.bg_layout.getHue();
                final slider_ui slider_uiVar7 = new slider_ui(optionexpand2.v.getContext(), -180, 180, hue);
                final option_label option_labelVar8 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_hue), true, hue, 3);
                slider_uiVar7.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$HSTKL8Lk3HH0Mt1AUgdHQ_ayVsI
                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z) {
                        optionExpand.this.lambda$addControlsForMessage$0$optionExpand(option_labelVar8, discreteSeekBar, i15, z);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }
                });
                optionexpand2.controlsLayout.addView(option_labelVar8);
                optionexpand2.controlsLayout.addView(slider_uiVar7);
                optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.27
                    @Override // java.lang.Runnable
                    public void run() {
                        optionExpand.this.callback.bg_layout.setHue(hue);
                    }
                };
                optionexpand2.resetAbility.setVisibility(0);
                optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.28
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        slider_uiVar7.setBarValue(0);
                    }
                });
            }
            if (i == 40) {
                final int visibility = optionexpand2.callback.vignetteEffect.getVisibility();
                boolean z = optionexpand2.callback.vignetteEffect.getVisibility() == 0;
                final int vignetteColor = optionexpand2.callback.vignetteEffect.getVignetteColor();
                final int vignetteColorAlpha = optionexpand2.callback.vignetteEffect.getVignetteColorAlpha();
                final LinearLayout linearLayout6 = new LinearLayout(optionexpand2.v.getContext());
                linearLayout6.setVisibility(z ? 0 : 8);
                linearLayout6.setOrientation(1);
                unifiedColor_selector unifiedcolor_selector = new unifiedColor_selector(optionexpand2.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, vignetteColor, null);
                option_toggle option_toggleVar2 = new option_toggle(optionexpand2.v.getContext(), z, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.29
                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                    public void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                        linearLayout6.setVisibility(z2 ? 0 : 8);
                        optionExpand.this.callback.vignetteEffect.setVisibility(z2 ? 0 : 8);
                    }
                });
                unifiedcolor_selector.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.30
                    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                    public void colorChanged(int i15, int i16, GradientMaker.GradientFill gradientFill) {
                        optionExpand.this.callback.vignetteEffect.setVignetteColor(i16);
                    }
                });
                final option_label option_labelVar9 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_alpha), true, vignetteColorAlpha, 3);
                slider_ui slider_uiVar8 = new slider_ui(optionexpand2.v.getContext(), 30, 255, vignetteColorAlpha);
                slider_uiVar8.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.31
                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z2) {
                        option_labelVar9.setValue(i15);
                        optionExpand.this.callback.vignetteEffect.setVignetteAlpha(i15);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }
                });
                optionexpand2.controlsLayout.addView(option_toggleVar2);
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams5.topMargin = optionexpand2.dpToPixels(7);
                optionexpand2.controlsLayout.addView(linearLayout6, layoutParams5);
                linearLayout6.addView(unifiedcolor_selector);
                linearLayout6.addView(option_labelVar9);
                linearLayout6.addView(slider_uiVar8);
                optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.32
                    @Override // java.lang.Runnable
                    public void run() {
                        optionExpand.this.callback.vignetteEffect.setVignetteAlpha(vignetteColorAlpha);
                        optionExpand.this.callback.vignetteEffect.setVignetteColor(vignetteColor);
                        optionExpand.this.callback.vignetteEffect.setVisibility(visibility);
                    }
                };
            } else if (i == 41) {
                final int visibility2 = optionexpand2.callback.quoteEffect.getVisibility();
                boolean z2 = optionexpand2.callback.quoteEffect.getVisibility() == 0;
                final int effectAlpha = optionexpand2.callback.quoteEffect.getEffectAlpha();
                final int numberToRepeat = optionexpand2.callback.quoteEffect.getNumberToRepeat();
                final LinearLayout linearLayout7 = new LinearLayout(optionexpand2.v.getContext());
                linearLayout7.setVisibility(z2 ? 0 : 8);
                linearLayout7.setOrientation(1);
                option_toggle option_toggleVar3 = new option_toggle(optionexpand2.v.getContext(), z2, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.33
                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                    public void onCheckedChanged(CompoundButton compoundButton, boolean z3) {
                        linearLayout7.setVisibility(z3 ? 0 : 8);
                        optionExpand.this.callback.quoteEffect.setVisibility(z3 ? 0 : 8);
                    }
                });
                final option_label option_labelVar10 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_alpha), true, effectAlpha, 3);
                final option_label option_labelVar11 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_enhance), true, numberToRepeat, 3);
                slider_ui slider_uiVar9 = new slider_ui(optionexpand2.v.getContext(), 30, 100, effectAlpha);
                slider_uiVar9.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.34
                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z3) {
                        option_labelVar10.setValue(i15);
                        optionExpand.this.callback.quoteEffect.setEffectAlpha(i15);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }
                });
                slider_ui slider_uiVar10 = new slider_ui(optionexpand2.v.getContext(), 2, 15, numberToRepeat);
                slider_uiVar10.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.35
                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z3) {
                        option_labelVar11.setValue(i15);
                        optionExpand.this.callback.quoteEffect.setNumberToRepeat(i15);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                    public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                        DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                    }
                });
                optionexpand2.controlsLayout.addView(option_toggleVar3);
                LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                layoutParams6.topMargin = optionexpand2.dpToPixels(7);
                optionexpand2.controlsLayout.addView(linearLayout7, layoutParams6);
                linearLayout7.addView(option_labelVar10);
                linearLayout7.addView(slider_uiVar9);
                linearLayout7.addView(option_labelVar11);
                linearLayout7.addView(slider_uiVar10);
                optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.36
                    @Override // java.lang.Runnable
                    public void run() {
                        optionExpand.this.callback.quoteEffect.setEffectAlpha(effectAlpha);
                        optionExpand.this.callback.quoteEffect.setNumberToRepeat(numberToRepeat);
                        optionExpand.this.callback.quoteEffect.setVisibility(visibility2);
                    }
                };
            } else {
                if (i == 42) {
                    final int visibility3 = optionexpand2.callback.stripesEffect.getVisibility();
                    boolean z3 = optionexpand2.callback.stripesEffect.getVisibility() == 0;
                    final int effectAlpha2 = optionexpand2.callback.stripesEffect.getEffectAlpha();
                    final int numberToRepeat2 = optionexpand2.callback.stripesEffect.getNumberToRepeat();
                    final LinearLayout linearLayout8 = new LinearLayout(optionexpand2.v.getContext());
                    linearLayout8.setVisibility(z3 ? 0 : 8);
                    linearLayout8.setOrientation(1);
                    option_toggle option_toggleVar4 = new option_toggle(optionexpand2.v.getContext(), z3, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.37
                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                            linearLayout8.setVisibility(z4 ? 0 : 8);
                            optionExpand.this.callback.stripesEffect.setVisibility(z4 ? 0 : 8);
                        }
                    });
                    final option_label option_labelVar12 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_alpha), true, effectAlpha2, 3);
                    final option_label option_labelVar13 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_repeat), true, numberToRepeat2, 3);
                    slider_ui slider_uiVar11 = new slider_ui(optionexpand2.v.getContext(), 5, 255, effectAlpha2);
                    slider_uiVar11.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.38
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar12.setValue(i15);
                            optionExpand.this.callback.stripesEffect.setEffectAlpha(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    slider_ui slider_uiVar12 = new slider_ui(optionexpand2.v.getContext(), 2, 15, numberToRepeat2);
                    slider_uiVar12.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.39
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar13.setValue(i15);
                            optionExpand.this.callback.stripesEffect.setNumberToRepeat(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    optionexpand2.controlsLayout.addView(option_toggleVar4);
                    LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams7.topMargin = optionexpand2.dpToPixels(7);
                    optionexpand2.controlsLayout.addView(linearLayout8, layoutParams7);
                    linearLayout8.addView(option_labelVar12);
                    linearLayout8.addView(slider_uiVar11);
                    linearLayout8.addView(option_labelVar13);
                    linearLayout8.addView(slider_uiVar12);
                    optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.40
                        @Override // java.lang.Runnable
                        public void run() {
                            optionExpand.this.callback.stripesEffect.setEffectAlpha(effectAlpha2);
                            optionExpand.this.callback.stripesEffect.setNumberToRepeat(numberToRepeat2);
                            optionExpand.this.callback.stripesEffect.setVisibility(visibility3);
                        }
                    };
                }
            }
            if (optionexpand2.callback.perspectiveTool != null && getSelectedShape() != null && i == 51) {
                    final PointF pointF = new PointF(getSelectedShape().perspectivePoint1.x, getSelectedShape().perspectivePoint1.y);
                    final PointF pointF2 = new PointF(getSelectedShape().perspectivePoint2.x, getSelectedShape().perspectivePoint2.y);
                    final PointF pointF3 = new PointF(getSelectedShape().perspectivePoint3.x, getSelectedShape().perspectivePoint3.y);
                    final PointF pointF4 = new PointF(getSelectedShape().perspectivePoint4.x, getSelectedShape().perspectivePoint4.y);
                    final boolean zIsPerspectiveEnabled = getSelectedShape().isPerspectiveEnabled();
                    optionexpand2.callback.perspectiveTool.setComponentReference(getSelectedShape());
                    optionexpand2.callback.perspectiveTool.setVisibility(0);
                    optionexpand2.callback.perspectiveTool.setPerspectiveToolInterface(new PerspectiveTool.PerspectiveToolInterface() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.41
                        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.PerspectiveTool.PerspectiveToolInterface
                        public void handlesDragged(PointF pointF5, PointF pointF6, PointF pointF7, PointF pointF8) {
                            optionExpand.this.getSelectedShape().setPerspectivePoints(pointF5, pointF6, pointF7, pointF8);
                        }
                    });
                    optionexpand2.callback.perspectiveTool.setHandles(getSelectedShape().perspectivePoint1, getSelectedShape().perspectivePoint2, getSelectedShape().perspectivePoint3, getSelectedShape().perspectivePoint4, new RectF(getSelectedShape().getX(), getSelectedShape().getY(), getSelectedShape().getX() + getSelectedShape().getShapeWidth(), getSelectedShape().getY() + getSelectedShape().getShapeHeight()));
                    option_toggle option_toggleVar5 = new option_toggle(optionexpand2.v.getContext(), zIsPerspectiveEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.42
                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                            optionExpand.this.getSelectedShape().setPerspectiveEnabled(z4);
                        }
                    });
                    ImageButton imageButton11 = new ImageButton(optionexpand2.v.getContext());
                    imageButton11.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                    imageButton11.setColorFilter(appDefault.blueHighlightColor);
                    imageButton11.setImageDrawable(getResources().getDrawable(R.drawable.controls_clear));
                    imageButton11.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.43
                        @Override // android.view.View.OnClickListener
                        public void onClick(View view) {
                            optionExpand.this.getSelectedShape().restorePerspectivePoints();
                            optionExpand.this.callback.perspectiveTool.setHandles(optionExpand.this.getSelectedShape().perspectivePoint1, optionExpand.this.getSelectedShape().perspectivePoint2, optionExpand.this.getSelectedShape().perspectivePoint3, optionExpand.this.getSelectedShape().perspectivePoint4);
                        }
                    });
                    LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                    layoutParams8.gravity = 1;
                    optionexpand2.controlsLayout.addView(option_toggleVar5);
                    optionexpand2.controlsLayout.addView(imageButton11, layoutParams8);
                    optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.44
                        @Override // java.lang.Runnable
                        public void run() {
                            optionExpand.this.getSelectedShape().setPerspectiveEnabled(zIsPerspectiveEnabled);
                            optionExpand.this.getSelectedShape().setPerspectivePoints(pointF, pointF2, pointF3, pointF4);
                        }
                    };
                }
                if (optionexpand2.callback.arrowPanel != null && i == -84) {
                    final option_label option_labelVar14 = new option_label(optionexpand2.v.getContext(), optionexpand2.getString(R.string.begin_size), true, ItemTouchHelper.Callback.DEFAULT_DRAG_ANIMATION_DURATION, 2);
                    final slider_ui slider_uiVar13 = new slider_ui(optionexpand2.v.getContext(), 10, 60, 20);
                    final SegmentedSelector segmentedSelector = new SegmentedSelector(optionexpand2.v.getContext());
                    HorizontalScrollView horizontalScrollView = new HorizontalScrollView(optionexpand2.v.getContext());
                    segmentedSelector.addItems(ArrowPanel.getArrowInstances());
                    final SegmentedSelector segmentedSelector2 = new SegmentedSelector(optionexpand2.v.getContext());
                    HorizontalScrollView horizontalScrollView2 = new HorizontalScrollView(optionexpand2.v.getContext());
                    segmentedSelector2.addItems(ArrowPanel.getArrowInstances());
                    final option_label option_labelVar15 = new option_label(optionexpand2.v.getContext(), optionexpand2.getString(R.string.end_size), true, ItemTouchHelper.Callback.DEFAULT_DRAG_ANIMATION_DURATION, 2);
                    final slider_ui slider_uiVar14 = new slider_ui(optionexpand2.v.getContext(), 10, 60, 20);
                    if (optionexpand2.callback.arrowPanel.editShapeReference != null) {
                        optionexpand2.callback.arrowPanel.editShapeReference.hideTemp();
                    }
                    optionexpand2.callback.arrowPanel.initiate(new ArrowPanel.OnArrowListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.45
                        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.OnArrowListener
                        public void endChanged(ArrowPanel.ArrowHead arrowHead) {
                            if (arrowHead.isAdjustableSize()) {
                                option_labelVar15.setValue(slider_uiVar13.getBarValue() * 10);
                                slider_uiVar14.setVisibility(0);
                            } else {
                                option_labelVar15.setValue(100);
                                slider_uiVar14.setVisibility(8);
                            }
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel.OnArrowListener
                        public void startChanged(ArrowPanel.ArrowHead arrowHead) {
                            if (arrowHead.isAdjustableSize()) {
                                option_labelVar14.setValue(slider_uiVar13.getBarValue() * 10);
                                slider_uiVar13.setVisibility(0);
                            } else {
                                option_labelVar14.setValue(100);
                                slider_uiVar13.setVisibility(8);
                            }
                        }
                    });
                    segmentedSelector.setListener(new SegmentedSelector.OnSegmentedSelect() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.46
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector.OnSegmentedSelect
                        public void selected(int i15) {
                            optionExpand.this.callback.arrowPanel.setStartArrowHead(segmentedSelector.getArrowHeadFromId(i15));
                        }
                    });
                    segmentedSelector2.setListener(new SegmentedSelector.OnSegmentedSelect() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.47
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector.OnSegmentedSelect
                        public void selected(int i15) {
                            optionExpand.this.callback.arrowPanel.setEndArrowHead(segmentedSelector2.getArrowHeadFromId(i15));
                        }
                    });
                    segmentedSelector2.setSelected(1);
                    segmentedSelector.setSelected(0);
                    final option_label option_labelVar16 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_size), true, ArrowPanel.defaultMiddleSize, 3);
                    slider_ui slider_uiVar15 = new slider_ui(optionexpand2.v.getContext(), 1, optionexpand2.dpToPixels(50), ArrowPanel.defaultMiddleSize);
                    slider_uiVar13.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.48
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar14.setValue(i15 * 10);
                            optionExpand.this.callback.arrowPanel.setBeginArrowMultiplier(i15 / 10.0f);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    slider_uiVar14.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.49
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar15.setValue(i15 * 10);
                            optionExpand.this.callback.arrowPanel.setEndArrowMultiplier(i15 / 10.0f);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    slider_uiVar15.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.50
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar16.setValue(i15);
                            optionExpand.this.callback.arrowPanel.setArrowSize(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    final option_label option_labelVar17 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, 100, 2);
                    final slider_ui slider_uiVar16 = new slider_ui(optionexpand2.v.getContext(), 0, 100, 100);
                    slider_uiVar16.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.51
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar17.setValue(i15);
                            if (z4) {
                                optionExpand.this.callback.arrowPanel.setFillOpacity(i15);
                            }
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    unifiedColor_selector unifiedcolor_selector2 = new unifiedColor_selector(optionexpand2.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
                    unifiedcolor_selector2.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.52
                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                        public void colorChanged(int i15, int i16, GradientMaker.GradientFill gradientFill) {
                            optionExpand.this.callback.arrowPanel.setFill(i15, i16, gradientFill);
                            slider_uiVar16.setBarValue(i15 == unifiedColor_selector.TYPE_GRADIENT ? 100 : (int) (Color.alpha(i16) * 0.39215687f));
                        }
                    });
                    final option_label option_labelVar18 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_stroke_width), true, optionexpand2.callback.arrowPanel.fillOptions.getStroke_width(), 3);
                    slider_ui slider_uiVar17 = new slider_ui(optionexpand2.v.getContext(), 0, optionexpand2.dpToPixels(20), optionexpand2.callback.arrowPanel.fillOptions.getStroke_width());
                    slider_uiVar17.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.53
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar18.setValue(i15);
                            optionExpand.this.callback.arrowPanel.setStrokeWidth(i15);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    final option_label option_labelVar19 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, 50, 2);
                    final slider_ui slider_uiVar18 = new slider_ui(optionexpand2.v.getContext(), 0, 100, 50);
                    slider_uiVar18.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.54
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            option_labelVar19.setValue(i15);
                            if (z4) {
                                optionExpand.this.callback.arrowPanel.setStrokeOpacity(i15);
                            }
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    unifiedColor_selector unifiedcolor_selector3 = new unifiedColor_selector(optionexpand2.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -7829368, new GradientMaker.GradientFill());
                    unifiedcolor_selector3.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.55
                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                        public void colorChanged(int i15, int i16, GradientMaker.GradientFill gradientFill) {
                            optionExpand.this.callback.arrowPanel.setStroke(i15, i16, gradientFill);
                            slider_uiVar18.setBarValue(i15 == unifiedColor_selector.TYPE_GRADIENT ? 100 : (int) (Color.alpha(i16) * 0.39215687f));
                        }
                    });
                    LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams9.gravity = 1;
                    int iDpToPxInt = commonFuncs.dpToPxInt(10);
                    layoutParams9.bottomMargin = iDpToPxInt;
                    layoutParams9.topMargin = iDpToPxInt;
                    optionexpand2.controlsLayout.addView(option_labelVar16);
                    optionexpand2.controlsLayout.addView(slider_uiVar15);
                    optionexpand2.controlsLayout.addView(option_labelVar14);
                    optionexpand2.controlsLayout.addView(slider_uiVar13);
                    horizontalScrollView.addView(segmentedSelector);
                    horizontalScrollView2.addView(segmentedSelector2);
                    optionexpand2.controlsLayout.addView(horizontalScrollView, layoutParams9);
                    optionexpand2.controlsLayout.addView(option_labelVar15);
                    optionexpand2.controlsLayout.addView(slider_uiVar14);
                    optionexpand2.controlsLayout.addView(horizontalScrollView2, layoutParams9);
                    optionexpand2.controlsLayout.addView(new section_title(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.fill_fill)));
                    optionexpand2.controlsLayout.addView(option_labelVar17);
                    optionexpand2.controlsLayout.addView(slider_uiVar16);
                    optionexpand2.controlsLayout.addView(new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.fill_color), false, 0, 3));
                    optionexpand2.controlsLayout.addView(unifiedcolor_selector2);
                    optionexpand2.controlsLayout.addView(new section_title(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.fill_stroke)));
                    optionexpand2.controlsLayout.addView(option_labelVar18);
                    optionexpand2.controlsLayout.addView(slider_uiVar17);
                    optionexpand2.controlsLayout.addView(option_labelVar19);
                    optionexpand2.controlsLayout.addView(slider_uiVar18);
                    optionexpand2.controlsLayout.addView(new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.stroke_fill_color), false, 0, 3));
                    optionexpand2.controlsLayout.addView(unifiedcolor_selector3);
                    optionexpand2.positiveAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.56
                        @Override // java.lang.Runnable
                        public void run() {
                            String strAddNewShape;
                            try {
                                Bundle bundle = optionExpand.this.callback.arrowPanel.toBundle();
                                Bitmap bitmapFromBezierPanel = optionExpand.this.callback.arrowPanel.getBitmapFromBezierPanel((int) 2.0f);
                                File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingArrow"));
                                Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapFromBezierPanel);
                                if (autoCropBound.right != -1 && autoCropBound.left != -1 && autoCropBound.top != -1 && autoCropBound.bottom != -1) {
                                    Bitmap bitmapAutoCropBitmap = DrawingPanelRenderer.autoCropBitmap(bitmapFromBezierPanel, autoCropBound);
                                    float f = autoCropBound.left / 2.0f;
                                    float f2 = autoCropBound.top / 2.0f;
                                    float fWidth = autoCropBound.width() / 2.0f;
                                    float fHeight = autoCropBound.height() / 2.0f;
                                    commonFuncs.saveFile(bitmapAutoCropBitmap, cacheFile, 1);
                                    if (optionExpand.this.callback.arrowPanel.editShapeReference != null) {
                                        strAddNewShape = optionExpand.this.callback.arrowPanel.editShapeReference.reference;
                                        optionExpand.this.callback.saveCurrShapeState(optionExpand.this.callback.arrowPanel.editShapeReference);
                                        optionExpand.this.callback.arrowPanel.editShapeReference.editSrc(ShapeComponent.SHAPE_TYPE_ARROW, new ImageSource(cacheFile.getPath()), true, fWidth, fHeight);
                                        if (optionExpand.this.callback.arrowPanel.changedGeometry) {
                                            optionExpand.this.callback.arrowPanel.editShapeReference.rotateShape(0);
                                            optionExpand.this.callback.arrowPanel.editShapeReference.setX(f);
                                            optionExpand.this.callback.arrowPanel.editShapeReference.setY(f2);
                                        }
                                    } else {
                                        strAddNewShape = optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_ARROW, new ImageSource(cacheFile.getPath()), false, f, f2, fWidth, fHeight);
                                    }
                                    optionExpand.this.getTextContainer().getShapeByRef(strAddNewShape).setArrowData(bundle);
                                    return;
                                }
                                Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                            } catch (Exception unused) {
                                Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                            }
                        }
                    };
                }
                if (optionexpand2.callback.bezierPanel != null) {
                    i2 = i;
                    if (i2 == -82) {
                        final BezierTools bezierTools = new BezierTools(optionexpand2.v.getContext(), optionexpand2.callback.bezierPanel, false);
                        ShapeComponent shapeComponent = optionexpand2.callback.bezierPanel.editShapeReference;
                        optionexpand2.callback.bezierPanel.restoreOptions();
                        optionexpand2.callback.bezierPanel.editShapeReference = shapeComponent;
                        if (optionexpand2.callback.bezierPanel.editShapeReference != null) {
                            optionexpand2.callback.bezierPanel.editShapeReference.hideTemp();
                        }
                        optionexpand2.callback.bezierPanel.initiate();
                        optionexpand2.callback.bezierPanel.setListener(new BezierPanel.OnBezierPanelAction() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.57
                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void pathChanged(int i15, boolean z4, boolean z5, boolean z6) {
                                bezierTools.updateActionsVisibility(i15, z4, z5, z6);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void selectionChanged(int i15) {
                                bezierTools.updateFor(i15, optionExpand.this.callback.bezierPanel.customBeziers);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void updateMode(BezierPanel.BezierMode bezierMode) {
                                bezierTools.setMode(bezierMode);
                            }
                        });
                        optionexpand2.positiveAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.58
                            @Override // java.lang.Runnable
                            public void run() {
                                String strAddNewShape;
                                try {
                                    Bundle bundlePathsToBundle = optionExpand.this.callback.bezierPanel.pathsToBundle(true);
                                    bundlePathsToBundle.putStringArrayList(appStateConstants.BEZIER_CURVE_RECT, commonFuncs.rectFToArr(new RectF(0.0f, 0.0f, MainActivity.helperClass.getContainerWidth(), MainActivity.helperClass.getContainerHeight())));
                                    Bitmap bitmapFromBezierPanel = optionExpand.this.callback.bezierPanel.getBitmapFromBezierPanel((int) 2.0f);
                                    File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingBezier"));
                                    Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapFromBezierPanel);
                                    if (autoCropBound.right != -1 && autoCropBound.left != -1 && autoCropBound.top != -1 && autoCropBound.bottom != -1) {
                                        Bitmap bitmapAutoCropBitmap = DrawingPanelRenderer.autoCropBitmap(bitmapFromBezierPanel, autoCropBound);
                                        float f = autoCropBound.left / 2.0f;
                                        float f2 = autoCropBound.top / 2.0f;
                                        float fWidth = autoCropBound.width() / 2.0f;
                                        float fHeight = autoCropBound.height() / 2.0f;
                                        commonFuncs.saveFile(bitmapAutoCropBitmap, cacheFile, 1);
                                        if (optionExpand.this.callback.bezierPanel.editShapeReference != null) {
                                            strAddNewShape = optionExpand.this.callback.bezierPanel.editShapeReference.reference;
                                            float fMin = Math.min(optionExpand.this.callback.bezierPanel.editShapeReference.width_f / fWidth, optionExpand.this.callback.bezierPanel.editShapeReference.height_f / fHeight);
                                            optionExpand.this.callback.saveCurrShapeState(optionExpand.this.callback.bezierPanel.editShapeReference);
                                            optionExpand.this.callback.bezierPanel.editShapeReference.editSrc(ShapeComponent.SHAPE_TYPE_BEZIER, new ImageSource(cacheFile.getPath()), true, (int) (fWidth * fMin), (int) (fMin * fHeight));
                                        } else {
                                            strAddNewShape = optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_BEZIER, new ImageSource(cacheFile.getPath()), false, f, f2, fWidth, fHeight);
                                        }
                                        optionExpand.this.getTextContainer().getShapeByRef(strAddNewShape).setBezierShapeData(bundlePathsToBundle);
                                        return;
                                    }
                                    Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }
                            }
                        };
                        optionexpand2.controlsLayout.addView(bezierTools);
                    }
                } else {
                    i2 = i;
                }
                if (optionexpand2.callback.shapesCreatorTool != null && i2 == -60) {
                    optionexpand2.callback.shapesCreatorTool.init();
                    if (optionexpand2.callback.shapesCreatorTool.editShapeReference != null) {
                        optionexpand2.callback.shapesCreatorTool.editShapeReference.hideTemp();
                    }
                    final option_label option_labelVar20 = new option_label(optionexpand2.v.getContext(), optionexpand2.getString(R.string.option_label_radius), true, 0, 2);
                    final slider_ui slider_uiVar19 = new slider_ui(optionexpand2.v.getContext(), 0, 100, 0);
                    ShapeChoiceId shapeChoiceId = new ShapeChoiceId(optionexpand2.v.getContext(), BoundedShape.ShapeLabel.rect);
                    LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(70), optionexpand2.dpToPixels(55));
                    layoutParams10.gravity = 17;
                    layoutParams10.bottomMargin = optionexpand2.dpToPixels(5);
                    final option_label option_labelVar21 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, 100, 2);
                    slider_ui slider_uiVar20 = new slider_ui(optionexpand2.v.getContext(), 0, 100, 100);
                    unifiedColor_selector unifiedcolor_selector4 = new unifiedColor_selector(optionexpand2.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
                    final option_label option_labelVar22 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_stroke_width), true, 0, 3);
                    slider_ui slider_uiVar21 = new slider_ui(optionexpand2.v.getContext(), 0, optionexpand2.dpToPixels(20), 0);
                    final option_label option_labelVar23 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, 100, 2);
                    slider_ui slider_uiVar22 = new slider_ui(optionexpand2.v.getContext(), 0, 100, 100);
                    unifiedColor_selector unifiedcolor_selector5 = new unifiedColor_selector(optionexpand2.v.getContext(), true, unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill());
                    final option_label option_labelVar24 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_blur_radius), true, 0, 3);
                    slider_ui slider_uiVar23 = new slider_ui(optionexpand2.v.getContext(), 0, 25, 0);
                    SegmentedSelector segmentedSelector3 = new SegmentedSelector(getContext());
                    segmentedSelector3.addItems(R.drawable.round_cap24, R.drawable.butt_cap24, R.drawable.square_cap24);
                    optionexpand2.callback.shapesCreatorTool.updateControlsFromBundle(shapeChoiceId, option_labelVar20, slider_uiVar19, option_labelVar21, slider_uiVar20, unifiedcolor_selector4, option_labelVar22, slider_uiVar21, option_labelVar23, slider_uiVar22, unifiedcolor_selector5, segmentedSelector3, option_labelVar24, slider_uiVar23);
                    LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams11.gravity = 17;
                    layoutParams11.bottomMargin = commonFuncs.dpToPxInt(10);
                    shapeChoiceId.setChangeListener(new ShapeChoiceId.shapeChangeEvent() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$kQNShBhmoe26KFiA_g3lLoT_Koo
                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId.shapeChangeEvent
                        public final void onShapeChanged(BoundedShape.ShapeLabel shapeLabel) {
                            optionExpand.this.lambda$addControlsForMessage$1$optionExpand(option_labelVar20, slider_uiVar19, shapeLabel);
                        }
                    });
                    slider_uiVar19.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$UpppDJh4nTZ04amp7ocQwD3E1VE
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            optionExpand.this.lambda$addControlsForMessage$2$optionExpand(option_labelVar20, discreteSeekBar, i15, z4);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    slider_uiVar20.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$hnKsFMy5p8VGQi3neC3lIorFBnI
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            optionExpand.this.lambda$addControlsForMessage$3$optionExpand(option_labelVar21, discreteSeekBar, i15, z4);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    unifiedcolor_selector4.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$TZfFU6sHuD4S83wnV1bc30RDNok
                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                        public final void colorChanged(int i15, int i16, GradientMaker.GradientFill gradientFill) {
                            optionExpand.this.lambda$addControlsForMessage$4$optionExpand(i15, i16, gradientFill);
                        }
                    });
                    slider_uiVar21.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$5lugVaPtylph7nC_yDZp6CNooNc
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            optionExpand.this.lambda$addControlsForMessage$5$optionExpand(option_labelVar22, discreteSeekBar, i15, z4);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    slider_uiVar22.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$a7Rta6ZYt0ZDT90Dmc0q4cOW-fQ
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            optionExpand.this.lambda$addControlsForMessage$6$optionExpand(option_labelVar23, discreteSeekBar, i15, z4);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    unifiedcolor_selector5.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$90XuxnKuVpmTlwT8CF3w295Te-s
                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                        public final void colorChanged(int i15, int i16, GradientMaker.GradientFill gradientFill) {
                            optionExpand.this.lambda$addControlsForMessage$7$optionExpand(i15, i16, gradientFill);
                        }
                    });
                    slider_uiVar23.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$3C56ObtzLkyyQMw0fcllmPDe5m8
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                            optionExpand.this.lambda$addControlsForMessage$8$optionExpand(option_labelVar24, discreteSeekBar, i15, z4);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                        }

                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                        }
                    });
                    segmentedSelector3.setListener(new SegmentedSelector.OnSegmentedSelect() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$RCClm-C1837Yo_78IeGv81M8b2U
                        @Override // com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector.OnSegmentedSelect
                        public final void selected(int i15) {
                            optionExpand.this.lambda$addControlsForMessage$9$optionExpand(i15);
                        }
                    });
                    optionexpand2.controlsLayout.addView(shapeChoiceId, layoutParams10);
                    optionexpand2.controlsLayout.addView(option_labelVar20);
                    optionexpand2.controlsLayout.addView(slider_uiVar19);
                    optionexpand2.controlsLayout.addView(new section_title(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.fill_fill)));
                    optionexpand2.controlsLayout.addView(option_labelVar21);
                    optionexpand2.controlsLayout.addView(slider_uiVar20);
                    optionexpand2.controlsLayout.addView(new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.fill_color), false, 0, 3));
                    optionexpand2.controlsLayout.addView(unifiedcolor_selector4);
                    optionexpand2.controlsLayout.addView(new section_title(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.fill_stroke)));
                    optionexpand2.controlsLayout.addView(option_labelVar22);
                    optionexpand2.controlsLayout.addView(slider_uiVar21);
                    optionexpand2.controlsLayout.addView(option_labelVar23);
                    optionexpand2.controlsLayout.addView(slider_uiVar22);
                    optionexpand2.controlsLayout.addView(new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.stroke_fill_color), false, 0, 3));
                    optionexpand2.controlsLayout.addView(unifiedcolor_selector5);
                    optionexpand2.controlsLayout.addView(segmentedSelector3, layoutParams11);
                    optionexpand2.controlsLayout.addView(option_labelVar24);
                    optionexpand2.controlsLayout.addView(slider_uiVar23);
                    optionexpand2.positiveAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.59
                        @Override // java.lang.Runnable
                        public void run() {
                            String strAddNewShape;
                            try {
                                Bundle bundle = optionExpand.this.callback.shapesCreatorTool.toBundle();
                                Rect boundingBox = optionExpand.this.callback.shapesCreatorTool.getBoundingBox();
                                if (!commonFuncs.isValidRect(boundingBox)) {
                                    Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_save_image), 0).show();
                                    return;
                                }
                                Bitmap bitmapFromShape = ShapesCreatorRenderer.getBitmapFromShape(optionExpand.this.callback.shapesCreatorTool, 2, boundingBox);
                                File cacheFile = commonFuncs.getCacheFile(commonFuncs.generateName("drawingShape"));
                                commonFuncs.saveFile(bitmapFromShape, cacheFile, 1);
                                if (optionExpand.this.callback.shapesCreatorTool.editShapeReference != null) {
                                    strAddNewShape = optionExpand.this.callback.shapesCreatorTool.editShapeReference.reference;
                                    optionExpand.this.callback.saveCurrShapeState(optionExpand.this.callback.shapesCreatorTool.editShapeReference);
                                    optionExpand.this.callback.shapesCreatorTool.editShapeReference.editSrc(ShapeComponent.SHAPE_TYPE_SHAPE, new ImageSource(cacheFile.getPath()), true, boundingBox.width(), boundingBox.height());
                                    if (optionExpand.this.callback.shapesCreatorTool.changedGeometry) {
                                        optionExpand.this.callback.shapesCreatorTool.editShapeReference.rotateShape(0);
                                        optionExpand.this.callback.shapesCreatorTool.editShapeReference.setX(boundingBox.left);
                                        optionExpand.this.callback.shapesCreatorTool.editShapeReference.setY(boundingBox.top);
                                    }
                                } else {
                                    strAddNewShape = optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_SHAPE, new ImageSource(cacheFile.getPath()), false, boundingBox.left, boundingBox.top, boundingBox.width(), boundingBox.height());
                                }
                                optionExpand.this.getTextContainer().getShapeByRef(strAddNewShape).setShapeData(bundle);
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        }
                    };
                }
                if (optionexpand2.callback.drawingPanel != null) {
                    if (i3 == -30) {
                        optionexpand2.callback.drawingPanel.setVisibility(0);
                        optionexpand2.callback.drawingPanel.restoreOptions();
                        optionexpand2.callback.drawingPanel.setCurrColor(ViewCompat.MEASURED_STATE_MASK);
                        optionexpand2.callback.drawingPanel.setCurrStrokeWidth(optionexpand2.dpToPixels(5));
                        optionexpand2.callback.drawingPanel.setCurrBlur(0);
                        optionexpand2.callback.drawingPanel.setCurrFill(false);
                        optionexpand2.callback.drawingPanel.setCurrNeon(false);
                        optionexpand2.callback.drawingPanel.setCurrDashed(false);
                        LinearLayout linearLayout9 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout9.setOrientation(0);
                        LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(40), optionexpand2.dpToPixels(40));
                        ImageButton imageButton12 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton13 = new ImageButton(optionexpand2.v.getContext());
                        final ImageButton imageButton14 = new ImageButton(optionexpand2.v.getContext());
                        imageButton12.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.round_button_style));
                        imageButton13.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.round_button_style));
                        imageButton14.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.round_button_style));
                        imageButton12.setColorFilter(appDefault.blueHighlightColor);
                        imageButton13.setColorFilter(appDefault.blueHighlightColor);
                        imageButton14.setColorFilter(appDefault.blueHighlightColor);
                        imageButton12.setImageDrawable(getResources().getDrawable(R.drawable.controls_undo));
                        imageButton13.setImageDrawable(getResources().getDrawable(R.drawable.controls_clear));
                        imageButton14.setImageDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.draw_erase));
                        imageButton12.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.60
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.callback.drawingPanel.undo();
                            }
                        });
                        imageButton13.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.61
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.callback.drawingPanel.clearMe();
                            }
                        });
                        final unifiedColor_selector unifiedcolor_selector6 = new unifiedColor_selector(optionexpand2.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, ViewCompat.MEASURED_STATE_MASK, null);
                        imageButton14.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.62
                            boolean enabled = false;

                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                this.enabled = !this.enabled;
                                imageButton14.setSelected(this.enabled);
                                optionExpand.this.callback.drawingPanel.setCurrPenType(this.enabled ? DrawingPanel.PenType.eraser : DrawingPanel.PenType.default_pen);
                                unifiedcolor_selector6.setVisibility(this.enabled ? 8 : 0);
                            }
                        });
                        layoutParams13.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams13.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams12.gravity = 17;
                        linearLayout9.addView(imageButton12, layoutParams13);
                        linearLayout9.addView(imageButton13, layoutParams13);
                        linearLayout9.addView(imageButton14, layoutParams13);
                        optionexpand2.controlsLayout.addView(linearLayout9, layoutParams12);
                        unifiedcolor_selector6.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.63
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i15, int i16, GradientMaker.GradientFill gradientFill) {
                                optionExpand.this.callback.drawingPanel.setCurrColor(i16);
                            }
                        });
                        final option_label option_labelVar25 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_pen_size), true, optionexpand2.dpToPixels(5), 3);
                        slider_ui slider_uiVar24 = new slider_ui(optionexpand2.v.getContext(), 1, optionexpand2.dpToPixels(40), optionexpand2.callback.drawingPanel.getCurrStrokeWidth());
                        final option_label option_labelVar26 = new option_label(optionexpand2.v.getContext(), optionexpand2.getString(R.string.smoothness), true, optionexpand2.callback.drawingPanel.getSmoothness(), 2);
                        slider_ui slider_uiVar25 = new slider_ui(optionexpand2.v.getContext(), 0, 100, optionexpand2.callback.drawingPanel.getSmoothness());
                        slider_uiVar25.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.64
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                optionExpand.this.callback.drawingPanel.setSmoothness(i15);
                                option_labelVar26.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        final option_label option_labelVar27 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_blur_radius), true, 0, 3);
                        slider_ui slider_uiVar26 = new slider_ui(optionexpand2.v.getContext(), 0, 25, 0);
                        final option_toggle option_toggleVar6 = new option_toggle(optionexpand2.v.getContext(), false, null);
                        final option_toggle option_toggleVar7 = new option_toggle(optionexpand2.v.getContext(), false, null);
                        option_toggleVar6.setOnCheckedChange(new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.65
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                if (option_toggleVar7.getState() && z4) {
                                    option_toggleVar7.toggle(false);
                                }
                                optionExpand.this.callback.drawingPanel.setCurrFill(z4);
                            }
                        });
                        option_toggleVar7.setOnCheckedChange(new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.66
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                if (option_toggleVar6.getState() && z4) {
                                    option_toggleVar6.toggle(false);
                                }
                                optionExpand.this.callback.drawingPanel.setCurrDashed(z4);
                            }
                        });
                        option_toggle option_toggleVar8 = new option_toggle(optionexpand2.v.getContext(), false, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.67
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                optionExpand.this.callback.drawingPanel.setCurrNeon(z4);
                            }
                        });
                        option_toggleVar6.setToggleLabel(optionexpand2.callback.getString(R.string.drawing_fill));
                        option_toggleVar7.setToggleLabel(optionexpand2.callback.getString(R.string.drawing_dashed));
                        option_toggleVar8.setToggleLabel(optionexpand2.callback.getString(R.string.drawing_neon));
                        slider_uiVar24.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.68
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                optionExpand.this.callback.drawingPanel.setCurrStrokeWidth(i15);
                                option_labelVar25.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar26.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.69
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                optionExpand.this.callback.drawingPanel.setCurrBlur(i15);
                                option_labelVar27.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.controlsLayout.addView(unifiedcolor_selector6);
                        optionexpand2.controlsLayout.addView(option_labelVar25);
                        optionexpand2.controlsLayout.addView(slider_uiVar24);
                        optionexpand2.controlsLayout.addView(option_labelVar26);
                        optionexpand2.controlsLayout.addView(slider_uiVar25);
                        optionexpand2.controlsLayout.addView(option_toggleVar6);
                        optionexpand2.controlsLayout.addView(option_toggleVar7);
                        optionexpand2.controlsLayout.addView(option_toggleVar8);
                        optionexpand2.controlsLayout.addView(option_labelVar27);
                        optionexpand2.controlsLayout.addView(slider_uiVar26);
                        optionexpand2.positiveAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.70
                            @Override // java.lang.Runnable
                            public void run() {
                                if (optionExpand.this.callback.drawingPanel.drawingsEmpty()) {
                                    Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_no_draw), 0).show();
                                    return;
                                }
                                Bitmap bitmapFromDrawing = DrawingPanelRenderer.getBitmapFromDrawing(optionExpand.this.callback.drawingPanel, (int) 2.0f);
                                Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(bitmapFromDrawing);
                                if (autoCropBound.right != -1 && autoCropBound.left != -1 && autoCropBound.top != -1 && autoCropBound.bottom != -1) {
                                    Bitmap bitmapAutoCropBitmap = DrawingPanelRenderer.autoCropBitmap(bitmapFromDrawing, autoCropBound);
                                    String strGenerateName = commonFuncs.generateName("drawing");
                                    float f = autoCropBound.left / 2.0f;
                                    float f2 = autoCropBound.top / 2.0f;
                                    float fWidth = autoCropBound.width() / 2.0f;
                                    float fHeight = autoCropBound.height() / 2.0f;
                                    File cacheFile = commonFuncs.getCacheFile(strGenerateName);
                                    commonFuncs.saveFile(bitmapAutoCropBitmap, cacheFile, 1);
                                    optionExpand.this.getTextContainer().addNewShape(ShapeComponent.SHAPE_TYPE_DRAWING, new ImageSource(cacheFile.getPath()), false, f, f2, fWidth, fHeight);
                                    return;
                                }
                                Toast.makeText(optionExpand.this.v.getContext(), optionExpand.this.callback.getString(R.string.error_no_draw), 0).show();
                            }
                        };
                    }
                }
                if (i3 == 33) {
                    final int type = optionexpand2.callback.usedImage.getType();
                    final int currColor = optionexpand2.callback.usedImage.getCurrColor();
                    final GradientMaker.GradientFill currGradient = optionexpand2.callback.usedImage.getCurrGradient();
                    if (type == unifiedColor_selector.TYPE_COLOR || type == unifiedColor_selector.TYPE_GRADIENT) {
                        i14 = type;
                    } else {
                        i14 = unifiedColor_selector.TYPE_COLOR;
                    }
                    unifiedColor_selector unifiedcolor_selector7 = new unifiedColor_selector(optionexpand2.v.getContext(), true, i14, currColor, currGradient);
                    unifiedcolor_selector7.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.71
                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                        public void colorChanged(int i15, int i16, GradientMaker.GradientFill gradientFill) {
                            if (i15 == unifiedColor_selector.TYPE_COLOR) {
                                optionExpand.this.callback.usedImage.setAsColor(i16);
                            } else if (i15 == unifiedColor_selector.TYPE_GRADIENT) {
                                optionExpand.this.callback.usedImage.setAsGradient(gradientFill);
                            }
                            optionExpand.this.callback.updateBackground();
                        }
                    });
                    optionexpand2.controlsLayout.addView(unifiedcolor_selector7);
                    optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.72
                        @Override // java.lang.Runnable
                        public void run() {
                            optionExpand.this.callback.setBgFillOptions(type, currColor, currGradient);
                        }
                    };
                } else if (i3 == 43) {
                    final CurrImage currImageCopy = optionexpand2.callback.usedImage.copy();
                    currImageCopy.shouldUnloadBitmap = true;
                    presets_holder presets_holderVar = new presets_holder(optionexpand2.v.getContext());
                    optionexpand2.controlsLayout.addView(presets_holderVar);
                    optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.73
                        @Override // java.lang.Runnable
                        public void run() {
                            optionExpand.this.callback.setUsedImage(currImageCopy);
                            optionExpand.this.callback.updateBackground(true);
                        }
                    };
                    optionexpand2.DoBgImagesJob(presets_holderVar, i3);
                }
                if (getSelectedShape() != null) {
                    if ((i3 == 21 || i3 == 22) && getSelectedShape().getShapeType() == ShapeComponent.SHAPE_TYPE_STICKER) {
                        final presets_holder presets_holderVar2 = new presets_holder(optionexpand2.v.getContext());
                        LinearLayout linearLayout10 = new LinearLayout(optionexpand2.v.getContext());
                        View.inflate(optionexpand2.v.getContext(), R.layout.sticker_type, linearLayout10);
                        final ImageSource imageSource = getSelectedShape().getImageSource();
                        final SegmentedGroup segmentedGroup = (SegmentedGroup) linearLayout10.findViewById(R.id.segmented_types);
                        if (appDefault.isPremium) {
                            i12 = 1;
                            ((RadioButton) segmentedGroup.findViewById(R.id.premium_rButton)).setChecked(true);
                        } else {
                            i12 = 1;
                        }
                        segmentedGroup.setLayerType(i12, null);
                        segmentedGroup.setTintColor(Color.parseColor("#e91e63"), -1);
                        LinearLayout.LayoutParams layoutParams14 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams14.gravity = i12;
                        optionexpand2.controlsLayout.addView(linearLayout10, layoutParams14);
                        optionexpand2.controlsLayout.addView(presets_holderVar2);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.74
                            @Override // java.lang.Runnable
                            public void run() {
                                int i15 = i3;
                                if (i15 == 21) {
                                    optionExpand.this.getTextContainer().removeCurrentObject();
                                } else if (i15 == 22) {
                                    optionExpand.this.getTextContainer().editCurrShape(ShapeComponent.SHAPE_TYPE_STICKER, imageSource, false, 0, 0);
                                }
                            }
                        };
                        optionexpand2.positiveAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.75
                            @Override // java.lang.Runnable
                            public void run() {
                                if (i3 == 21 && optionExpand.this.getSelectedShape().isEmptySticker()) {
                                    optionExpand.this.getTextContainer().removeCurrentObject();
                                }
                            }
                        };
                        segmentedGroup.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.76
                            @Override // android.widget.RadioGroup.OnCheckedChangeListener
                            public void onCheckedChanged(RadioGroup radioGroup, int i15) {
                                int i16 = 1;
                                if (i15 == R.id.premium_rButton && !appDefault.isPremium) {
                                    optionExpand.this.callback.unlockPremium();
                                    ((RadioButton) segmentedGroup.findViewById(R.id.sticker_rButton)).setChecked(true);
                                } else {
                                    if (i15 != R.id.sticker_rButton) {
                                        i16 = i15 == R.id.emoji_rButton ? 2 : 4;
                                    }
                                    optionExpand.this.DoStickersJob(presets_holderVar2, i3, i16);
                                }
                            }
                        });
                        if (appDefault.isPremium) {
                            i13 = 4;
                        } else {
                            i13 = 1;
                        }
                        optionexpand2.DoStickersJob(presets_holderVar2, i3, i13);
                    } else if (i3 == 38) {
                        final float f = getSelectedShape().width_f;
                        final float f2 = getSelectedShape().height_f;
                        int iMax = Math.max(1, (int) ((f / MainActivity.helperClass.getContainerWidth()) * 100.0f));
                        int iMax2 = Math.max(1, (int) ((f2 / MainActivity.helperClass.getContainerHeight()) * 100.0f));
                        option_label option_labelVar28 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_maintain_ratio), false, 0, 3);
                        final option_label option_labelVar29 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_width), true, iMax, 2);
                        final option_label option_labelVar30 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_height), true, iMax2, 2);
                        final option_toggle option_toggleVar9 = new option_toggle(optionexpand2.v.getContext(), true, null);
                        final slider_ui slider_uiVar27 = new slider_ui(optionexpand2.v.getContext(), 1, 100, iMax);
                        final slider_ui slider_uiVar28 = new slider_ui(optionexpand2.v.getContext(), 1, 100, iMax2);
                        optionexpand2.controlsLayout.addView(option_labelVar28);
                        optionexpand2.controlsLayout.addView(option_toggleVar9);
                        optionexpand2.controlsLayout.addView(option_labelVar29);
                        optionexpand2.controlsLayout.addView(slider_uiVar27);
                        optionexpand2.controlsLayout.addView(option_labelVar30);
                        optionexpand2.controlsLayout.addView(slider_uiVar28);
                        slider_uiVar27.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.77
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                if (z4) {
                                    float f3 = optionExpand.this.getSelectedShape().width_f;
                                    float f4 = optionExpand.this.getSelectedShape().height_f;
                                    float containerWidth = (i15 / 100.0f) * MainActivity.helperClass.getContainerWidth();
                                    float f5 = (containerWidth / f3) * f4;
                                    ShapeComponent selectedShape = optionExpand.this.getSelectedShape();
                                    if (option_toggleVar9.getState()) {
                                        f4 = f5;
                                    }
                                    selectedShape.setDims(containerWidth, f4);
                                    option_labelVar29.setValue(Math.max(1, (int) ((containerWidth / MainActivity.helperClass.getContainerWidth()) * 100.0f)));
                                    if (option_toggleVar9.getState()) {
                                        int iMax3 = Math.max(1, (int) ((f5 / MainActivity.helperClass.getContainerHeight()) * 100.0f));
                                        slider_uiVar28.setBarValue(iMax3);
                                        option_labelVar30.setValue(iMax3);
                                    }
                                }
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar28.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.78
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                if (z4) {
                                    float f3 = optionExpand.this.getSelectedShape().width_f;
                                    float f4 = optionExpand.this.getSelectedShape().height_f;
                                    float containerHeight = (i15 / 100.0f) * MainActivity.helperClass.getContainerHeight();
                                    float f5 = (containerHeight / f4) * f3;
                                    ShapeComponent selectedShape = optionExpand.this.getSelectedShape();
                                    if (option_toggleVar9.getState()) {
                                        f3 = f5;
                                    }
                                    selectedShape.setDims(f3, containerHeight);
                                    option_labelVar30.setValue(Math.max(1, (int) ((containerHeight / MainActivity.helperClass.getContainerHeight()) * 100.0f)));
                                    if (option_toggleVar9.getState()) {
                                        int iMax3 = Math.max(1, (int) ((f5 / MainActivity.helperClass.getContainerWidth()) * 100.0f));
                                        slider_uiVar27.setBarValue(iMax3);
                                        option_labelVar29.setValue(iMax3);
                                    }
                                }
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.79
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setDims(f, f2);
                            }
                        };
                    } else if (i3 == 36) {
                        final float x = getSelectedShape().getX();
                        final float y = getSelectedShape().getY();
                        scrollableLinearLayout scrollablelinearlayout4 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        LinearLayout.LayoutParams layoutParams15 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams16 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        ImageButton imageButton15 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton16 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton17 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton18 = new ImageButton(optionexpand2.v.getContext());
                        imageButton15.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton16.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton17.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton18.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton15.setColorFilter(appDefault.blueHighlightColor);
                        imageButton16.setColorFilter(appDefault.blueHighlightColor);
                        imageButton17.setColorFilter(appDefault.blueHighlightColor);
                        imageButton18.setColorFilter(appDefault.blueHighlightColor);
                        imageButton15.setImageDrawable(getResources().getDrawable(R.drawable.controls_left));
                        imageButton16.setImageDrawable(getResources().getDrawable(R.drawable.controls_right));
                        imageButton17.setImageDrawable(getResources().getDrawable(R.drawable.controls_top));
                        imageButton18.setImageDrawable(getResources().getDrawable(R.drawable.controls_bottom));
                        final option_label option_labelVar31 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_move_by), true, optionexpand2.dpToPixels(3), 5);
                        final slider_ui slider_uiVar29 = new slider_ui(optionexpand2.v.getContext(), 1, optionexpand2.dpToPixels(10), optionexpand2.dpToPixels(3));
                        slider_uiVar29.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.80
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                option_labelVar31.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        imageButton15.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.81
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setX(optionExpand.this.getSelectedShape().getX() - slider_uiVar29.getBarValue());
                            }
                        });
                        imageButton16.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.82
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setX(optionExpand.this.getSelectedShape().getX() + slider_uiVar29.getBarValue());
                            }
                        });
                        imageButton17.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.83
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setY(optionExpand.this.getSelectedShape().getY() - slider_uiVar29.getBarValue());
                            }
                        });
                        imageButton18.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.84
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setY(optionExpand.this.getSelectedShape().getY() + slider_uiVar29.getBarValue());
                            }
                        });
                        layoutParams16.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams16.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams15.gravity = 17;
                        layoutParams15.topMargin = optionexpand2.dpToPixels(7);
                        scrollablelinearlayout4.add(imageButton15, layoutParams16);
                        scrollablelinearlayout4.add(imageButton16, layoutParams16);
                        scrollablelinearlayout4.add(imageButton17, layoutParams16);
                        scrollablelinearlayout4.add(imageButton18, layoutParams16);
                        optionexpand2.controlsLayout.addView(option_labelVar31);
                        optionexpand2.controlsLayout.addView(slider_uiVar29);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout4, layoutParams15);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.85
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setX(x);
                                optionExpand.this.getSelectedShape().setY(y);
                            }
                        };
                    } else if (i == 37) {
                        final float x2 = getSelectedShape().getX();
                        final float y2 = getSelectedShape().getY();
                        scrollableLinearLayout scrollablelinearlayout5 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        scrollableLinearLayout scrollablelinearlayout6 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        LinearLayout.LayoutParams layoutParams17 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams18 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        ImageButton imageButton19 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton20 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton21 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton22 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton23 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton24 = new ImageButton(optionexpand2.v.getContext());
                        imageButton19.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton21.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton22.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton24.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton20.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton23.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton19.setColorFilter(appDefault.blueHighlightColor);
                        imageButton21.setColorFilter(appDefault.blueHighlightColor);
                        imageButton22.setColorFilter(appDefault.blueHighlightColor);
                        imageButton24.setColorFilter(appDefault.blueHighlightColor);
                        imageButton20.setColorFilter(appDefault.blueHighlightColor);
                        imageButton23.setColorFilter(appDefault.blueHighlightColor);
                        imageButton19.setImageDrawable(getResources().getDrawable(R.drawable.align_left_controls));
                        imageButton21.setImageDrawable(getResources().getDrawable(R.drawable.align_right_controls));
                        imageButton22.setImageDrawable(getResources().getDrawable(R.drawable.align_top_controls));
                        imageButton24.setImageDrawable(getResources().getDrawable(R.drawable.align_bottom_controls));
                        imageButton20.setImageDrawable(getResources().getDrawable(R.drawable.align_horizontal_center));
                        imageButton23.setImageDrawable(getResources().getDrawable(R.drawable.align_vertical_center));
                        imageButton19.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.86
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setX(0.0f);
                            }
                        });
                        imageButton20.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.87
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setX((MainActivity.helperClass.getContainerWidth() / 2.0f) - (optionExpand.this.getSelectedShape().width_f / 2.0f));
                            }
                        });
                        imageButton21.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.88
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setX(MainActivity.helperClass.getContainerWidth() - optionExpand.this.getSelectedShape().width_f);
                            }
                        });
                        imageButton22.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.89
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setY(0.0f);
                            }
                        });
                        imageButton23.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.90
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setY((MainActivity.helperClass.getContainerHeight() / 2.0f) - (optionExpand.this.getSelectedShape().height_f / 2.0f));
                            }
                        });
                        imageButton24.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.91
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                optionExpand.this.getSelectedShape().setY(MainActivity.helperClass.getContainerHeight() - optionExpand.this.getSelectedShape().height_f);
                            }
                        });
                        layoutParams18.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams18.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams17.gravity = 17;
                        layoutParams17.topMargin = optionexpand2.dpToPixels(7);
                        scrollablelinearlayout5.add(imageButton19, layoutParams18);
                        scrollablelinearlayout5.add(imageButton20, layoutParams18);
                        scrollablelinearlayout5.add(imageButton21, layoutParams18);
                        scrollablelinearlayout6.add(imageButton22, layoutParams18);
                        scrollablelinearlayout6.add(imageButton23, layoutParams18);
                        scrollablelinearlayout6.add(imageButton24, layoutParams18);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout5, layoutParams17);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout6, layoutParams17);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.92
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setX(x2);
                                optionExpand.this.getSelectedShape().setY(y2);
                            }
                        };
                    } else if (i == 61) {
                        final Boolean boolValueOf = Boolean.valueOf(getSelectedShape().isEmbossEnabled());
                        final int embossLightAngle = getSelectedShape().getEmbossLightAngle();
                        final int embossIntensity = getSelectedShape().getEmbossIntensity();
                        final int embossAmbient = getSelectedShape().getEmbossAmbient();
                        final int embossHardness = getSelectedShape().getEmbossHardness();
                        final int embossBevel = getSelectedShape().getEmbossBevel();
                        final LinearLayout linearLayout11 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout11.setVisibility(boolValueOf.booleanValue() ? 0 : 8);
                        linearLayout11.setOrientation(1);
                        option_toggle option_toggleVar10 = new option_toggle(optionexpand2.v.getContext(), boolValueOf.booleanValue(), new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.93
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout11.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().setEmboss(z4, optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                            }
                        });
                        final option_label option_labelVar32 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_light_direction), true, embossLightAngle, 1);
                        seekArc_ui seekarc_ui = new seekArc_ui(optionexpand2.v.getContext(), embossLightAngle, new SeekArc.OnSeekArcChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.94
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onProgressChanged(SeekArc seekArc, int i15, boolean z4) {
                                optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), i15, optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                option_labelVar32.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onStartTrackingTouch(SeekArc seekArc) {
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onStopTrackingTouch(SeekArc seekArc) {
                            }
                        });
                        seekarc_ui.ignoreInterceptTouchFor(getScroller());
                        final option_label option_labelVar33 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_intensity), true, embossIntensity, 3);
                        slider_ui slider_uiVar30 = new slider_ui(optionexpand2.v.getContext(), 0, 100, embossIntensity);
                        final option_label option_labelVar34 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_ambient_light), true, embossAmbient, 3);
                        slider_ui slider_uiVar31 = new slider_ui(optionexpand2.v.getContext(), 0, 100, embossAmbient);
                        final option_label option_labelVar35 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_specular_hardness), true, embossHardness, 3);
                        slider_ui slider_uiVar32 = new slider_ui(optionexpand2.v.getContext(), 0, 100, embossHardness);
                        final option_label option_labelVar36 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_bevel), true, embossBevel, 3);
                        slider_ui slider_uiVar33 = new slider_ui(optionexpand2.v.getContext(), 1, 100, embossBevel);
                        slider_uiVar30.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.95
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), i15, optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                option_labelVar33.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar31.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.96
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), i15, optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                option_labelVar34.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar32.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.97
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), i15, optionExpand.this.getSelectedShape().getEmbossBevel());
                                option_labelVar35.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar33.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.98
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i15, boolean z4) {
                                optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), i15);
                                option_labelVar36.setValue(i15);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        linearLayout11.addView(option_labelVar32);
                        linearLayout11.addView(seekarc_ui);
                        linearLayout11.addView(new section_title(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.advanced)));
                        linearLayout11.addView(option_labelVar33);
                        linearLayout11.addView(slider_uiVar30);
                        linearLayout11.addView(option_labelVar34);
                        linearLayout11.addView(slider_uiVar31);
                        linearLayout11.addView(option_labelVar35);
                        linearLayout11.addView(slider_uiVar32);
                        linearLayout11.addView(option_labelVar36);
                        linearLayout11.addView(slider_uiVar33);
                        optionexpand2.controlsLayout.addView(option_toggleVar10);
                        optionexpand2.controlsLayout.addView(linearLayout11, new LinearLayout.LayoutParams(-2, -2));
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.99
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setEmboss(boolValueOf.booleanValue(), embossLightAngle, embossIntensity, embossAmbient, embossHardness, embossBevel);
                            }
                        };
                    } else if (i == 63) {
                        final int iDpToPixels2 = optionexpand2.dpToPixels(R.styleable.AppCompatTheme_windowNoTitle);
                        final int iSqrt2 = (int) (Math.sqrt(Math.pow(MainActivity.helperClass.getContainerHeight(), 2.0d) + Math.pow(MainActivity.helperClass.getContainerWidth(), 2.0d)) * 0.6000000238418579d);
                        final boolean zIsThreeDEnabled2 = getSelectedShape().isThreeDEnabled();
                        final int threeDViewType2 = getSelectedShape().getThreeDViewType();
                        final int threeDDepth = getSelectedShape().getThreeDDepth();
                        final int threeDDepthFillType2 = getSelectedShape().getThreeDDepthFillType();
                        final int threeDDepthColorFill = getSelectedShape().getThreeDDepthColorFill();
                        final GradientMaker.GradientFill threeDDepthGradientFill = getSelectedShape().getThreeDDepthGradientFill();
                        final boolean zIsThreeDDepthColorAutomatic = getSelectedShape().isThreeDDepthColorAutomatic();
                        final int threeDDepthDarken = getSelectedShape().getThreeDDepthDarken();
                        final boolean zIsThreeDStokeInclude = getSelectedShape().isThreeDStokeInclude();
                        final int textRotationX = getSelectedShape().getTextRotationX();
                        final int textRotationY = getSelectedShape().getTextRotationY();
                        final int i15 = getSelectedShape().angle;
                        final int threeDObliqueAngle = getSelectedShape().getThreeDObliqueAngle();
                        final boolean zIsThreeDLightingEnabled = getSelectedShape().isThreeDLightingEnabled();
                        final int embossLightAngle2 = getSelectedShape().getEmbossLightAngle();
                        final int threeDLightingIntensity = getSelectedShape().getThreeDLightingIntensity();
                        final int threeDLightingShadow = getSelectedShape().getThreeDLightingShadow();
                        final int threeDLightingSpecularHardness = getSelectedShape().getThreeDLightingSpecularHardness();
                        final LinearLayout linearLayout12 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout12.setVisibility(zIsThreeDEnabled2 ? 0 : 8);
                        linearLayout12.setOrientation(1);
                        option_toggle option_toggleVar11 = new option_toggle(optionexpand2.v.getContext(), zIsThreeDEnabled2, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.100
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout12.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().set3dEnabled(z4);
                            }
                        });
                        LinearLayout linearLayout13 = new LinearLayout(optionexpand2.v.getContext());
                        View.inflate(optionexpand2.v.getContext(), R.layout.type_preset, linearLayout13);
                        SegmentedGroup segmentedGroup2 = (SegmentedGroup) linearLayout13.findViewById(R.id.segmented_types);
                        segmentedGroup2.setLayerType(1, null);
                        segmentedGroup2.setTintColor(Color.parseColor("#e91e63"), -1);
                        RadioButton radioButton6 = (RadioButton) segmentedGroup2.findViewById(R.id.perspective_rButton);
                        RadioButton radioButton7 = (RadioButton) segmentedGroup2.findViewById(R.id.oblique_rButton);
                        final option_label option_labelVar37 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.depth1), true, optionexpand2.toPercent(threeDDepth, threeDDepthFillType2 == 3 ? iSqrt2 : iDpToPixels2), 3);
                        slider_ui slider_uiVar34 = new slider_ui(optionexpand2.v.getContext(), 1, 100, optionexpand2.toPercent(threeDDepth, threeDDepthFillType2 == 3 ? iSqrt2 : iDpToPixels2));
                        View option_labelVar38 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.depth_color), false, 0, 3);
                        final unifiedColor_selector unifiedcolor_selector8 = new unifiedColor_selector(optionexpand2.v.getContext(), true, threeDDepthFillType2, threeDDepthColorFill, threeDDepthGradientFill);
                        unifiedcolor_selector8.setIsAutomatic(zIsThreeDDepthColorAutomatic);
                        unifiedcolor_selector8.setShowAutomatic(true, zIsThreeDDepthColorAutomatic);
                        final option_label option_labelVar39 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.darken), true, threeDDepthDarken, 2);
                        slider_ui slider_uiVar35 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDDepthDarken);
                        View option_labelVar40 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.extrude_stroke), false, 0, 3);
                        View option_toggleVar12 = new option_toggle(optionexpand2.v.getContext(), zIsThreeDStokeInclude, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.101
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                optionExpand.this.getSelectedShape().set3dDepth(optionExpand.this.getSelectedShape().getThreeDDepth(), optionExpand.this.getSelectedShape().getThreeDDepthDarken(), optionExpand.this.getSelectedShape().getThreeDQuality(), z4);
                            }
                        });
                        final option_label option_labelVar41 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.x_rot), true, textRotationX, 1);
                        slider_ui slider_uiVar36 = new slider_ui(optionexpand2.v.getContext(), -80, 80, textRotationX);
                        final option_label option_labelVar42 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.y_rot), true, textRotationY, 1);
                        slider_ui slider_uiVar37 = new slider_ui(optionexpand2.v.getContext(), -80, 80, textRotationY);
                        final option_label option_labelVar43 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.z_rot), true, i15, 1);
                        slider_ui slider_uiVar38 = new slider_ui(optionexpand2.v.getContext(), -180, 180, i15);
                        final option_label option_labelVar44 = new option_label(optionexpand2.v.getContext(), "oblique angle", true, threeDObliqueAngle, 1);
                        seekArc_ui seekarc_ui2 = new seekArc_ui(optionexpand2.v.getContext(), threeDObliqueAngle, new SeekArc.OnSeekArcChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.102
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onProgressChanged(SeekArc seekArc, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().set3dObliqueAngle(i16);
                                option_labelVar44.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onStartTrackingTouch(SeekArc seekArc) {
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onStopTrackingTouch(SeekArc seekArc) {
                            }
                        });
                        seekarc_ui2.ignoreInterceptTouchFor(getScroller());
                        final LinearLayout linearLayout14 = new LinearLayout(optionexpand2.v.getContext());
                        final LinearLayout linearLayout15 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout14.setOrientation(1);
                        linearLayout15.setOrientation(1);
                        linearLayout14.addView(option_labelVar41);
                        linearLayout14.addView(slider_uiVar36);
                        linearLayout14.addView(option_labelVar42);
                        linearLayout14.addView(slider_uiVar37);
                        linearLayout15.addView(option_labelVar44);
                        linearLayout15.addView(seekarc_ui2);
                        final LinearLayout linearLayout16 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout16.setOrientation(1);
                        View option_toggleVar13 = new option_toggle(optionexpand2.v.getContext(), zIsThreeDLightingEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.103
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout16.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().set3dLighting(z4, optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getThreeDLightingIntensity(), optionExpand.this.getSelectedShape().getThreeDLightingShadow(), optionExpand.this.getSelectedShape().getThreeDLightingSpecularHardness());
                            }
                        });
                        final option_label option_labelVar45 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_light_direction), true, embossLightAngle2, 1);
                        seekArc_ui seekarc_ui3 = new seekArc_ui(optionexpand2.v.getContext(), embossLightAngle2, new SeekArc.OnSeekArcChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.104
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onProgressChanged(SeekArc seekArc, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().setEmboss(optionExpand.this.getSelectedShape().isEmbossEnabled(), i16, optionExpand.this.getSelectedShape().getEmbossIntensity(), optionExpand.this.getSelectedShape().getEmbossAmbient(), optionExpand.this.getSelectedShape().getEmbossHardness(), optionExpand.this.getSelectedShape().getEmbossBevel());
                                option_labelVar45.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onStartTrackingTouch(SeekArc seekArc) {
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                            public void onStopTrackingTouch(SeekArc seekArc) {
                            }
                        });
                        seekarc_ui3.ignoreInterceptTouchFor(getScroller());
                        final option_label option_labelVar46 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_intensity), true, threeDLightingIntensity, 3);
                        slider_ui slider_uiVar39 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDLightingIntensity);
                        final option_label option_labelVar47 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.shadow), true, threeDLightingShadow, 3);
                        slider_ui slider_uiVar40 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDLightingShadow);
                        final option_label option_labelVar48 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_specular_hardness), true, threeDLightingSpecularHardness, 3);
                        slider_ui slider_uiVar41 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDLightingSpecularHardness);
                        linearLayout16.addView(option_labelVar45);
                        linearLayout16.addView(seekarc_ui3);
                        linearLayout16.addView(option_labelVar46);
                        linearLayout16.addView(slider_uiVar39);
                        linearLayout16.addView(option_labelVar47);
                        linearLayout16.addView(slider_uiVar40);
                        linearLayout16.addView(option_labelVar48);
                        linearLayout16.addView(slider_uiVar41);
                        if (threeDViewType2 == 1) {
                            radioButton6.setChecked(true);
                            linearLayout14.setVisibility(0);
                            linearLayout15.setVisibility(8);
                        } else if (threeDViewType2 == 3) {
                            radioButton7.setChecked(true);
                            linearLayout14.setVisibility(8);
                            linearLayout15.setVisibility(0);
                        }
                        segmentedGroup2.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.105
                            @Override // android.widget.RadioGroup.OnCheckedChangeListener
                            public void onCheckedChanged(RadioGroup radioGroup, int i16) {
                                if (i16 == R.id.oblique_rButton) {
                                    optionExpand.this.getSelectedShape().set3dViewType(3);
                                    linearLayout14.setVisibility(8);
                                    linearLayout15.setVisibility(0);
                                } else {
                                    if (i16 != R.id.perspective_rButton) {
                                        return;
                                    }
                                    optionExpand.this.getSelectedShape().set3dViewType(1);
                                    linearLayout14.setVisibility(0);
                                    linearLayout15.setVisibility(8);
                                }
                            }
                        });
                        slider_uiVar34.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.106
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().set3dDepth(optionExpand.this.toNum(i16, threeDDepthFillType2 == 3 ? iSqrt2 : iDpToPixels2), optionExpand.this.getSelectedShape().getThreeDDepthDarken(), optionExpand.this.getSelectedShape().getThreeDQuality(), optionExpand.this.getSelectedShape().isThreeDStokeInclude());
                                option_labelVar37.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        unifiedcolor_selector8.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.107
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i16, int i17, GradientMaker.GradientFill gradientFill) {
                                optionExpand.this.getSelectedShape().set3dDepthColor(i16, i17, gradientFill, unifiedcolor_selector8.isAutomatic());
                            }
                        });
                        slider_uiVar35.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.108
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().set3dDepth(optionExpand.this.getSelectedShape().getThreeDDepth(), i16, optionExpand.this.getSelectedShape().getThreeDQuality(), optionExpand.this.getSelectedShape().isThreeDStokeInclude());
                                option_labelVar39.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar36.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.109
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().rotate3d(i16, optionExpand.this.getSelectedShape().getTextRotationY());
                                option_labelVar41.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar37.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.110
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().rotate3d(optionExpand.this.getSelectedShape().getTextRotationX(), i16);
                                option_labelVar42.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar38.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.111
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().rotateShape(i16);
                                option_labelVar43.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar39.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.112
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().set3dLighting(optionExpand.this.getSelectedShape().isThreeDLightingEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), i16, optionExpand.this.getSelectedShape().getThreeDLightingShadow(), optionExpand.this.getSelectedShape().getThreeDLightingSpecularHardness());
                                option_labelVar46.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar40.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.113
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().set3dLighting(optionExpand.this.getSelectedShape().isThreeDLightingEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getThreeDLightingIntensity(), i16, optionExpand.this.getSelectedShape().getThreeDLightingSpecularHardness());
                                option_labelVar47.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar41.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.114
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().set3dLighting(optionExpand.this.getSelectedShape().isThreeDLightingEnabled(), optionExpand.this.getSelectedShape().getEmbossLightAngle(), optionExpand.this.getSelectedShape().getThreeDLightingIntensity(), optionExpand.this.getSelectedShape().getThreeDLightingShadow(), i16);
                                option_labelVar48.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        linearLayout12.addView(new option_label(this.v.getContext(), this.callback.getString(R.string.view_type), false, 0, 3));
                        linearLayout12.addView(linearLayout13);
                        linearLayout12.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.depth)));
                        linearLayout12.addView(option_labelVar37);
                        linearLayout12.addView(slider_uiVar34);
                        linearLayout12.addView(option_labelVar38);
                        linearLayout12.addView(unifiedcolor_selector8);
                        linearLayout12.addView(option_labelVar39);
                        linearLayout12.addView(slider_uiVar35);
                        if (getSelectedShape().getStrokeEnabled()) {
                            linearLayout12.addView(option_labelVar40);
                            linearLayout12.addView(option_toggleVar12);
                        }
                        linearLayout12.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.rotation_3d)));
                        linearLayout12.addView(linearLayout14);
                        linearLayout12.addView(linearLayout15);
                        linearLayout12.addView(option_labelVar43);
                        linearLayout12.addView(slider_uiVar38);
                        linearLayout12.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.simulate_lighting)));
                        linearLayout12.addView(option_toggleVar13);
                        linearLayout12.addView(linearLayout16);
                        this.controlsLayout.addView(option_toggleVar11);
                        this.controlsLayout.addView(linearLayout12);
                        this.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.115
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().freezeFullRedraw();
                                optionExpand.this.getSelectedShape().set3dEnabled(zIsThreeDEnabled2);
                                optionExpand.this.getSelectedShape().set3dViewType(threeDViewType2);
                                optionExpand.this.getSelectedShape().set3dDepth(threeDDepth, threeDDepthDarken, optionExpand.this.getSelectedShape().getThreeDQuality(), zIsThreeDStokeInclude);
                                optionExpand.this.getSelectedShape().set3dDepthColor(threeDDepthFillType2, threeDDepthColorFill, threeDDepthGradientFill, zIsThreeDDepthColorAutomatic);
                                optionExpand.this.getSelectedShape().set3dLighting(zIsThreeDLightingEnabled, embossLightAngle2, threeDLightingIntensity, threeDLightingShadow, threeDLightingSpecularHardness);
                                optionExpand.this.getSelectedShape().set3dObliqueAngle(threeDObliqueAngle);
                                optionExpand.this.getSelectedShape().rotate3d(textRotationX, textRotationY);
                                optionExpand.this.getSelectedShape().UnFreezeFullRedraw();
                                optionExpand.this.getSelectedShape().rotateShape(i15);
                            }
                        };
                    } else if (i == 46) {
                        final int textRotationX2 = getSelectedShape().getTextRotationX();
                        final int textRotationY2 = getSelectedShape().getTextRotationY();
                        final slider_ui slider_uiVar42 = new slider_ui(optionexpand2.v.getContext(), -180, 180, textRotationX2);
                        final option_label option_labelVar49 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_x_axis), true, textRotationX2, 1);
                        final slider_ui slider_uiVar43 = new slider_ui(optionexpand2.v.getContext(), -180, 180, textRotationY2);
                        final option_label option_labelVar50 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_y_axis), true, textRotationY2, 1);
                        slider_uiVar42.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.116
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().rotate3d(slider_uiVar42.getBarValue(), slider_uiVar43.getBarValue());
                                option_labelVar49.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar43.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.117
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i16, boolean z4) {
                                optionExpand.this.getSelectedShape().rotate3d(slider_uiVar42.getBarValue(), slider_uiVar43.getBarValue());
                                option_labelVar50.setValue(i16);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.118
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().rotate3d(textRotationX2, textRotationY2);
                            }
                        };
                        optionexpand2.resetAbility.setVisibility(0);
                        optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.119
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                slider_uiVar42.setBarValue(0);
                                slider_uiVar43.setBarValue(0);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_labelVar49);
                        optionexpand2.controlsLayout.addView(slider_uiVar42);
                        optionexpand2.controlsLayout.addView(option_labelVar50);
                        optionexpand2.controlsLayout.addView(slider_uiVar43);
                    } else if (i == 25) {
                        final int i16 = getSelectedShape().angle;
                        final slider_ui slider_uiVar44 = new slider_ui(optionexpand2.v.getContext(), -180, 180, i16);
                        final option_label option_labelVar51 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_angle), true, i16, 1);
                        getSelectedShape().setRotationListener(new AbstractComponent.OnHandleRotate() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$ORnGSet0k7jKxSMr5C70g88Gtg4
                            @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent.OnHandleRotate
                            public final void rotated(int i17) {
                                slider_uiVar44.setBarValue(i17);
                            }
                        });
                        slider_uiVar44.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.120
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().rotateShape(slider_uiVar44.getBarValue());
                                option_labelVar51.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.121
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().rotateShape(i16);
                            }
                        };
                        optionexpand2.resetAbility.setVisibility(0);
                        optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.122
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                slider_uiVar44.setBarValue(0);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_labelVar51);
                        optionexpand2.controlsLayout.addView(slider_uiVar44);
                    } else if (i == 59) {
                        final boolean strokeEnabled = getSelectedShape().getStrokeEnabled();
                        final int strokeColor = getSelectedShape().getStrokeColor();
                        final int strokeRadius = getSelectedShape().getStrokeRadius();
                        final LinearLayout linearLayout17 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout17.setVisibility(strokeEnabled ? 0 : 8);
                        linearLayout17.setOrientation(1);
                        final unifiedColor_selector unifiedcolor_selector9 = new unifiedColor_selector(optionexpand2.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, strokeColor, null);
                        final option_label option_labelVar52 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_stroke_width), true, strokeRadius, 3);
                        final slider_ui slider_uiVar45 = new slider_ui(optionexpand2.v.getContext(), 1, 30, strokeRadius);
                        final option_toggle option_toggleVar14 = new option_toggle(optionexpand2.v.getContext(), strokeEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.123
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout17.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().setStroke(z4, slider_uiVar45.getBarValue(), unifiedcolor_selector9.getCurrColor());
                            }
                        });
                        slider_uiVar45.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.124
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setStroke(option_toggleVar14.getState(), i17, unifiedcolor_selector9.getCurrColor());
                                option_labelVar52.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        unifiedcolor_selector9.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.125
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i17, int i18, GradientMaker.GradientFill gradientFill) {
                                optionExpand.this.getSelectedShape().setStroke(option_toggleVar14.getState(), slider_uiVar45.getBarValue(), i18);
                            }
                        });
                        linearLayout17.addView(unifiedcolor_selector9);
                        linearLayout17.addView(option_labelVar52);
                        linearLayout17.addView(slider_uiVar45);
                        optionexpand2.controlsLayout.addView(option_toggleVar14);
                        optionexpand2.controlsLayout.addView(linearLayout17, new LinearLayout.LayoutParams(-2, -2));
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.126
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setStroke(strokeEnabled, strokeRadius, strokeColor);
                            }
                        };
                    } else if (i == 91) {
                        final int hue2 = getSelectedShape().getHue();
                        final int saturation2 = getSelectedShape().getSaturation();
                        final int brightness2 = getSelectedShape().getBrightness();
                        final int contrast2 = getSelectedShape().getContrast();
                        final slider_ui slider_uiVar46 = new slider_ui(optionexpand2.v.getContext(), -180, 180, hue2);
                        final option_label option_labelVar53 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_hue), true, hue2, 3);
                        final slider_ui slider_uiVar47 = new slider_ui(optionexpand2.v.getContext(), -100, 100, saturation2);
                        final option_label option_labelVar54 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_saturation), true, saturation2, 3);
                        final slider_ui slider_uiVar48 = new slider_ui(optionexpand2.v.getContext(), -100, 100, brightness2);
                        final option_label option_labelVar55 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_brightness), true, brightness2, 3);
                        final slider_ui slider_uiVar49 = new slider_ui(optionexpand2.v.getContext(), 0, 100, contrast2);
                        final option_label option_labelVar56 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.effect_contrast), true, contrast2, 3);
                        slider_uiVar46.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$JGWBJL3KZvSijp85zQQ4XSFuJtk
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.lambda$addControlsForMessage$11$optionExpand(option_labelVar53, slider_uiVar46, slider_uiVar47, slider_uiVar48, slider_uiVar49, discreteSeekBar, i17, z4);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar47.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$_UfeebV9k9aS8HqMMi02-6rku9A
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.lambda$addControlsForMessage$12$optionExpand(option_labelVar54, slider_uiVar46, slider_uiVar47, slider_uiVar48, slider_uiVar49, discreteSeekBar, i17, z4);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar48.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$SfELH4Q5F1P5IySqaw3VKfl8bMc
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.lambda$addControlsForMessage$13$optionExpand(option_labelVar55, slider_uiVar46, slider_uiVar47, slider_uiVar48, slider_uiVar49, discreteSeekBar, i17, z4);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar49.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$PBLwWkmt25XncVN5WtQEQuoDsZo
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.lambda$addControlsForMessage$14$optionExpand(option_labelVar56, slider_uiVar46, slider_uiVar47, slider_uiVar48, slider_uiVar49, discreteSeekBar, i17, z4);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$wIRnD8tUFP-FWt74l2DqPWO-4I8
                            @Override // java.lang.Runnable
                            public final void run() {
                                optionExpand.this.lambda$addControlsForMessage$15$optionExpand(hue2, brightness2, saturation2, contrast2);
                            }
                        };
                        optionexpand2.resetAbility.setVisibility(0);
                        optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.127
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view) {
                                slider_uiVar46.setBarValue(0);
                                slider_uiVar47.setBarValue(0);
                                slider_uiVar48.setBarValue(0);
                                slider_uiVar49.setBarValue(0);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_labelVar53);
                        optionexpand2.controlsLayout.addView(slider_uiVar46);
                        optionexpand2.controlsLayout.addView(option_labelVar54);
                        optionexpand2.controlsLayout.addView(slider_uiVar47);
                        optionexpand2.controlsLayout.addView(option_labelVar55);
                        optionexpand2.controlsLayout.addView(slider_uiVar48);
                        optionexpand2.controlsLayout.addView(option_labelVar56);
                        optionexpand2.controlsLayout.addView(slider_uiVar49);
                    } else if (i == 57) {
                        final int shapeOpacity = getSelectedShape().getShapeOpacity();
                        final boolean zIsShapeOpacityShadowInclude = getSelectedShape().isShapeOpacityShadowInclude();
                        final option_label option_labelVar57 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, shapeOpacity, 2);
                        slider_ui slider_uiVar50 = new slider_ui(optionexpand2.v.getContext(), 0, 100, shapeOpacity);
                        option_label option_labelVar58 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_affect_shadow), false, 0, 3);
                        option_toggle option_toggleVar15 = new option_toggle(optionexpand2.v.getContext(), zIsShapeOpacityShadowInclude, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.128
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                optionExpand.this.getSelectedShape().setShapeOpacityShadowInclude(z4);
                            }
                        });
                        slider_uiVar50.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$Q2L7WKkxlyd6GJTGDoNO8h97G3o
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public final void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.lambda$addControlsForMessage$16$optionExpand(option_labelVar57, discreteSeekBar, i17, z4);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_labelVar57);
                        optionexpand2.controlsLayout.addView(slider_uiVar50);
                        optionexpand2.controlsLayout.addView(option_labelVar58);
                        optionexpand2.controlsLayout.addView(option_toggleVar15);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.129
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setShapeOpacity(shapeOpacity);
                                optionExpand.this.getSelectedShape().setShapeOpacityShadowInclude(zIsShapeOpacityShadowInclude);
                            }
                        };
                    } else if (i == -83) {
                        final boolean zIsBezierMaskEnabled2 = getSelectedShape().isBezierMaskEnabled();
                        final boolean zIsBezierMaskIn2 = getSelectedShape().isBezierMaskIn();
                        final BezierTools bezierTools2 = new BezierTools(optionexpand2.v.getContext(), optionexpand2.callback.bezierPanel, true);
                        optionexpand2.callback.bezierPanel.restoreOptions();
                        optionexpand2.callback.bezierPanel.initiateMaskMode(null, getSelectedShape());
                        optionexpand2.callback.bezierPanel.setListener(new BezierPanel.OnBezierPanelAction() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.130
                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void pathChanged(int i17, boolean z4, boolean z5, boolean z6) {
                                bezierTools2.updateActionsVisibility(i17, z4, z5, z6);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void selectionChanged(int i17) {
                                bezierTools2.updateFor(i17, optionExpand.this.callback.bezierPanel.customBeziers);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void updateMode(BezierPanel.BezierMode bezierMode) {
                                bezierTools2.setMode(bezierMode);
                            }
                        });
                        LinearLayout linearLayout18 = new LinearLayout(optionexpand2.v.getContext());
                        View.inflate(optionexpand2.v.getContext(), R.layout.mask_mode, linearLayout18);
                        SegmentedGroup segmentedGroup3 = (SegmentedGroup) linearLayout18.findViewById(R.id.segmented_mask_mode);
                        RadioButton radioButton8 = (RadioButton) linearLayout18.findViewById(R.id.out_rButton);
                        RadioButton radioButton9 = (RadioButton) linearLayout18.findViewById(R.id.in_rButton);
                        segmentedGroup3.setLayerType(1, null);
                        segmentedGroup3.setTintColor(Color.parseColor("#e91e63"), -1);
                        segmentedGroup3.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.131
                            @Override // android.widget.RadioGroup.OnCheckedChangeListener
                            public void onCheckedChanged(RadioGroup radioGroup, int i17) {
                                optionExpand.this.getSelectedShape().setBezierMaskIn(i17 == R.id.in_rButton);
                            }
                        });
                        if (zIsBezierMaskIn2) {
                            radioButton9.setChecked(true);
                        } else {
                            radioButton8.setChecked(true);
                        }
                        final LinearLayout linearLayout19 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout19.setOrientation(1);
                        linearLayout19.setVisibility(zIsBezierMaskEnabled2 ? 0 : 8);
                        option_toggle option_toggleVar16 = new option_toggle(optionexpand2.v.getContext(), zIsBezierMaskEnabled2, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.132
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout19.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().setBezierMaskEnabled(z4);
                            }
                        });
                        linearLayout19.addView(new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.mask_mode), false, 0, 0));
                        linearLayout19.addView(linearLayout18);
                        LinearLayout.LayoutParams layoutParams19 = new LinearLayout.LayoutParams(-1, commonFuncs.dpToPxInt(1));
                        int iDpToPixels3 = optionexpand2.dpToPixels(15);
                        layoutParams19.rightMargin = iDpToPixels3;
                        layoutParams19.leftMargin = iDpToPixels3;
                        int iDpToPixels4 = optionexpand2.dpToPixels(5);
                        layoutParams19.bottomMargin = iDpToPixels4;
                        layoutParams19.topMargin = iDpToPixels4;
                        View view = new View(optionexpand2.v.getContext());
                        view.setBackgroundColor(Color.parseColor("#d0d0d0"));
                        linearLayout19.addView(view, layoutParams19);
                        linearLayout19.addView(bezierTools2);
                        optionexpand2.controlsLayout.addView(option_toggleVar16);
                        optionexpand2.controlsLayout.addView(linearLayout19);
                        optionexpand2.positiveAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.133
                            @Override // java.lang.Runnable
                            public void run() {
                                RectF rectF = new RectF(optionExpand.this.getSelectedShape().getX(), optionExpand.this.getSelectedShape().getY(), optionExpand.this.getSelectedShape().getX() + optionExpand.this.getSelectedShape().width_f, optionExpand.this.getSelectedShape().getY() + optionExpand.this.getSelectedShape().height_f);
                                Bundle bundlePathsToBundle = optionExpand.this.callback.bezierPanel.pathsToBundle(false);
                                bundlePathsToBundle.putStringArrayList(appStateConstants.BEZIER_CURVE_RECT, commonFuncs.rectFToArr(rectF));
                                optionExpand.this.getSelectedShape().setBezierMaskBundle(bundlePathsToBundle);
                            }
                        };
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.134
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().bezierMaskEnabled = zIsBezierMaskEnabled2;
                                optionExpand.this.getSelectedShape().bezierMaskIn = zIsBezierMaskIn2;
                                optionExpand.this.getSelectedShape().setBezierMaskPath(null);
                            }
                        };
                    } else if (i == 85) {
                        final textureSelector textureselector = new textureSelector(optionexpand2.v.getContext(), true, getSelectedShape().getTextureSrc(), getSelectedShape().isTextureMaintainAspect(), getSelectedShape().getTextureScale(), new textureSelector.textureSelectorInterface() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.135
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.textureSelectorInterface
                            public void maintainChanged(boolean z4) {
                                optionExpand.this.getSelectedShape().setTextureMaintainAspect(z4);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.textureSelectorInterface
                            public void scaleChanged(int i17) {
                                optionExpand.this.getSelectedShape().setTextureScale(i17);
                            }
                        });
                        textureselector.setNewTextureOnClick(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.136
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.callback.pickNewTexture(true);
                            }
                        });
                        textureselector.setDeleteTextureOnClick(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.137
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedShape().removeTexture();
                                textureselector.setImagePath(new ImageSource());
                            }
                        });
                        optionexpand2.cancelAbility.setVisibility(8);
                        optionexpand2.controlsLayout.addView(textureselector);
                    } else if (i == 52) {
                        final ArrayList<ShapeComponent.ColorTolerance> removeColorsTolerances = getSelectedShape().getRemoveColorsTolerances(true);
                        final ArrayList<ShapeComponent.ColorTolerance> removeColorsTolerances2 = getSelectedShape().getRemoveColorsTolerances(false);
                        final boolean zIsRemoveColorEnabled = getSelectedShape().isRemoveColorEnabled();
                        final int removeColorBlur = getSelectedShape().getRemoveColorBlur();
                        final LinearLayout linearLayout20 = (LinearLayout) ((Activity) optionexpand2.v.getContext()).getLayoutInflater().inflate(R.layout.pick_color_prompt, (ViewGroup) null);
                        linearLayout20.setVisibility(8);
                        ImageButton imageButton25 = (ImageButton) linearLayout20.findViewById(R.id.buttonColorPickerOk);
                        ImageButton imageButton26 = (ImageButton) linearLayout20.findViewById(R.id.buttonColorPickerCancel);
                        imageButton25.setColorFilter(appDefault.blueHighlightColor);
                        imageButton26.setColorFilter(appDefault.blueHighlightColor);
                        final LinearLayout linearLayout21 = new LinearLayout(optionexpand2.v.getContext());
                        LinearLayout linearLayout22 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout21.setVisibility(zIsRemoveColorEnabled ? 0 : 8);
                        linearLayout21.setOrientation(1);
                        linearLayout22.setOrientation(1);
                        final option_toggle option_toggleVar17 = new option_toggle(optionexpand2.v.getContext(), zIsRemoveColorEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.138
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout21.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().setRemoveColorEnabled(z4);
                            }
                        });
                        LinearLayout.LayoutParams layoutParams20 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(35), optionexpand2.dpToPixels(35));
                        layoutParams20.bottomMargin = optionexpand2.dpToPixels(5);
                        layoutParams20.topMargin = optionexpand2.dpToPixels(5);
                        layoutParams20.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams20.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams20.gravity = 17;
                        LinearLayout.LayoutParams layoutParams21 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        layoutParams21.bottomMargin = optionexpand2.dpToPixels(5);
                        layoutParams21.topMargin = optionexpand2.dpToPixels(5);
                        layoutParams21.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams21.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams21.gravity = 17;
                        final removeColorTools removecolortools = new removeColorTools(optionexpand2.v.getContext(), removeColorsTolerances2.get(0).c);
                        imageButton26.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.139
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                linearLayout21.setVisibility(option_toggleVar17.getState() ? 0 : 8);
                                option_toggleVar17.setVisibility(0);
                                linearLayout20.setVisibility(8);
                                optionExpand.this.callback.colorPickerTool.disable();
                            }
                        });
                        imageButton25.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.140
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                removecolortools.setCurrColor(optionExpand.this.callback.colorPickerTool.getPickedColor());
                                linearLayout21.setVisibility(option_toggleVar17.getState() ? 0 : 8);
                                option_toggleVar17.setVisibility(0);
                                linearLayout20.setVisibility(8);
                                optionExpand.this.callback.colorPickerTool.disable();
                            }
                        });
                        final option_label option_labelVar59 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_tolerance), true, removeColorsTolerances2.get(0).t / 10, 3);
                        final slider_ui slider_uiVar51 = new slider_ui(optionexpand2.v.getContext(), 0, 100, uniformScale.removeColorToleranceInverse(removeColorsTolerances2.get(0).t / 10));
                        final option_label option_labelVar60 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_smooth_edge), true, removeColorBlur, 3);
                        slider_ui slider_uiVar52 = new slider_ui(optionexpand2.v.getContext(), 0, 20, removeColorBlur);
                        removecolortools.setListener(new removeColorTools.OnRemoveColorToolsAction() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.141
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.OnRemoveColorToolsAction
                            public void changedColor(int i17) {
                                removecolortools.modifyCurrentColor(removeColorsTolerances2, i17);
                                optionExpand.this.getSelectedShape().fullRedraw();
                                removecolortools.setCurrColor(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.OnRemoveColorToolsAction
                            public void pickColor() {
                                if (optionExpand.this.callback.colorPickerTool != null) {
                                    linearLayout21.setVisibility(8);
                                    option_toggleVar17.setVisibility(8);
                                    linearLayout20.setVisibility(0);
                                    optionExpand.this.callback.colorPickerTool.enable(new RectF(optionExpand.this.getSelectedShape().getX(), optionExpand.this.getSelectedShape().getY(), optionExpand.this.getSelectedShape().getX() + optionExpand.this.getSelectedShape().getShapeWidth(), optionExpand.this.getSelectedShape().getY() + optionExpand.this.getSelectedShape().getShapeHeight()), optionExpand.this.getSelectedShape());
                                }
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.OnRemoveColorToolsAction
                            public void requestAdd() {
                                removeColorsTolerances2.add(new ShapeComponent.ColorTolerance(-1, 100));
                                optionExpand.this.getSelectedShape().fullRedraw();
                                removeColorTools removecolortools2 = removecolortools;
                                ArrayList<ShapeComponent.ColorTolerance> arrayList = removeColorsTolerances2;
                                removecolortools2.setCurrIndex(arrayList, arrayList.size() - 1);
                                updateDisplayedTolerance();
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.OnRemoveColorToolsAction
                            public void requestNext() {
                                if (removecolortools.getCurrIndex() + 1 < removeColorsTolerances2.size()) {
                                    removeColorTools removecolortools2 = removecolortools;
                                    removecolortools2.setCurrIndex(removeColorsTolerances2, removecolortools2.getCurrIndex() + 1);
                                    updateDisplayedTolerance();
                                }
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.OnRemoveColorToolsAction
                            public void requestPrev() {
                                if (removecolortools.getCurrIndex() - 1 >= 0) {
                                    removeColorTools removecolortools2 = removecolortools;
                                    removecolortools2.setCurrIndex(removeColorsTolerances2, removecolortools2.getCurrIndex() - 1);
                                    updateDisplayedTolerance();
                                }
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.removeColorTools.OnRemoveColorToolsAction
                            public void requestRemove() {
                                if (removeColorsTolerances2.size() <= 1 || removecolortools.getCurrIndex() >= removeColorsTolerances2.size()) {
                                    return;
                                }
                                removeColorsTolerances2.remove(removecolortools.getCurrIndex());
                                optionExpand.this.getSelectedShape().fullRedraw();
                                removeColorTools removecolortools2 = removecolortools;
                                removecolortools2.setCurrIndex(removeColorsTolerances2, Math.max(removecolortools2.getCurrIndex() - 1, 0));
                                updateDisplayedTolerance();
                            }

                            void updateDisplayedTolerance() {
                                slider_uiVar51.setBarValue(uniformScale.removeColorToleranceInverse(((ShapeComponent.ColorTolerance) removeColorsTolerances2.get(removecolortools.getCurrIndex())).t / 10));
                            }
                        });
                        slider_uiVar51.toggleBubble(false);
                        slider_uiVar51.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.142
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                int iRemoveColorTolerance = uniformScale.removeColorTolerance(i17);
                                option_labelVar59.setValue(iRemoveColorTolerance);
                                int i18 = iRemoveColorTolerance * 10;
                                removecolortools.modifyCurrentTolerance(removeColorsTolerances2, i18);
                                Log.d("RemoveColor", "slider val : " + i17 + ", sent : " + i18);
                                optionExpand.this.getSelectedShape().fullRedraw();
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar52.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.143
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setRemoveColorBlur(i17);
                                option_labelVar60.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        LinearLayout.LayoutParams layoutParams22 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams23 = new LinearLayout.LayoutParams(-2, -2);
                        optionexpand2.setLParamMarginHor(layoutParams23, optionexpand2.dpToPixels(4));
                        optionexpand2.setLParamMarginVer(layoutParams23, optionexpand2.dpToPixels(8));
                        optionexpand2.setLParamMarginHor(layoutParams22, optionexpand2.dpToPixels(8));
                        optionexpand2.setLParamMarginVer(layoutParams22, optionexpand2.dpToPixels(3));
                        LinearLayout linearLayout23 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout23.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.card_bg));
                        linearLayout22.addView(removecolortools);
                        linearLayout22.addView(option_labelVar59);
                        linearLayout22.addView(slider_uiVar51);
                        linearLayout23.addView(linearLayout22, layoutParams22);
                        linearLayout21.addView(linearLayout23, layoutParams23);
                        linearLayout21.addView(option_labelVar60);
                        linearLayout21.addView(slider_uiVar52);
                        optionexpand2.controlsLayout.addView(linearLayout20);
                        optionexpand2.controlsLayout.addView(option_toggleVar17);
                        optionexpand2.controlsLayout.addView(linearLayout21);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.144
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setRemoveColorOptions(zIsRemoveColorEnabled, removeColorBlur, removeColorsTolerances);
                            }
                        };
                    } else if (i == 35) {
                        final boolean zIsColorOverlayEnabled = getSelectedShape().isColorOverlayEnabled();
                        final int colorOverlayColor = getSelectedShape().getColorOverlayColor();
                        final int colorOverlayFillType = getSelectedShape().getColorOverlayFillType();
                        final GradientMaker.GradientFill colorOverlayGradient = getSelectedShape().getColorOverlayGradient();
                        final LinearLayout linearLayout24 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout24.setVisibility(zIsColorOverlayEnabled ? 0 : 8);
                        linearLayout24.setOrientation(1);
                        unifiedColor_selector unifiedcolor_selector10 = new unifiedColor_selector(optionexpand2.v.getContext(), true, colorOverlayFillType, colorOverlayColor, colorOverlayGradient);
                        option_toggle option_toggleVar18 = new option_toggle(optionexpand2.v.getContext(), zIsColorOverlayEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.145
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout24.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().setColorOverlayEnabled(z4);
                            }
                        });
                        unifiedcolor_selector10.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.146
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i17, int i18, GradientMaker.GradientFill gradientFill) {
                                optionExpand.this.getSelectedShape().setColorOverlay(optionExpand.this.getSelectedShape().isColorOverlayEnabled(), i17, i18, gradientFill);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_toggleVar18);
                        LinearLayout.LayoutParams layoutParams24 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams24.topMargin = optionexpand2.dpToPixels(7);
                        optionexpand2.controlsLayout.addView(linearLayout24, layoutParams24);
                        linearLayout24.addView(unifiedcolor_selector10);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.147
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setColorOverlay(zIsColorOverlayEnabled, colorOverlayFillType, colorOverlayColor, colorOverlayGradient);
                            }
                        };
                    } else if (i == 27) {
                        final boolean shadowEnabled = getSelectedShape().getShadowEnabled();
                        final int shadowColor = getSelectedShape().getShadowColor();
                        final int shadow_radius = getSelectedShape().getShadow_radius();
                        final int shadow_dx = getSelectedShape().getShadow_dx();
                        final int shadow_dy = getSelectedShape().getShadow_dy();
                        final LinearLayout linearLayout25 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout25.setVisibility(shadowEnabled ? 0 : 8);
                        linearLayout25.setOrientation(1);
                        final unifiedColor_selector unifiedcolor_selector11 = new unifiedColor_selector(optionexpand2.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, shadowColor, null);
                        final option_label option_labelVar61 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_blur_radius), true, shadow_radius, 3);
                        final slider_ui slider_uiVar53 = new slider_ui(optionexpand2.v.getContext(), 0, 25, shadow_radius);
                        final option_label option_labelVar62 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_offset_x), true, shadow_dx, 3);
                        final slider_ui slider_uiVar54 = new slider_ui(optionexpand2.v.getContext(), -optionexpand2.dpToPixels(70), optionexpand2.dpToPixels(70), shadow_dx);
                        final option_label option_labelVar63 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_offset_y), true, shadow_dy, 3);
                        final slider_ui slider_uiVar55 = new slider_ui(optionexpand2.v.getContext(), -optionexpand2.dpToPixels(70), optionexpand2.dpToPixels(70), shadow_dy);
                        final option_toggle option_toggleVar19 = new option_toggle(optionexpand2.v.getContext(), shadowEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.148
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout25.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().setShadow(z4, slider_uiVar53.getBarValue(), slider_uiVar54.getBarValue(), slider_uiVar55.getBarValue(), unifiedcolor_selector11.getCurrColor());
                            }
                        });
                        slider_uiVar53.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.149
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setShadow(option_toggleVar19.getState(), i17, slider_uiVar54.getBarValue(), slider_uiVar55.getBarValue(), unifiedcolor_selector11.getCurrColor());
                                option_labelVar61.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar54.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.150
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setShadow(option_toggleVar19.getState(), slider_uiVar53.getBarValue(), i17, slider_uiVar55.getBarValue(), unifiedcolor_selector11.getCurrColor());
                                option_labelVar62.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar55.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.151
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setShadow(option_toggleVar19.getState(), slider_uiVar53.getBarValue(), slider_uiVar54.getBarValue(), i17, unifiedcolor_selector11.getCurrColor());
                                option_labelVar63.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        unifiedcolor_selector11.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.152
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i17, int i18, GradientMaker.GradientFill gradientFill) {
                                optionExpand.this.getSelectedShape().setShadow(option_toggleVar19.getState(), slider_uiVar53.getBarValue(), slider_uiVar54.getBarValue(), slider_uiVar55.getBarValue(), i18);
                            }
                        });
                        linearLayout25.addView(unifiedcolor_selector11);
                        linearLayout25.addView(option_labelVar61);
                        linearLayout25.addView(slider_uiVar53);
                        linearLayout25.addView(option_labelVar62);
                        linearLayout25.addView(slider_uiVar54);
                        linearLayout25.addView(option_labelVar63);
                        linearLayout25.addView(slider_uiVar55);
                        optionexpand2.controlsLayout.addView(option_toggleVar19);
                        optionexpand2.controlsLayout.addView(linearLayout25, new LinearLayout.LayoutParams(-2, -2));
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.153
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setShadow(shadowEnabled, shadow_radius, shadow_dx, shadow_dy, shadowColor);
                            }
                        };
                    } else if (i == 62) {
                        final boolean innerShadowEnabled = getSelectedShape().getInnerShadowEnabled();
                        final int innerShadowColor = getSelectedShape().getInnerShadowColor();
                        final int innerShadow_radius = getSelectedShape().getInnerShadow_radius();
                        final int innerShadow_dx = getSelectedShape().getInnerShadow_dx();
                        final int innerShadow_dy = getSelectedShape().getInnerShadow_dy();
                        final LinearLayout linearLayout26 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout26.setVisibility(innerShadowEnabled ? 0 : 8);
                        linearLayout26.setOrientation(1);
                        final unifiedColor_selector unifiedcolor_selector12 = new unifiedColor_selector(optionexpand2.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, innerShadowColor, null);
                        final option_label option_labelVar64 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_blur_radius), true, innerShadow_radius, 3);
                        final slider_ui slider_uiVar56 = new slider_ui(optionexpand2.v.getContext(), 0, 25, innerShadow_radius);
                        final option_label option_labelVar65 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_offset_x), true, innerShadow_dx, 3);
                        final slider_ui slider_uiVar57 = new slider_ui(optionexpand2.v.getContext(), -optionexpand2.dpToPixels(70), optionexpand2.dpToPixels(70), innerShadow_dx);
                        final option_label option_labelVar66 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_offset_y), true, innerShadow_dy, 3);
                        final slider_ui slider_uiVar58 = new slider_ui(optionexpand2.v.getContext(), -optionexpand2.dpToPixels(70), optionexpand2.dpToPixels(70), innerShadow_dy);
                        final option_toggle option_toggleVar20 = new option_toggle(optionexpand2.v.getContext(), innerShadowEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.154
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout26.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedShape().setInnerShadow(z4, slider_uiVar56.getBarValue(), slider_uiVar57.getBarValue(), slider_uiVar58.getBarValue(), unifiedcolor_selector12.getCurrColor());
                            }
                        });
                        slider_uiVar56.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.155
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggleVar20.getState(), i17, slider_uiVar57.getBarValue(), slider_uiVar58.getBarValue(), unifiedcolor_selector12.getCurrColor());
                                option_labelVar64.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar57.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.156
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggleVar20.getState(), slider_uiVar56.getBarValue(), i17, slider_uiVar58.getBarValue(), unifiedcolor_selector12.getCurrColor());
                                option_labelVar65.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar58.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.157
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i17, boolean z4) {
                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggleVar20.getState(), slider_uiVar56.getBarValue(), slider_uiVar57.getBarValue(), i17, unifiedcolor_selector12.getCurrColor());
                                option_labelVar66.setValue(i17);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        unifiedcolor_selector12.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.158
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i17, int i18, GradientMaker.GradientFill gradientFill) {
                                optionExpand.this.getSelectedShape().setInnerShadow(option_toggleVar20.getState(), slider_uiVar56.getBarValue(), slider_uiVar57.getBarValue(), slider_uiVar58.getBarValue(), i18);
                            }
                        });
                        linearLayout26.addView(unifiedcolor_selector12);
                        linearLayout26.addView(option_labelVar64);
                        linearLayout26.addView(slider_uiVar56);
                        linearLayout26.addView(option_labelVar65);
                        linearLayout26.addView(slider_uiVar57);
                        linearLayout26.addView(option_labelVar66);
                        linearLayout26.addView(slider_uiVar58);
                        optionexpand2.controlsLayout.addView(option_toggleVar20);
                        optionexpand2.controlsLayout.addView(linearLayout26, new LinearLayout.LayoutParams(-2, -2));
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.159
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedShape().setInnerShadow(innerShadowEnabled, innerShadow_radius, innerShadow_dx, innerShadow_dy, innerShadowColor);
                            }
                        };
                    }
                }
                if (getSelectedText() != null) {
                    if (i == 5) {
                        final int i17 = getSelectedText().angle;
                        final slider_ui slider_uiVar59 = new slider_ui(optionexpand2.v.getContext(), -180, 180, i17);
                        getSelectedText().setRotationListener(new AbstractComponent.OnHandleRotate() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$hCCPtg98aapAeRf6WDOsWcM4c8M
                            @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent.OnHandleRotate
                            public final void rotated(int i18) {
                                slider_uiVar59.setBarValue(i18);
                            }
                        });
                        final option_label option_labelVar67 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_angle), true, i17, 1);
                        slider_uiVar59.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.160
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i18, boolean z4) {
                                optionExpand.this.getSelectedText().rotateText(slider_uiVar59.getBarValue());
                                option_labelVar67.setValue(i18);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.161
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().rotateText(i17);
                            }
                        };
                        optionexpand2.resetAbility.setVisibility(0);
                        optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.162
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                slider_uiVar59.setBarValue(0);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_labelVar67);
                        optionexpand2.controlsLayout.addView(slider_uiVar59);
                    } else if (i == 36) {
                        final float x3 = getSelectedText().getX();
                        final float y3 = getSelectedText().getY();
                        scrollableLinearLayout scrollablelinearlayout7 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        LinearLayout.LayoutParams layoutParams25 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams26 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        ImageButton imageButton27 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton28 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton29 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton30 = new ImageButton(optionexpand2.v.getContext());
                        imageButton27.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.round_button_style));
                        imageButton28.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.round_button_style));
                        imageButton29.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.round_button_style));
                        imageButton30.setBackgroundDrawable(ContextCompat.getDrawable(optionexpand2.v.getContext(), R.drawable.round_button_style));
                        imageButton27.setColorFilter(appDefault.blueHighlightColor);
                        imageButton28.setColorFilter(appDefault.blueHighlightColor);
                        imageButton29.setColorFilter(appDefault.blueHighlightColor);
                        imageButton30.setColorFilter(appDefault.blueHighlightColor);
                        imageButton27.setImageDrawable(getResources().getDrawable(R.drawable.controls_left));
                        imageButton28.setImageDrawable(getResources().getDrawable(R.drawable.controls_right));
                        imageButton29.setImageDrawable(getResources().getDrawable(R.drawable.controls_top));
                        imageButton30.setImageDrawable(getResources().getDrawable(R.drawable.controls_bottom));
                        final option_label option_labelVar68 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_move_by), true, optionexpand2.dpToPixels(3), 5);
                        final slider_ui slider_uiVar60 = new slider_ui(optionexpand2.v.getContext(), 1, optionexpand2.dpToPixels(10), optionexpand2.dpToPixels(3));
                        slider_uiVar60.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.163
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i18, boolean z4) {
                                option_labelVar68.setValue(i18);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        imageButton27.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.164
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setX(optionExpand.this.getSelectedText().getX() - slider_uiVar60.getBarValue());
                            }
                        });
                        imageButton28.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.165
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setX(optionExpand.this.getSelectedText().getX() + slider_uiVar60.getBarValue());
                            }
                        });
                        imageButton29.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.166
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setY(optionExpand.this.getSelectedText().getY() - slider_uiVar60.getBarValue());
                            }
                        });
                        imageButton30.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.167
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setY(optionExpand.this.getSelectedText().getY() + slider_uiVar60.getBarValue());
                            }
                        });
                        layoutParams26.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams26.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams25.gravity = 17;
                        layoutParams25.topMargin = optionexpand2.dpToPixels(7);
                        scrollablelinearlayout7.add(imageButton27, layoutParams26);
                        scrollablelinearlayout7.add(imageButton28, layoutParams26);
                        scrollablelinearlayout7.add(imageButton29, layoutParams26);
                        scrollablelinearlayout7.add(imageButton30, layoutParams26);
                        optionexpand2.controlsLayout.addView(option_labelVar68);
                        optionexpand2.controlsLayout.addView(slider_uiVar60);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout7, layoutParams25);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.168
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().setX(x3);
                                optionExpand.this.getSelectedText().setY(y3);
                            }
                        };
                    } else if (i == 37) {
                        final float x4 = getSelectedText().getX();
                        final float y4 = getSelectedText().getY();
                        scrollableLinearLayout scrollablelinearlayout8 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        scrollableLinearLayout scrollablelinearlayout9 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        LinearLayout.LayoutParams layoutParams27 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams28 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        ImageButton imageButton31 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton32 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton33 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton34 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton35 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton36 = new ImageButton(optionexpand2.v.getContext());
                        imageButton31.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton33.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton34.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton36.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton32.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton35.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton31.setColorFilter(appDefault.blueHighlightColor);
                        imageButton33.setColorFilter(appDefault.blueHighlightColor);
                        imageButton34.setColorFilter(appDefault.blueHighlightColor);
                        imageButton36.setColorFilter(appDefault.blueHighlightColor);
                        imageButton32.setColorFilter(appDefault.blueHighlightColor);
                        imageButton35.setColorFilter(appDefault.blueHighlightColor);
                        imageButton31.setImageDrawable(getResources().getDrawable(R.drawable.align_left_controls));
                        imageButton33.setImageDrawable(getResources().getDrawable(R.drawable.align_right_controls));
                        imageButton34.setImageDrawable(getResources().getDrawable(R.drawable.align_top_controls));
                        imageButton36.setImageDrawable(getResources().getDrawable(R.drawable.align_bottom_controls));
                        imageButton32.setImageDrawable(getResources().getDrawable(R.drawable.align_horizontal_center));
                        imageButton35.setImageDrawable(getResources().getDrawable(R.drawable.align_vertical_center));
                        imageButton31.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.169
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setX(0.0f);
                            }
                        });
                        imageButton32.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.170
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setX((MainActivity.helperClass.getContainerWidth() / 2.0f) - (optionExpand.this.getSelectedText().textWidth / 2.0f));
                            }
                        });
                        imageButton33.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.171
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setX(MainActivity.helperClass.getContainerWidth() - optionExpand.this.getSelectedText().textWidth);
                            }
                        });
                        imageButton34.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.172
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setY(0.0f);
                            }
                        });
                        imageButton35.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.173
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setY((MainActivity.helperClass.getContainerHeight() / 2.0f) - (optionExpand.this.getSelectedText().textHeight / 2.0f));
                            }
                        });
                        imageButton36.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.174
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setY(MainActivity.helperClass.getContainerHeight() - optionExpand.this.getSelectedText().textHeight);
                            }
                        });
                        layoutParams28.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams28.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams27.gravity = 17;
                        layoutParams27.topMargin = optionexpand2.dpToPixels(7);
                        scrollablelinearlayout8.add(imageButton31, layoutParams28);
                        scrollablelinearlayout8.add(imageButton32, layoutParams28);
                        scrollablelinearlayout8.add(imageButton33, layoutParams28);
                        scrollablelinearlayout9.add(imageButton34, layoutParams28);
                        scrollablelinearlayout9.add(imageButton35, layoutParams28);
                        scrollablelinearlayout9.add(imageButton36, layoutParams28);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout8, layoutParams27);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout9, layoutParams27);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.175
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().setX(x4);
                                optionExpand.this.getSelectedText().setY(y4);
                            }
                        };
                    } else if (i == 9) {
                        final boolean textJustify = getSelectedText().getTextJustify();
                        final int textAlign = getSelectedText().getTextAlign();
                        scrollableLinearLayout scrollablelinearlayout10 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        LinearLayout.LayoutParams layoutParams29 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams30 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        ImageButton imageButton37 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton38 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton39 = new ImageButton(optionexpand2.v.getContext());
                        imageButton37.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton38.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton39.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton37.setColorFilter(appDefault.blueHighlightColor);
                        imageButton38.setColorFilter(appDefault.blueHighlightColor);
                        imageButton39.setColorFilter(appDefault.blueHighlightColor);
                        imageButton37.setImageDrawable(getResources().getDrawable(R.drawable.controls_align_left));
                        imageButton39.setImageDrawable(getResources().getDrawable(R.drawable.controls_align_right));
                        imageButton38.setImageDrawable(getResources().getDrawable(R.drawable.controls_align_center));
                        option_toggle option_toggleVar21 = new option_toggle(optionexpand2.v.getContext(), textJustify, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.176
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                optionExpand.this.getSelectedText().setJustify(z4);
                            }
                        });
                        option_toggleVar21.setToggleLabel(optionexpand2.getString(R.string.justify));
                        imageButton37.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.177
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setTextAlign(3);
                            }
                        });
                        imageButton38.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.178
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setTextAlign(17);
                            }
                        });
                        imageButton39.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.179
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().setTextAlign(5);
                            }
                        });
                        layoutParams30.rightMargin = optionexpand2.dpToPixels(10);
                        layoutParams30.leftMargin = optionexpand2.dpToPixels(10);
                        layoutParams29.gravity = 17;
                        scrollablelinearlayout10.add(imageButton37, layoutParams30);
                        scrollablelinearlayout10.add(imageButton38, layoutParams30);
                        scrollablelinearlayout10.add(imageButton39, layoutParams30);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout10, layoutParams29);
                        optionexpand2.controlsLayout.addView(option_toggleVar21);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.180
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().setTextAlign(textAlign);
                                optionExpand.this.getSelectedText().setJustify(textJustify);
                            }
                        };
                    } else if (i == 6) {
                        final int textSize = (int) getSelectedText().getTextSize();
                        final slider_ui slider_uiVar61 = new slider_ui(optionexpand2.v.getContext(), appDefault.minTextSizePx, Math.max(appDefault.maxTextSizePx, textSize), textSize);
                        final option_label option_labelVar69 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_size), true, textSize, 3);
                        getSelectedText().setResizeListener(new AbstractComponent.OnHandleResize() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$unxu-3A8mnQZyrkbfT1xrx8SUAo
                            @Override // com.imaginstudio.imagetools.pixellab.AbstractComponent.OnHandleResize
                            public final void resized() {
                                optionExpand.this.lambda$addControlsForMessage$18$optionExpand(slider_uiVar61);
                            }
                        });
                        slider_uiVar61.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.181
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i18, boolean z4) {
                                option_labelVar69.setValue(i18);
                                if (z4) {
                                    optionExpand.this.getSelectedText().setTextSize(i18);
                                }
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_labelVar69);
                        optionexpand2.controlsLayout.addView(slider_uiVar61);
                        ImageButton imageButton40 = new ImageButton(optionexpand2.v.getContext());
                        imageButton40.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton40.setColorFilter(appDefault.blueHighlightColor);
                        imageButton40.setImageDrawable(getResources().getDrawable(R.drawable.controls_fit_text));
                        LinearLayout.LayoutParams layoutParams31 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        layoutParams31.topMargin = optionexpand2.dpToPixels(5);
                        layoutParams31.gravity = 17;
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.182
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().setTextSize(textSize);
                            }
                        };
                    } else if (i == 86) {
                        final int iPxToDp = (int) commonFuncs.pxToDp(getSelectedText().getInPaddingLeft());
                        final int iPxToDp2 = (int) commonFuncs.pxToDp(getSelectedText().getInPaddingRight());
                        final option_label option_labelVar70 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_padding_left), true, iPxToDp, 3);
                        final slider_ui slider_uiVar62 = new slider_ui(optionexpand2.v.getContext(), -20, 100, iPxToDp);
                        final option_label option_labelVar71 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_padding_right), true, iPxToDp2, 3);
                        final slider_ui slider_uiVar63 = new slider_ui(optionexpand2.v.getContext(), -20, 100, iPxToDp2);
                        slider_uiVar62.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.183
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i18, boolean z4) {
                                option_labelVar70.setValue(i18);
                                optionExpand.this.getSelectedText().setInPadding(optionExpand.this.dpToPixels(slider_uiVar62.getBarValue()), optionExpand.this.dpToPixels(slider_uiVar63.getBarValue()));
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar63.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.184
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i18, boolean z4) {
                                option_labelVar71.setValue(i18);
                                optionExpand.this.getSelectedText().setInPadding(optionExpand.this.dpToPixels(slider_uiVar62.getBarValue()), optionExpand.this.dpToPixels(slider_uiVar63.getBarValue()));
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.setResetAbility(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.185
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                slider_uiVar63.setBarValue(0);
                                slider_uiVar62.setBarValue(0);
                            }
                        });
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.186
                            @Override // java.lang.Runnable
                            public void run() {
                                slider_uiVar62.setBarValue(iPxToDp);
                                slider_uiVar63.setBarValue(iPxToDp2);
                            }
                        };
                        optionexpand2.controlsLayout.addView(option_labelVar70);
                        optionexpand2.controlsLayout.addView(slider_uiVar62);
                        optionexpand2.controlsLayout.addView(option_labelVar71);
                        optionexpand2.controlsLayout.addView(slider_uiVar63);
                    } else if (i == 49) {
                        final textureSelector textureselector2 = new textureSelector(optionexpand2.v.getContext(), true, getSelectedText().getTextureSrc(), getSelectedText().isTextureMaintainAspect(), getSelectedText().getTextureScale(), new textureSelector.textureSelectorInterface() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.187
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.textureSelectorInterface
                            public void maintainChanged(boolean z4) {
                                optionExpand.this.getSelectedText().setTextureMaintainAspect(z4);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.textureSelector.textureSelectorInterface
                            public void scaleChanged(int i18) {
                                optionExpand.this.getSelectedText().setTextureScale(i18);
                            }
                        });
                        textureselector2.setNewTextureOnClick(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.188
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.callback.pickNewTexture(false);
                            }
                        });
                        textureselector2.setDeleteTextureOnClick(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.189
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view2) {
                                optionExpand.this.getSelectedText().removeTexture();
                                textureselector2.setImagePath(new ImageSource());
                            }
                        });
                        optionexpand2.cancelAbility.setVisibility(8);
                        optionexpand2.controlsLayout.addView(textureselector2);
                    } else if (i == 50) {
                        final int textOpacity = getSelectedText().getTextOpacity();
                        final boolean zIsTextOpacityShadowInclude = getSelectedText().isTextOpacityShadowInclude();
                        final option_label option_labelVar72 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, textOpacity, 2);
                        slider_ui slider_uiVar64 = new slider_ui(optionexpand2.v.getContext(), 0, 100, textOpacity);
                        option_label option_labelVar73 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_affect_shadow), false, 0, 3);
                        option_toggle option_toggleVar22 = new option_toggle(optionexpand2.v.getContext(), zIsTextOpacityShadowInclude, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.190
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                optionExpand.this.getSelectedText().setTextOpacityShadowInclude(z4);
                            }
                        });
                        slider_uiVar64.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.191
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i18, boolean z4) {
                                option_labelVar72.setValue(i18);
                                optionExpand.this.getSelectedText().setTextOpacity(i18);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        optionexpand2.controlsLayout.addView(option_labelVar72);
                        optionexpand2.controlsLayout.addView(slider_uiVar64);
                        optionexpand2.controlsLayout.addView(option_labelVar73);
                        optionexpand2.controlsLayout.addView(option_toggleVar22);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.192
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().setTextOpacity(textOpacity);
                                optionExpand.this.getSelectedText().setTextOpacityShadowInclude(zIsTextOpacityShadowInclude);
                            }
                        };
                    } else if (i == 4) {
                        final int fill_type = getSelectedText().getFill_type();
                        final spansIntervals colors = getSelectedText().getColors();
                        lastAttr = colors.getLastAttr();
                        if (lastAttr != null) {
                            color = lastAttr.getColor();
                        } else {
                            color = -7829368;
                        }
                        final GradientMaker.GradientFill gradientFill = getSelectedText().getGradientFill();
                        unifiedColor_selector unifiedcolor_selector13 = new unifiedColor_selector(optionexpand2.v.getContext(), true, fill_type, color, gradientFill);
                        section_title section_titleVar = new section_title(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.selection));
                        LinearLayout.LayoutParams layoutParams32 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams32.bottomMargin = optionexpand2.dpToPixels(5);
                        layoutParams32.gravity = 1;
                        final textSelector textselector = new textSelector(optionexpand2.v.getContext());
                        textselector.setShowBackground(true);
                        textselector.setParentTouchInterceptor(getScroller());
                        textselector.updateText(getSelectedText().returnText());
                        unifiedcolor_selector13.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.193
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i18, int i19, GradientMaker.GradientFill gradientFill2) {
                                if (i18 == unifiedColor_selector.TYPE_COLOR) {
                                    optionExpand.this.getSelectedText().setColorFill(i19, textselector.selectionStart, textselector.selectionEnd);
                                } else if (i18 == unifiedColor_selector.TYPE_GRADIENT) {
                                    optionExpand.this.getSelectedText().setGradientFill(gradientFill2);
                                }
                            }
                        });
                        optionexpand2.controlsLayout.addView(unifiedcolor_selector13);
                        optionexpand2.controlsLayout.addView(section_titleVar);
                        optionexpand2.controlsLayout.addView(textselector, layoutParams32);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.194
                            @Override // java.lang.Runnable
                            public void run() {
                                if (fill_type == unifiedColor_selector.TYPE_COLOR) {
                                    optionExpand.this.getSelectedText().setColors(colors);
                                    optionExpand.this.getSelectedText().updateSpans(false);
                                } else if (fill_type == unifiedColor_selector.TYPE_GRADIENT) {
                                    optionExpand.this.getSelectedText().setGradientFill(gradientFill);
                                }
                            }
                        };
                    } else if (i == 7) {
                        final boolean background_enabled = getSelectedText().getBackground_enabled();
                        final int background_usedType = getSelectedText().getBackground_usedType();
                        final int background_color = getSelectedText().getBackground_color();
                        final GradientMaker.GradientFill background_usedGradient = getSelectedText().getBackground_usedGradient();
                        final float background_addHorizontalL = getSelectedText().getBackground_addHorizontalL();
                        final float background_addHorizontalR = getSelectedText().getBackground_addHorizontalR();
                        final float background_addVerticalT = getSelectedText().getBackground_addVerticalT();
                        final float background_addVerticalB = getSelectedText().getBackground_addVerticalB();
                        final int background_border_radius = getSelectedText().getBackground_border_radius();
                        final LinearLayout linearLayout27 = new LinearLayout(optionexpand2.v.getContext());
                        if (background_enabled) {
                            i11 = 0;
                        } else {
                            i11 = 8;
                        }
                        linearLayout27.setVisibility(i11);
                        linearLayout27.setOrientation(1);
                        final unifiedColor_selector unifiedcolor_selector14 = new unifiedColor_selector(optionexpand2.v.getContext(), true, background_usedType, background_color, background_usedGradient);
                        int iCeil = (int) Math.ceil(MainActivity.helperClass.getContainerWidth() * 0.5f);
                        int iCeil2 = (int) Math.ceil(MainActivity.helperClass.getContainerHeight() * 0.5f);
                        int iCeil3 = (int) Math.ceil(getSelectedText().textWidth * 0.75f);
                        int iCeil4 = (int) Math.ceil(getSelectedText().textHeight * 0.75f);
                        int i18 = (int) background_addHorizontalL;
                        final option_label option_labelVar74 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_padding_left), true, i18, 3);
                        int i19 = -iCeil3;
                        final slider_ui slider_uiVar65 = new slider_ui(optionexpand2.v.getContext(), i19, iCeil, i18);
                        int i20 = (int) background_addHorizontalR;
                        final option_label option_labelVar75 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_padding_right), true, i20, 3);
                        final slider_ui slider_uiVar66 = new slider_ui(optionexpand2.v.getContext(), i19, iCeil, i20);
                        int i21 = (int) background_addVerticalT;
                        final option_label option_labelVar76 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_padding_top), true, i21, 3);
                        int i22 = -iCeil4;
                        final slider_ui slider_uiVar67 = new slider_ui(optionexpand2.v.getContext(), i22, iCeil2, i21);
                        int i23 = (int) background_addVerticalB;
                        final option_label option_labelVar77 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_padding_bottom), true, i23, 3);
                        final slider_ui slider_uiVar68 = new slider_ui(optionexpand2.v.getContext(), i22, iCeil2, i23);
                        final option_label option_labelVar78 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_radius), true, background_border_radius, 3);
                        final slider_ui slider_uiVar69 = new slider_ui(optionexpand2.v.getContext(), 0, optionexpand2.dpToPixels(50), background_border_radius);
                        final option_toggle option_toggleVar23 = new option_toggle(optionexpand2.v.getContext(), background_enabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.195
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout27.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedText().updateBackground(z4, unifiedcolor_selector14.getFillType(), unifiedcolor_selector14.getCurrColor(), unifiedcolor_selector14.getCurrGradient(), slider_uiVar65.getBarValue(), slider_uiVar66.getBarValue(), slider_uiVar67.getBarValue(), slider_uiVar68.getBarValue(), slider_uiVar69.getBarValue());
                            }
                        });
                        slider_uiVar65.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.196
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                optionExpand.this.getSelectedText().updateBackground(option_toggleVar23.getState(), unifiedcolor_selector14.getFillType(), unifiedcolor_selector14.getCurrColor(), unifiedcolor_selector14.getCurrGradient(), i24, slider_uiVar66.getBarValue(), slider_uiVar67.getBarValue(), slider_uiVar68.getBarValue(), slider_uiVar69.getBarValue());
                                option_labelVar74.setValue(i24);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar66.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.197
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                optionExpand.this.getSelectedText().updateBackground(option_toggleVar23.getState(), unifiedcolor_selector14.getFillType(), unifiedcolor_selector14.getCurrColor(), unifiedcolor_selector14.getCurrGradient(), slider_uiVar65.getBarValue(), i24, slider_uiVar67.getBarValue(), slider_uiVar68.getBarValue(), slider_uiVar69.getBarValue());
                                option_labelVar75.setValue(i24);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar67.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.198
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                optionExpand.this.getSelectedText().updateBackground(option_toggleVar23.getState(), unifiedcolor_selector14.getFillType(), unifiedcolor_selector14.getCurrColor(), unifiedcolor_selector14.getCurrGradient(), slider_uiVar65.getBarValue(), slider_uiVar66.getBarValue(), i24, slider_uiVar68.getBarValue(), slider_uiVar69.getBarValue());
                                option_labelVar76.setValue(i24);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar68.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.199
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                optionExpand.this.getSelectedText().updateBackground(option_toggleVar23.getState(), unifiedcolor_selector14.getFillType(), unifiedcolor_selector14.getCurrColor(), unifiedcolor_selector14.getCurrGradient(), slider_uiVar65.getBarValue(), slider_uiVar66.getBarValue(), slider_uiVar67.getBarValue(), i24, slider_uiVar69.getBarValue());
                                option_labelVar77.setValue(i24);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        slider_uiVar69.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.200
                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                optionExpand.this.getSelectedText().updateBackground(option_toggleVar23.getState(), unifiedcolor_selector14.getFillType(), unifiedcolor_selector14.getCurrColor(), unifiedcolor_selector14.getCurrGradient(), slider_uiVar65.getBarValue(), slider_uiVar66.getBarValue(), slider_uiVar67.getBarValue(), slider_uiVar68.getBarValue(), i24);
                                option_labelVar78.setValue(i24);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                            public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                            }
                        });
                        unifiedcolor_selector14.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.201
                            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                            public void colorChanged(int i24, int i25, GradientMaker.GradientFill gradientFill2) {
                                optionExpand.this.getSelectedText().updateBackground(option_toggleVar23.getState(), i24, i25, gradientFill2, slider_uiVar65.getBarValue(), slider_uiVar66.getBarValue(), slider_uiVar67.getBarValue(), slider_uiVar68.getBarValue(), slider_uiVar69.getBarValue());
                            }
                        });
                        linearLayout27.addView(unifiedcolor_selector14);
                        linearLayout27.addView(option_labelVar74);
                        linearLayout27.addView(slider_uiVar65);
                        linearLayout27.addView(option_labelVar75);
                        linearLayout27.addView(slider_uiVar66);
                        linearLayout27.addView(option_labelVar76);
                        linearLayout27.addView(slider_uiVar67);
                        linearLayout27.addView(option_labelVar77);
                        linearLayout27.addView(slider_uiVar68);
                        linearLayout27.addView(option_labelVar78);
                        linearLayout27.addView(slider_uiVar69);
                        optionexpand2.controlsLayout.addView(option_toggleVar23);
                        optionexpand2.controlsLayout.addView(linearLayout27, new LinearLayout.LayoutParams(-2, -2));
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.202
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().updateBackground(background_enabled, background_usedType, background_color, background_usedGradient, background_addHorizontalL, background_addHorizontalR, background_addVerticalT, background_addVerticalB, background_border_radius);
                            }
                        };
                    } else if (i == 18) {
                        final spansIntervals bolds = getSelectedText().getBolds();
                        final spansIntervals italics = getSelectedText().getItalics();
                        final spansIntervals unders = getSelectedText().getUnders();
                        final spansIntervals fonts = getSelectedText().getFonts().copy();
                        scrollableLinearLayout scrollablelinearlayout11 = new scrollableLinearLayout(optionexpand2.v.getContext());
                        LinearLayout.LayoutParams layoutParams33 = new LinearLayout.LayoutParams(-2, -2);
                        LinearLayout.LayoutParams layoutParams34 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50));
                        LinearLayout.LayoutParams layoutParams35 = new LinearLayout.LayoutParams(optionexpand2.dpToPixels(1), optionexpand2.dpToPixels(40));
                        layoutParams34.gravity = 1;
                        ImageButton imageButton41 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton42 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton43 = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButtonFont = new ImageButton(optionexpand2.v.getContext());
                        ImageButton imageButton44 = new ImageButton(optionexpand2.v.getContext());
                        imageButton41.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton42.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton43.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButtonFont.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton44.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                        imageButton41.setColorFilter(appDefault.blueHighlightColor);
                        imageButton42.setColorFilter(appDefault.blueHighlightColor);
                        imageButton43.setColorFilter(appDefault.blueHighlightColor);
                        imageButtonFont.setColorFilter(appDefault.blueHighlightColor);
                        imageButton44.setColorFilter(appDefault.blueHighlightColor);
                        imageButton41.setImageDrawable(getResources().getDrawable(R.drawable.style_bold_white));
                        imageButton42.setImageDrawable(getResources().getDrawable(R.drawable.style_italic_white));
                        imageButton43.setImageDrawable(getResources().getDrawable(R.drawable.style_under_white));
                        imageButtonFont.setImageDrawable(getResources().getDrawable(R.drawable.style_font_white));
                        imageButton44.setImageDrawable(getResources().getDrawable(R.drawable.style_clear_white));
                        View view2 = new View(optionexpand2.v.getContext());
                        view2.setBackgroundColor(Color.parseColor("#FFD8D8D8"));
                        section_title section_titleVar2 = new section_title(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.selection));
                        LinearLayout.LayoutParams layoutParams36 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams36.bottomMargin = optionexpand2.dpToPixels(5);
                        layoutParams36.gravity = 1;
                        final textSelector textselector2 = new textSelector(optionexpand2.v.getContext());
                        textselector2.setShowBackground(true);
                        textselector2.setParentTouchInterceptor(getScroller());
                        textselector2.updateText(getSelectedText().returnText());
                        imageButton41.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.203
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view3) {
                                optionExpand.this.getSelectedText().setBold(textselector2.selectionStart, textselector2.selectionEnd);
                            }
                        });
                        imageButton42.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.204
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view3) {
                                optionExpand.this.getSelectedText().setItalic(textselector2.selectionStart, textselector2.selectionEnd);
                            }
                        });
                        imageButton43.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.205
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view3) {
                                optionExpand.this.getSelectedText().setUnderline(textselector2.selectionStart, textselector2.selectionEnd);
                            }
                        });
                        imageButtonFont.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.205b
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view3) {
                                TextComponent selectedText = optionExpand.this.getSelectedText();
                                if (selectedText == null || optionExpand.this.callback == null) {
                                    return;
                                }
                                fontDialogFragment fontdialogfragment = new fontDialogFragment();
                                fontdialogfragment.setInitParams(selectedText.returnText(), selectedText.getFonts().copy());
                                fontdialogfragment.setInitialSelection(textselector2.selectionStart, textselector2.selectionEnd);
                                fontdialogfragment.setInterface(new fontDialogFragment.fontDialogInterface() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.205b.1
                                    @Override // com.imaginstudio.imagetools.pixellab.font.fontDialogFragment.fontDialogInterface
                                    public void onOkButton(spansIntervals spansintervals) {
                                        TextComponent currentText = optionExpand.this.getSelectedText();
                                        if (currentText != null) {
                                            currentText.setTextFont(spansintervals);
                                            textselector2.setFonts(spansintervals.copy());
                                            textselector2.updateText(currentText.returnText());
                                            textselector2.setSelection(textselector2.selectionStart, textselector2.selectionEnd);
                                        }
                                    }
                                });
                                fontdialogfragment.show(optionExpand.this.callback.getSupportFragmentManager(), "item_style_font_dialog");
                            }
                        });
                        imageButton44.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.206
                            @Override // android.view.View.OnClickListener
                            public void onClick(View view3) {
                                optionExpand.this.getSelectedText().clearStyles(textselector2.selectionStart, textselector2.selectionEnd);
                            }
                        });
                        layoutParams34.rightMargin = optionexpand2.dpToPixels(5);
                        layoutParams34.leftMargin = optionexpand2.dpToPixels(5);
                        layoutParams35.rightMargin = optionexpand2.dpToPixels(3);
                        layoutParams35.leftMargin = optionexpand2.dpToPixels(3);
                        layoutParams35.gravity = 16;
                        layoutParams33.gravity = 17;
                        layoutParams33.topMargin = optionexpand2.dpToPixels(7);
                        scrollablelinearlayout11.add(imageButton41, layoutParams34);
                        scrollablelinearlayout11.add(imageButton42, layoutParams34);
                        scrollablelinearlayout11.add(imageButton43, layoutParams34);
                        scrollablelinearlayout11.add(imageButtonFont, layoutParams34);
                        scrollablelinearlayout11.add(view2, layoutParams35);
                        scrollablelinearlayout11.add(imageButton44, layoutParams34);
                        optionexpand2.controlsLayout.addView(scrollablelinearlayout11, layoutParams33);
                        optionexpand2.controlsLayout.addView(section_titleVar2);
                        optionexpand2.controlsLayout.addView(textselector2, layoutParams36);
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.207
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().setBolds(bolds);
                                optionExpand.this.getSelectedText().setItalics(italics);
                                optionExpand.this.getSelectedText().setUnders(unders);
                                optionExpand.this.getSelectedText().setFonts(fonts);
                                optionExpand.this.getSelectedText().updateSpans(true);
                            }
                        };
                    } else if (i == -16) {
                        final boolean zIsBezierMaskEnabled = getSelectedText().isBezierMaskEnabled();
                        final boolean zIsBezierMaskIn = getSelectedText().isBezierMaskIn();
                        final BezierTools bezierTools3 = new BezierTools(optionexpand2.v.getContext(), optionexpand2.callback.bezierPanel, true);
                        optionexpand2.callback.bezierPanel.restoreOptions();
                        optionexpand2.callback.bezierPanel.initiateMaskMode(getSelectedText(), null);
                        optionexpand2.callback.bezierPanel.setListener(new BezierPanel.OnBezierPanelAction() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.208
                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void pathChanged(int i24, boolean z4, boolean z5, boolean z6) {
                                bezierTools3.updateActionsVisibility(i24, z4, z5, z6);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void selectionChanged(int i24) {
                                bezierTools3.updateFor(i24, optionExpand.this.callback.bezierPanel.customBeziers);
                            }

                            @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel.OnBezierPanelAction
                            public void updateMode(BezierPanel.BezierMode bezierMode) {
                                bezierTools3.setMode(bezierMode);
                            }
                        });
                        LinearLayout linearLayout28 = new LinearLayout(optionexpand2.v.getContext());
                        View.inflate(optionexpand2.v.getContext(), R.layout.mask_mode, linearLayout28);
                        SegmentedGroup segmentedGroup4 = (SegmentedGroup) linearLayout28.findViewById(R.id.segmented_mask_mode);
                        radioButton4 = (RadioButton) linearLayout28.findViewById(R.id.out_rButton);
                        radioButton5 = (RadioButton) linearLayout28.findViewById(R.id.in_rButton);
                        segmentedGroup4.setLayerType(1, null);
                        segmentedGroup4.setTintColor(Color.parseColor("#e91e63"), -1);
                        segmentedGroup4.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.209
                            @Override // android.widget.RadioGroup.OnCheckedChangeListener
                            public void onCheckedChanged(RadioGroup radioGroup, int i24) {
                                optionExpand.this.getSelectedText().setBezierMaskIn(i24 == R.id.in_rButton);
                            }
                        });
                        if (zIsBezierMaskIn) {
                            radioButton5.setChecked(true);
                        } else {
                            radioButton4.setChecked(true);
                        }
                        final LinearLayout linearLayout29 = new LinearLayout(optionexpand2.v.getContext());
                        linearLayout29.setOrientation(1);
                        if (zIsBezierMaskEnabled) {
                            i10 = 0;
                        } else {
                            i10 = 8;
                        }
                        linearLayout29.setVisibility(i10);
                        option_toggle option_toggleVar24 = new option_toggle(optionexpand2.v.getContext(), zIsBezierMaskEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.210
                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                linearLayout29.setVisibility(z4 ? 0 : 8);
                                optionExpand.this.getSelectedText().setBezierMaskEnabled(z4);
                            }
                        });
                        linearLayout29.addView(new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.mask_mode), false, 0, 0));
                        linearLayout29.addView(linearLayout28);
                        LinearLayout.LayoutParams layoutParams37 = new LinearLayout.LayoutParams(-1, commonFuncs.dpToPxInt(1));
                        int iDpToPixels5 = optionexpand2.dpToPixels(15);
                        layoutParams37.rightMargin = iDpToPixels5;
                        layoutParams37.leftMargin = iDpToPixels5;
                        int iDpToPixels6 = optionexpand2.dpToPixels(5);
                        layoutParams37.bottomMargin = iDpToPixels6;
                        layoutParams37.topMargin = iDpToPixels6;
                        View view3 = new View(optionexpand2.v.getContext());
                        view3.setBackgroundColor(Color.parseColor("#d0d0d0"));
                        linearLayout29.addView(view3, layoutParams37);
                        linearLayout29.addView(bezierTools3);
                        optionexpand2.controlsLayout.addView(option_toggleVar24);
                        optionexpand2.controlsLayout.addView(linearLayout29);
                        optionexpand2.positiveAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.211
                            @Override // java.lang.Runnable
                            public void run() {
                                RectF boundsRect = optionExpand.this.getSelectedText().getBoundsRect();
                                Bundle bundlePathsToBundle = optionExpand.this.callback.bezierPanel.pathsToBundle(false);
                                bundlePathsToBundle.putStringArrayList(appStateConstants.BEZIER_CURVE_RECT, commonFuncs.rectFToArr(boundsRect));
                                optionExpand.this.getSelectedText().setBezierMaskBundle(bundlePathsToBundle);
                            }
                        };
                        optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.212
                            @Override // java.lang.Runnable
                            public void run() {
                                optionExpand.this.getSelectedText().bezierMaskEnabled = zIsBezierMaskEnabled;
                                optionExpand.this.getSelectedText().bezierMaskIn = zIsBezierMaskIn;
                                optionExpand.this.getSelectedText().setBezierMaskPath(null);
                            }
                        };
                    } else {
                        if (i == 10) {
                            final int letterSpacing = getSelectedText().getLetterSpacing();
                            final slider_ui slider_uiVar70 = new slider_ui(optionexpand2.v.getContext(), -30, 100, letterSpacing);
                            final option_label option_labelVar79 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_spacing), true, letterSpacing, 3);
                            zIsSpaceWords = getSelectedText().isSpaceWords();
                            LinearLayout linearLayout30 = new LinearLayout(optionexpand2.v.getContext());
                            View.inflate(optionexpand2.v.getContext(), R.layout.spacing_type, linearLayout30);
                            SegmentedGroup segmentedGroup5 = (SegmentedGroup) linearLayout30.findViewById(R.id.segmented_types_spacing);
                            radioButton3 = (RadioButton) linearLayout30.findViewById(R.id.words_rButton);
                            if (zIsSpaceWords) {
                                i9 = 1;
                                radioButton3.setChecked(true);
                            } else {
                                i9 = 1;
                            }
                            segmentedGroup5.setLayerType(i9, null);
                            segmentedGroup5.setTintColor(Color.parseColor("#e91e63"), -1);
                            segmentedGroup5.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.213
                                @Override // android.widget.RadioGroup.OnCheckedChangeListener
                                public void onCheckedChanged(RadioGroup radioGroup, int i24) {
                                    optionExpand.this.getSelectedText().freezeFullRedraw();
                                    optionExpand.this.getSelectedText().setSpaceWords(i24 == R.id.words_rButton);
                                    int letterSpacing2 = optionExpand.this.getSelectedText().getLetterSpacing();
                                    optionExpand.this.getSelectedText().setLetterSpacing(letterSpacing2 + 1);
                                    optionExpand.this.getSelectedText().setLetterSpacing(letterSpacing2);
                                    optionExpand.this.getSelectedText().UnFreezeFullRedraw();
                                }
                            });
                            slider_uiVar70.setStep(getSelectedText().getCurve() == 0 ? 1 : 10);
                            slider_uiVar70.setNotifyButtonAsStopTrack(true);
                            slider_uiVar70.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.214
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                    option_labelVar79.setValue(discreteSeekBar.getProgress());
                                    if (CustomTextView.useNewLetterSpacing()) {
                                        optionExpand.this.getSelectedText().setLetterSpacing(discreteSeekBar.getProgress());
                                    }
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    optionExpand.this.getSelectedText().setLetterSpacing(discreteSeekBar.getProgress());
                                }
                            });
                            LinearLayout.LayoutParams layoutParams38 = new LinearLayout.LayoutParams(-2, -2);
                            layoutParams38.gravity = 1;
                            optionexpand2.controlsLayout.addView(linearLayout30, layoutParams38);
                            optionexpand2.controlsLayout.addView(option_labelVar79);
                            optionexpand2.controlsLayout.addView(slider_uiVar70);
                            optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.215
                                @Override // java.lang.Runnable
                                public void run() {
                                    optionExpand.this.getSelectedText().setLetterSpacing(letterSpacing);
                                }
                            };
                            optionexpand2.resetAbility.setVisibility(0);
                            optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.216
                                @Override // android.view.View.OnClickListener
                                public void onClick(View view4) {
                                    slider_uiVar70.setBarValue(0);
                                    optionExpand.this.getSelectedText().setLetterSpacing(0);
                                    option_labelVar79.setValue(0);
                                }
                            });
                        } else if (i == 20) {
                            final int lineSpacing = getSelectedText().getLineSpacing();
                            final slider_ui slider_uiVar71 = new slider_ui(optionexpand2.v.getContext(), -optionexpand2.dpToPixels(50), optionexpand2.dpToPixels(50), lineSpacing);
                            final option_label option_labelVar80 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_line_spacing), true, lineSpacing, 3);
                            slider_uiVar71.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.217
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                    optionExpand.this.getSelectedText().setLineSpacing(i24);
                                    option_labelVar80.setValue(i24);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            optionexpand2.controlsLayout.addView(option_labelVar80);
                            optionexpand2.controlsLayout.addView(slider_uiVar71);
                            optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.218
                                @Override // java.lang.Runnable
                                public void run() {
                                    optionExpand.this.getSelectedText().setLineSpacing(lineSpacing);
                                }
                            };
                            optionexpand2.resetAbility.setVisibility(0);
                            optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.219
                                @Override // android.view.View.OnClickListener
                                public void onClick(View view4) {
                                    slider_uiVar71.setBarValue(0);
                                }
                            });
                        } else if (i == 19) {
                            final int curve = getSelectedText().getCurve();
                            final option_label option_labelVar81 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_bending), true, optionexpand2.toPercent(curve, 180), 2);
                            final slider_ui slider_uiVar72 = new slider_ui(optionexpand2.v.getContext(), -20, 20, optionexpand2.toPercent(curve, 180) / 5);
                            slider_uiVar72.toggleBubble(false);
                            slider_uiVar72.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.220
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                    int i25 = i24 * 5;
                                    optionExpand.this.getSelectedText().setCurve(optionExpand.this.toNum(i25, 180));
                                    option_labelVar81.setValue(i25);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            optionexpand2.controlsLayout.addView(option_labelVar81);
                            optionexpand2.controlsLayout.addView(slider_uiVar72);
                            optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.221
                                @Override // java.lang.Runnable
                                public void run() {
                                    optionExpand.this.getSelectedText().setCurve(curve);
                                }
                            };
                            optionexpand2.resetAbility.setVisibility(0);
                            optionexpand2.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.222
                                @Override // android.view.View.OnClickListener
                                public void onClick(View view4) {
                                    slider_uiVar72.setBarValue(0);
                                }
                            });
                        } else if (i == 64) {
                            final boolean zIsShadow_3d_enabled = getSelectedText().isShadow_3d_enabled();
                            final int shadow_3d_color = getSelectedText().getShadow_3d_color();
                            final int shadow_3d_transparency = getSelectedText().getShadow_3d_transparency();
                            final int shadow_3d_radius = getSelectedText().getShadow_3d_radius();
                            final int shadow_3d_expand = getSelectedText().getShadow_3d_expand();
                            final LinearLayout linearLayout31 = new LinearLayout(optionexpand2.v.getContext());
                            if (zIsShadow_3d_enabled) {
                                i8 = 0;
                            } else {
                                i8 = 8;
                            }
                            linearLayout31.setVisibility(i8);
                            linearLayout31.setOrientation(1);
                            unifiedColor_selector unifiedcolor_selector15 = new unifiedColor_selector(optionexpand2.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, shadow_3d_color, null);
                            final option_label option_labelVar82 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, shadow_3d_transparency, 2);
                            slider_ui slider_uiVar73 = new slider_ui(optionexpand2.v.getContext(), 0, 100, shadow_3d_transparency);
                            final option_label option_labelVar83 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_blur_radius), true, shadow_3d_radius, 3);
                            slider_ui slider_uiVar74 = new slider_ui(optionexpand2.v.getContext(), 0, 25, shadow_3d_radius);
                            final option_label option_labelVar84 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_label_expand), true, shadow_3d_expand, 3);
                            slider_ui slider_uiVar75 = new slider_ui(optionexpand2.v.getContext(), 0, 40, shadow_3d_expand);
                            option_toggle option_toggleVar25 = new option_toggle(optionexpand2.v.getContext(), zIsShadow_3d_enabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.223
                                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                    linearLayout31.setVisibility(z4 ? 0 : 8);
                                    optionExpand.this.getSelectedText().setShadow_3d_enabled(z4);
                                }
                            });
                            slider_uiVar73.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.224
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                    optionExpand.this.getSelectedText().setShadow_3d_transparency(i24);
                                    option_labelVar82.setValue(i24);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            slider_uiVar74.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.225
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                    optionExpand.this.getSelectedText().setShadow_3d_radius(i24);
                                    option_labelVar83.setValue(i24);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            slider_uiVar75.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.226
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i24, boolean z4) {
                                    optionExpand.this.getSelectedText().setShadow_3d_expand(i24);
                                    option_labelVar84.setValue(i24);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            unifiedcolor_selector15.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.227
                                @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                                public void colorChanged(int i24, int i25, GradientMaker.GradientFill gradientFill2) {
                                    optionExpand.this.getSelectedText().setShadow_3d_color(i25);
                                }
                            });
                            linearLayout31.addView(unifiedcolor_selector15);
                            linearLayout31.addView(option_labelVar82);
                            linearLayout31.addView(slider_uiVar73);
                            linearLayout31.addView(option_labelVar83);
                            linearLayout31.addView(slider_uiVar74);
                            linearLayout31.addView(option_labelVar84);
                            linearLayout31.addView(slider_uiVar75);
                            optionexpand2.controlsLayout.addView(option_toggleVar25);
                            optionexpand2.controlsLayout.addView(linearLayout31, new LinearLayout.LayoutParams(-2, -2));
                            optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.228
                                @Override // java.lang.Runnable
                                public void run() {
                                    optionExpand.this.getSelectedText().setShadow_3d_enabled(zIsShadow_3d_enabled);
                                    optionExpand.this.getSelectedText().setShadow_3d_color(shadow_3d_color);
                                    optionExpand.this.getSelectedText().setShadow_3d_transparency(shadow_3d_transparency);
                                    optionExpand.this.getSelectedText().setShadow_3d_radius(shadow_3d_radius);
                                    optionExpand.this.getSelectedText().setShadow_3d_expand(shadow_3d_expand);
                                }
                            };
                        } else {
                            if (i != 12) {
                                if (i == 48) {
                                    iDpToPixels = optionexpand2.dpToPixels(R.styleable.AppCompatTheme_windowNoTitle);
                                    iSqrt = (int) (Math.sqrt(Math.pow(MainActivity.helperClass.getContainerHeight(), 2.0d) + Math.pow(MainActivity.helperClass.getContainerWidth(), 2.0d)) * 0.6000000238418579d);
                                    zIsThreeDEnabled = getSelectedText().isThreeDEnabled();
                                    threeDViewType = getSelectedText().getThreeDViewType();
                                    final int threeDDepth2 = getSelectedText().getThreeDDepth();
                                    threeDDepthFillType = getSelectedText().getThreeDDepthFillType();
                                    final int threeDDepthColorFill2 = getSelectedText().getThreeDDepthColorFill();
                                    final GradientMaker.GradientFill threeDDepthGradientFill2 = getSelectedText().getThreeDDepthGradientFill();
                                    final boolean zIsThreeDDepthColorAutomatic2 = getSelectedText().isThreeDDepthColorAutomatic();
                                    final int threeDDepthDarken2 = getSelectedText().getThreeDDepthDarken();
                                    final boolean zIsThreeDStokeInclude2 = getSelectedText().isThreeDStokeInclude();
                                    final int textRotationX3 = getSelectedText().getTextRotationX();
                                    final int textRotationY3 = getSelectedText().getTextRotationY();
                                    final int i24 = getSelectedText().angle;
                                    final int threeDObliqueAngle2 = getSelectedText().getThreeDObliqueAngle();
                                    final boolean zIsThreeDLightingEnabled2 = getSelectedText().isThreeDLightingEnabled();
                                    final int embossLightAngle3 = getSelectedText().getEmbossLightAngle();
                                    final int threeDLightingIntensity2 = getSelectedText().getThreeDLightingIntensity();
                                    final int threeDLightingShadow2 = getSelectedText().getThreeDLightingShadow();
                                    final int threeDLightingSpecularHardness2 = getSelectedText().getThreeDLightingSpecularHardness();
                                    linearLayout2 = new LinearLayout(optionexpand2.v.getContext());
                                    if (zIsThreeDEnabled) {
                                        i4 = 0;
                                    } else {
                                        i4 = 8;
                                    }
                                    linearLayout2.setVisibility(i4);
                                    linearLayout2.setOrientation(1);
                                    option_toggle option_toggleVar26 = new option_toggle(optionexpand2.v.getContext(), zIsThreeDEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.237
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                            linearLayout2.setVisibility(z4 ? 0 : 8);
                                            optionExpand.this.getSelectedText().set3dEnabled(z4);
                                        }
                                    });
                                    LinearLayout linearLayout32 = new LinearLayout(optionexpand2.v.getContext());
                                    View.inflate(optionexpand2.v.getContext(), R.layout.type_preset, linearLayout32);
                                    SegmentedGroup segmentedGroup6 = (SegmentedGroup) linearLayout32.findViewById(R.id.segmented_types);
                                    segmentedGroup6.setLayerType(1, null);
                                    segmentedGroup6.setTintColor(Color.parseColor("#e91e63"), -1);
                                    radioButton = (RadioButton) segmentedGroup6.findViewById(R.id.perspective_rButton);
                                    radioButton2 = (RadioButton) segmentedGroup6.findViewById(R.id.oblique_rButton);
                                    Context context = optionexpand2.v.getContext();
                                    String string = optionexpand2.callback.getString(R.string.depth1);
                                    if (threeDDepthFillType == 3) {
                                        i5 = iSqrt;
                                    } else {
                                        i5 = iDpToPixels;
                                    }
                                    final option_label option_labelVar85 = new option_label(context, string, true, optionexpand2.toPercent(threeDDepth2, i5), 3);
                                    Context context2 = optionexpand2.v.getContext();
                                    if (threeDDepthFillType == 3) {
                                        i6 = iSqrt;
                                    } else {
                                        i6 = iDpToPixels;
                                    }
                                    slider_ui slider_uiVar76 = new slider_ui(context2, 1, 100, optionexpand2.toPercent(threeDDepth2, i6));
                                    View option_labelVar86 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.depth_color), false, 0, 3);
                                    final unifiedColor_selector unifiedcolor_selector16 = new unifiedColor_selector(optionexpand2.v.getContext(), true, threeDDepthFillType, threeDDepthColorFill2, threeDDepthGradientFill2);
                                    unifiedcolor_selector16.setIsAutomatic(zIsThreeDDepthColorAutomatic2);
                                    unifiedcolor_selector16.setShowAutomatic(true, zIsThreeDDepthColorAutomatic2);
                                    final option_label option_labelVar87 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.darken), true, threeDDepthDarken2, 2);
                                    slider_ui slider_uiVar77 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDDepthDarken2);
                                    option_labelVar = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.extrude_stroke), false, 0, 3);
                                    option_toggleVar = new option_toggle(optionexpand2.v.getContext(), zIsThreeDStokeInclude2, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.238
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                            optionExpand.this.getSelectedText().set3dDepth(optionExpand.this.getSelectedText().getThreeDDepth(), optionExpand.this.getSelectedText().getThreeDDepthDarken(), optionExpand.this.getSelectedText().getThreeDQuality(), z4);
                                        }
                                    });
                                    final option_label option_labelVar88 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.x_rot), true, textRotationX3, 1);
                                    slider_ui slider_uiVar78 = new slider_ui(optionexpand2.v.getContext(), -80, 80, textRotationX3);
                                    final option_label option_labelVar89 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.y_rot), true, textRotationY3, 1);
                                    slider_ui slider_uiVar79 = new slider_ui(optionexpand2.v.getContext(), -80, 80, textRotationY3);
                                    final option_label option_labelVar90 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.z_rot), true, i24, 1);
                                    slider_ui slider_uiVar80 = new slider_ui(optionexpand2.v.getContext(), -180, 180, i24);
                                    final option_label option_labelVar91 = new option_label(optionexpand2.v.getContext(), "oblique angle", true, threeDObliqueAngle2, 1);
                                    seekArc_ui seekarc_ui4 = new seekArc_ui(optionexpand2.v.getContext(), threeDObliqueAngle2, new SeekArc.OnSeekArcChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.239
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onProgressChanged(SeekArc seekArc, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().set3dObliqueAngle(i25);
                                            option_labelVar91.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onStartTrackingTouch(SeekArc seekArc) {
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onStopTrackingTouch(SeekArc seekArc) {
                                        }
                                    });
                                    seekarc_ui4.ignoreInterceptTouchFor(getScroller());
                                    linearLayout3 = new LinearLayout(optionexpand2.v.getContext());
                                    linearLayout4 = new LinearLayout(optionexpand2.v.getContext());
                                    linearLayout3.setOrientation(1);
                                    linearLayout4.setOrientation(1);
                                    linearLayout3.addView(option_labelVar88);
                                    linearLayout3.addView(slider_uiVar78);
                                    linearLayout3.addView(option_labelVar89);
                                    linearLayout3.addView(slider_uiVar79);
                                    linearLayout4.addView(option_labelVar91);
                                    linearLayout4.addView(seekarc_ui4);
                                    final LinearLayout linearLayout33 = new LinearLayout(optionexpand2.v.getContext());
                                    linearLayout33.setOrientation(1);
                                    View option_toggleVar27 = new option_toggle(optionexpand2.v.getContext(), zIsThreeDLightingEnabled2, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.240
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                            linearLayout33.setVisibility(z4 ? 0 : 8);
                                            optionExpand.this.getSelectedText().set3dLighting(z4, optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getThreeDLightingIntensity(), optionExpand.this.getSelectedText().getThreeDLightingShadow(), optionExpand.this.getSelectedText().getThreeDLightingSpecularHardness());
                                        }
                                    });
                                    final option_label option_labelVar92 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_light_direction), true, embossLightAngle3, 1);
                                    seekArc_ui seekarc_ui5 = new seekArc_ui(optionexpand2.v.getContext(), embossLightAngle3, new SeekArc.OnSeekArcChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.241
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onProgressChanged(SeekArc seekArc, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), i25, optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                            option_labelVar92.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onStartTrackingTouch(SeekArc seekArc) {
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onStopTrackingTouch(SeekArc seekArc) {
                                        }
                                    });
                                    seekarc_ui5.ignoreInterceptTouchFor(getScroller());
                                    final option_label option_labelVar93 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_intensity), true, threeDLightingIntensity2, 3);
                                    slider_ui slider_uiVar81 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDLightingIntensity2);
                                    final option_label option_labelVar94 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.shadow), true, threeDLightingShadow2, 3);
                                    slider_ui slider_uiVar82 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDLightingShadow2);
                                    final option_label option_labelVar95 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_specular_hardness), true, threeDLightingSpecularHardness2, 3);
                                    slider_ui slider_uiVar83 = new slider_ui(optionexpand2.v.getContext(), 0, 100, threeDLightingSpecularHardness2);
                                    linearLayout33.addView(option_labelVar92);
                                    linearLayout33.addView(seekarc_ui5);
                                    linearLayout33.addView(option_labelVar93);
                                    linearLayout33.addView(slider_uiVar81);
                                    linearLayout33.addView(option_labelVar94);
                                    linearLayout33.addView(slider_uiVar82);
                                    linearLayout33.addView(option_labelVar95);
                                    linearLayout33.addView(slider_uiVar83);
                                    if (threeDViewType == 1) {
                                        radioButton.setChecked(true);
                                        linearLayout3.setVisibility(0);
                                        linearLayout5 = linearLayout4;
                                        linearLayout5.setVisibility(8);
                                    } else {
                                        linearLayout5 = linearLayout4;
                                        if (threeDViewType == 3) {
                                            radioButton2.setChecked(true);
                                            linearLayout3.setVisibility(8);
                                            linearLayout5.setVisibility(0);
                                        }
                                    }
                                    segmentedGroup6.setOnCheckedChangeListener(new RadioGroup.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.242
                                        @Override // android.widget.RadioGroup.OnCheckedChangeListener
                                        public void onCheckedChanged(RadioGroup radioGroup, int i25) {
                                            if (i25 == R.id.oblique_rButton) {
                                                optionExpand.this.getSelectedText().set3dViewType(3);
                                                linearLayout3.setVisibility(8);
                                                linearLayout5.setVisibility(0);
                                            } else if (i25 == R.id.perspective_rButton) {
                                                optionExpand.this.getSelectedText().set3dViewType(1);
                                                linearLayout3.setVisibility(0);
                                                linearLayout5.setVisibility(8);
                                            }
                                        }
                                    });
                                    View view4 = linearLayout5;
                                    slider_uiVar76.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.243
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().set3dDepth(optionExpand.this.toNum(i25, threeDDepthFillType == 3 ? iSqrt : iDpToPixels), optionExpand.this.getSelectedText().getThreeDDepthDarken(), optionExpand.this.getSelectedText().getThreeDQuality(), optionExpand.this.getSelectedText().isThreeDStokeInclude());
                                            option_labelVar85.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    unifiedcolor_selector16.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.244
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                                        public void colorChanged(int i25, int i26, GradientMaker.GradientFill gradientFill2) {
                                            optionExpand.this.getSelectedText().set3dDepthColor(i25, i26, gradientFill2, unifiedcolor_selector16.isAutomatic());
                                        }
                                    });
                                    slider_uiVar77.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.245
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().set3dDepth(optionExpand.this.getSelectedText().getThreeDDepth(), i25, optionExpand.this.getSelectedText().getThreeDQuality(), optionExpand.this.getSelectedText().isThreeDStokeInclude());
                                            option_labelVar87.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar78.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.246
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().rotate3d(i25, optionExpand.this.getSelectedText().getTextRotationY());
                                            option_labelVar88.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar79.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.247
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().rotate3d(optionExpand.this.getSelectedText().getTextRotationX(), i25);
                                            option_labelVar89.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar80.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.248
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().rotateText(i25);
                                            option_labelVar90.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar81.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.249
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().set3dLighting(optionExpand.this.getSelectedText().isThreeDLightingEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), i25, optionExpand.this.getSelectedText().getThreeDLightingShadow(), optionExpand.this.getSelectedText().getThreeDLightingSpecularHardness());
                                            option_labelVar93.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar82.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.250
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().set3dLighting(optionExpand.this.getSelectedText().isThreeDLightingEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getThreeDLightingIntensity(), i25, optionExpand.this.getSelectedText().getThreeDLightingSpecularHardness());
                                            option_labelVar94.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar83.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.251
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().set3dLighting(optionExpand.this.getSelectedText().isThreeDLightingEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getThreeDLightingIntensity(), optionExpand.this.getSelectedText().getThreeDLightingShadow(), i25);
                                            option_labelVar95.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    linearLayout2.addView(new option_label(this.v.getContext(), this.callback.getString(R.string.view_type), false, 0, 3));
                                    linearLayout2.addView(linearLayout32);
                                    linearLayout2.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.depth)));
                                    linearLayout2.addView(option_labelVar85);
                                    linearLayout2.addView(slider_uiVar76);
                                    linearLayout2.addView(option_labelVar86);
                                    linearLayout2.addView(unifiedcolor_selector16);
                                    linearLayout2.addView(option_labelVar87);
                                    linearLayout2.addView(slider_uiVar77);
                                    if (getSelectedText().getStrokeEnabled()) {
                                        linearLayout2.addView(option_labelVar);
                                        linearLayout2.addView(option_toggleVar);
                                    }
                                    linearLayout2.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.rotation_3d)));
                                    linearLayout2.addView(linearLayout3);
                                    linearLayout2.addView(view4);
                                    linearLayout2.addView(option_labelVar90);
                                    linearLayout2.addView(slider_uiVar80);
                                    linearLayout2.addView(new section_title(this.v.getContext(), this.callback.getString(R.string.simulate_lighting)));
                                    linearLayout2.addView(option_toggleVar27);
                                    linearLayout2.addView(linearLayout33);
                                    this.controlsLayout.addView(option_toggleVar26);
                                    this.controlsLayout.addView(linearLayout2);
                                    this.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.252
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            optionExpand.this.getSelectedText().freezeFullRedraw();
                                            optionExpand.this.getSelectedText().set3dEnabled(zIsThreeDEnabled);
                                            optionExpand.this.getSelectedText().set3dViewType(threeDViewType);
                                            optionExpand.this.getSelectedText().set3dDepth(threeDDepth2, threeDDepthDarken2, optionExpand.this.getSelectedText().getThreeDQuality(), zIsThreeDStokeInclude2);
                                            optionExpand.this.getSelectedText().set3dDepthColor(threeDDepthFillType, threeDDepthColorFill2, threeDDepthGradientFill2, zIsThreeDDepthColorAutomatic2);
                                            optionExpand.this.getSelectedText().set3dLighting(zIsThreeDLightingEnabled2, embossLightAngle3, threeDLightingIntensity2, threeDLightingShadow2, threeDLightingSpecularHardness2);
                                            optionExpand.this.getSelectedText().set3dObliqueAngle(threeDObliqueAngle2);
                                            optionExpand.this.getSelectedText().rotate3d(textRotationX3, textRotationY3);
                                            optionExpand.this.getSelectedText().UnFreezeFullRedraw();
                                            optionExpand.this.getSelectedText().rotateText(i24);
                                        }
                                    };
                                    return;
                                }
                                optionexpand = optionexpand2;
                                if (i == 92) {
                                    final PointF pointF5 = new PointF(getSelectedText().perspectivePoint1.x, getSelectedText().perspectivePoint1.y);
                                    final PointF pointF6 = new PointF(getSelectedText().perspectivePoint2.x, getSelectedText().perspectivePoint2.y);
                                    final PointF pointF7 = new PointF(getSelectedText().perspectivePoint3.x, getSelectedText().perspectivePoint3.y);
                                    final PointF pointF8 = new PointF(getSelectedText().perspectivePoint4.x, getSelectedText().perspectivePoint4.y);
                                    final boolean zIsPerspectiveEnabled2 = getSelectedText().isPerspectiveEnabled();
                                    optionexpand.callback.perspectiveTool.setComponentReference(getSelectedText());
                                    optionexpand.callback.perspectiveTool.setVisibility(0);
                                    optionexpand.callback.perspectiveTool.setPerspectiveToolInterface(new PerspectiveTool.PerspectiveToolInterface() { // from class: com.imaginstudio.imagetools.pixellab.controls.-$$Lambda$optionExpand$MPFn0YPppq_oK6KTY_8IQ4tnQpw
                                        @Override // com.imaginstudio.imagetools.pixellab.ShapeObject.PerspectiveTool.PerspectiveToolInterface
                                        public final void handlesDragged(PointF pointF9, PointF pointF10, PointF pointF11, PointF pointF12) {
                                            optionExpand.this.lambda$addControlsForMessage$19$optionExpand(pointF9, pointF10, pointF11, pointF12);
                                        }
                                    });
                                    optionexpand.callback.perspectiveTool.setHandles(getSelectedText().perspectivePoint1, getSelectedText().perspectivePoint2, getSelectedText().perspectivePoint3, getSelectedText().perspectivePoint4, new RectF(getSelectedText().getX(), getSelectedText().getY(), getSelectedText().getX() + getSelectedText().textWidth, getSelectedText().getY() + getSelectedText().textHeight));
                                    option_toggle option_toggleVar28 = new option_toggle(optionexpand.v.getContext(), zIsPerspectiveEnabled2, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.253
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                            optionExpand.this.getSelectedText().setPerspectiveEnabled(z4);
                                        }
                                    });
                                    ImageButton imageButton45 = new ImageButton(optionexpand.v.getContext());
                                    imageButton45.setBackgroundDrawable(getResources().getDrawable(R.drawable.round_button_style));
                                    imageButton45.setColorFilter(appDefault.blueHighlightColor);
                                    imageButton45.setImageDrawable(getResources().getDrawable(R.drawable.controls_clear));
                                    imageButton45.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.254
                                        @Override // android.view.View.OnClickListener
                                        public void onClick(View view5) {
                                            optionExpand.this.getSelectedText().restorePerspectivePoints();
                                            optionExpand.this.callback.perspectiveTool.setHandles(optionExpand.this.getSelectedText().perspectivePoint1, optionExpand.this.getSelectedText().perspectivePoint2, optionExpand.this.getSelectedText().perspectivePoint3, optionExpand.this.getSelectedText().perspectivePoint4);
                                        }
                                    });
                                    LinearLayout.LayoutParams layoutParams39 = new LinearLayout.LayoutParams(optionexpand.dpToPixels(50), optionexpand.dpToPixels(50));
                                    layoutParams39.gravity = 1;
                                    optionexpand.controlsLayout.addView(option_toggleVar28);
                                    optionexpand.controlsLayout.addView(imageButton45, layoutParams39);
                                    optionexpand.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.255
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            optionExpand.this.getSelectedText().setPerspectiveEnabled(zIsPerspectiveEnabled2);
                                            optionExpand.this.getSelectedText().setPerspectivePoints(pointF5, pointF6, pointF7, pointF8);
                                        }
                                    };
                                    return;
                                }
                                if (i == 47) {
                                    final Boolean boolValueOf2 = Boolean.valueOf(getSelectedText().isEmbossEnabled());
                                    final int embossLightAngle4 = getSelectedText().getEmbossLightAngle();
                                    final int embossIntensity2 = getSelectedText().getEmbossIntensity();
                                    final int embossAmbient2 = getSelectedText().getEmbossAmbient();
                                    final int embossHardness2 = getSelectedText().getEmbossHardness();
                                    final int embossBevel2 = getSelectedText().getEmbossBevel();
                                    zIsEmbossIncludeStroke = getSelectedText().isEmbossIncludeStroke();
                                    linearLayout = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout.setVisibility(boolValueOf2.booleanValue() ? 0 : 8);
                                    linearLayout.setOrientation(1);
                                    option_toggle option_toggleVar29 = new option_toggle(optionexpand.v.getContext(), boolValueOf2.booleanValue(), new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.256
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                            linearLayout.setVisibility(z4 ? 0 : 8);
                                            optionExpand.this.getSelectedText().setEmboss(z4, optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                        }
                                    });
                                    final option_label option_labelVar96 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_light_direction), true, embossLightAngle4, 1);
                                    seekArc_ui seekarc_ui6 = new seekArc_ui(optionexpand.v.getContext(), embossLightAngle4, new SeekArc.OnSeekArcChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.257
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onProgressChanged(SeekArc seekArc, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), i25, optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                            option_labelVar96.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onStartTrackingTouch(SeekArc seekArc) {
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.SeekArc.OnSeekArcChangeListener
                                        public void onStopTrackingTouch(SeekArc seekArc) {
                                        }
                                    });
                                    seekarc_ui6.ignoreInterceptTouchFor(getScroller());
                                    final option_label option_labelVar97 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_intensity), true, embossIntensity2, 3);
                                    slider_ui slider_uiVar84 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossIntensity2);
                                    final option_label option_labelVar98 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_ambient_light), true, embossAmbient2, 3);
                                    slider_ui slider_uiVar85 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossAmbient2);
                                    final option_label option_labelVar99 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_specular_hardness), true, embossHardness2, 3);
                                    slider_ui slider_uiVar86 = new slider_ui(optionexpand.v.getContext(), 0, 100, embossHardness2);
                                    final option_label option_labelVar100 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_bevel), true, embossBevel2, 3);
                                    slider_ui slider_uiVar87 = new slider_ui(optionexpand.v.getContext(), 1, 100, embossBevel2);
                                    slider_uiVar84.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.258
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), i25, optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                            option_labelVar97.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar85.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.259
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), i25, optionExpand.this.getSelectedText().getEmbossHardness(), optionExpand.this.getSelectedText().getEmbossBevel());
                                            option_labelVar98.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar86.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.260
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), i25, optionExpand.this.getSelectedText().getEmbossBevel());
                                            option_labelVar99.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar87.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.261
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setEmboss(optionExpand.this.getSelectedText().isEmbossEnabled(), optionExpand.this.getSelectedText().getEmbossLightAngle(), optionExpand.this.getSelectedText().getEmbossIntensity(), optionExpand.this.getSelectedText().getEmbossAmbient(), optionExpand.this.getSelectedText().getEmbossHardness(), i25);
                                            option_labelVar100.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    linearLayout.addView(option_labelVar96);
                                    linearLayout.addView(seekarc_ui6);
                                    linearLayout.addView(new section_title(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.advanced)));
                                    linearLayout.addView(option_labelVar97);
                                    linearLayout.addView(slider_uiVar84);
                                    linearLayout.addView(option_labelVar98);
                                    linearLayout.addView(slider_uiVar85);
                                    linearLayout.addView(option_labelVar99);
                                    linearLayout.addView(slider_uiVar86);
                                    linearLayout.addView(option_labelVar100);
                                    linearLayout.addView(slider_uiVar87);
                                    if (getSelectedText().getStrokeEnabled()) {
                                        option_label option_labelVar101 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.include_stroke), false, 0, 3);
                                        option_toggle option_toggleVar30 = new option_toggle(optionexpand.v.getContext(), zIsEmbossIncludeStroke, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.262
                                            @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                            public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                                optionExpand.this.getSelectedText().setEmbossIncludeStroke(z4);
                                            }
                                        });
                                        linearLayout.addView(option_labelVar101);
                                        linearLayout.addView(option_toggleVar30);
                                    }
                                    optionexpand.controlsLayout.addView(option_toggleVar29);
                                    optionexpand.controlsLayout.addView(linearLayout, new LinearLayout.LayoutParams(-2, -2));
                                    optionexpand.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.263
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            optionExpand.this.getSelectedText().setEmboss(boolValueOf2.booleanValue(), embossLightAngle4, embossIntensity2, embossAmbient2, embossHardness2, embossBevel2);
                                            optionExpand.this.getSelectedText().setEmbossIncludeStroke(zIsEmbossIncludeStroke);
                                        }
                                    };
                                    return;
                                }
                                if (i == 13) {
                                    final boolean innerEnabled = getSelectedText().getInnerEnabled();
                                    final int innerColor = getSelectedText().getInnerColor();
                                    final int innerRadius = getSelectedText().getInnerRadius();
                                    final int innerDx = getSelectedText().getInnerDx();
                                    final int innerDy = getSelectedText().getInnerDy();
                                    final LinearLayout linearLayout34 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout34.setVisibility(innerEnabled ? 0 : 8);
                                    linearLayout34.setOrientation(1);
                                    final unifiedColor_selector unifiedcolor_selector17 = new unifiedColor_selector(optionexpand.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, innerColor, null);
                                    final option_label option_labelVar102 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_blur_radius), true, innerRadius, 3);
                                    final slider_ui slider_uiVar88 = new slider_ui(optionexpand.v.getContext(), 0, 25, innerRadius);
                                    final option_label option_labelVar103 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_x), true, innerDx, 3);
                                    final slider_ui slider_uiVar89 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), innerDx);
                                    final option_label option_labelVar104 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_y), true, innerDy, 3);
                                    final slider_ui slider_uiVar90 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(70), optionexpand.dpToPixels(70), innerDy);
                                    final option_toggle option_toggleVar31 = new option_toggle(optionexpand.v.getContext(), innerEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.264
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                            linearLayout34.setVisibility(z4 ? 0 : 8);
                                            optionExpand.this.getSelectedText().setInnerShadow(z4, slider_uiVar88.getBarValue(), slider_uiVar89.getBarValue(), slider_uiVar90.getBarValue(), unifiedcolor_selector17.getCurrColor());
                                        }
                                    });
                                    slider_uiVar88.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.265
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setInnerShadow(option_toggleVar31.getState(), i25, slider_uiVar89.getBarValue(), slider_uiVar90.getBarValue(), unifiedcolor_selector17.getCurrColor());
                                            option_labelVar102.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar89.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.266
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setInnerShadow(option_toggleVar31.getState(), slider_uiVar88.getBarValue(), i25, slider_uiVar90.getBarValue(), unifiedcolor_selector17.getCurrColor());
                                            option_labelVar103.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar90.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.267
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setInnerShadow(option_toggleVar31.getState(), slider_uiVar88.getBarValue(), slider_uiVar89.getBarValue(), i25, unifiedcolor_selector17.getCurrColor());
                                            option_labelVar104.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    unifiedcolor_selector17.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.268
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                                        public void colorChanged(int i25, int i26, GradientMaker.GradientFill gradientFill2) {
                                            optionExpand.this.getSelectedText().setInnerShadow(option_toggleVar31.getState(), slider_uiVar88.getBarValue(), slider_uiVar89.getBarValue(), slider_uiVar90.getBarValue(), i26);
                                        }
                                    });
                                    linearLayout34.addView(unifiedcolor_selector17);
                                    linearLayout34.addView(option_labelVar102);
                                    linearLayout34.addView(slider_uiVar88);
                                    linearLayout34.addView(option_labelVar103);
                                    linearLayout34.addView(slider_uiVar89);
                                    linearLayout34.addView(option_labelVar104);
                                    linearLayout34.addView(slider_uiVar90);
                                    optionexpand.controlsLayout.addView(option_toggleVar31);
                                    optionexpand.controlsLayout.addView(linearLayout34, new LinearLayout.LayoutParams(-2, -2));
                                    optionexpand.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.269
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            optionExpand.this.getSelectedText().setInnerShadow(innerEnabled, innerRadius, innerDx, innerDy, innerColor);
                                        }
                                    };
                                    return;
                                }
                                if (i == 11) {
                                    final boolean strokeEnabled2 = getSelectedText().getStrokeEnabled();
                                    final int strokeColor2 = getSelectedText().getStrokeColor();
                                    final int strokeRadius2 = getSelectedText().getStrokeRadius();
                                    final int strokeFillType = getSelectedText().getStrokeFillType();
                                    final GradientMaker.GradientFill strokeGradient = getSelectedText().getStrokeGradient();
                                    final LinearLayout linearLayout35 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout35.setVisibility(strokeEnabled2 ? 0 : 8);
                                    linearLayout35.setOrientation(1);
                                    final unifiedColor_selector unifiedcolor_selector18 = new unifiedColor_selector(optionexpand.v.getContext(), true, strokeFillType, strokeColor2, strokeGradient);
                                    final option_label option_labelVar105 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_stroke_width), true, strokeRadius2, 3);
                                    final slider_ui slider_uiVar91 = new slider_ui(optionexpand.v.getContext(), 0, optionexpand.dpToPixels(25), strokeRadius2);
                                    final option_toggle option_toggleVar32 = new option_toggle(optionexpand.v.getContext(), strokeEnabled2, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.270
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z4) {
                                            linearLayout35.setVisibility(z4 ? 0 : 8);
                                            optionExpand.this.getSelectedText().setStroke(z4, slider_uiVar91.getBarValue(), unifiedcolor_selector18.getFillType(), unifiedcolor_selector18.getCurrColor(), unifiedcolor_selector18.getCurrGradient());
                                        }
                                    });
                                    slider_uiVar91.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.271
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().setStroke(option_toggleVar32.getState(), i25, unifiedcolor_selector18.getFillType(), unifiedcolor_selector18.getCurrColor(), unifiedcolor_selector18.getCurrGradient());
                                            option_labelVar105.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    unifiedcolor_selector18.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.272
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                                        public void colorChanged(int i25, int i26, GradientMaker.GradientFill gradientFill2) {
                                            optionExpand.this.getSelectedText().setStroke(option_toggleVar32.getState(), slider_uiVar91.getBarValue(), i25, i26, gradientFill2);
                                        }
                                    });
                                    linearLayout35.addView(unifiedcolor_selector18);
                                    linearLayout35.addView(option_labelVar105);
                                    linearLayout35.addView(slider_uiVar91);
                                    optionexpand.controlsLayout.addView(option_toggleVar32);
                                    optionexpand.controlsLayout.addView(linearLayout35, new LinearLayout.LayoutParams(-2, -2));
                                    optionexpand.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.273
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            optionExpand.this.getSelectedText().setStroke(strokeEnabled2, strokeRadius2, strokeFillType, strokeColor2, strokeGradient);
                                        }
                                    };
                                    return;
                                }
                                if (i == 15) {
                                    final int textRotationX4 = getSelectedText().getTextRotationX();
                                    final int textRotationY4 = getSelectedText().getTextRotationY();
                                    final slider_ui slider_uiVar92 = new slider_ui(optionexpand.v.getContext(), -180, 180, textRotationX4);
                                    final option_label option_labelVar106 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_x_axis), true, textRotationX4, 1);
                                    final slider_ui slider_uiVar93 = new slider_ui(optionexpand.v.getContext(), -180, 180, textRotationY4);
                                    final option_label option_labelVar107 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_y_axis), true, textRotationY4, 1);
                                    slider_uiVar92.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.274
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().rotate3d(slider_uiVar92.getBarValue(), slider_uiVar93.getBarValue());
                                            option_labelVar106.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    slider_uiVar93.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.275
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i25, boolean z4) {
                                            optionExpand.this.getSelectedText().rotate3d(slider_uiVar92.getBarValue(), slider_uiVar93.getBarValue());
                                            option_labelVar107.setValue(i25);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    optionexpand.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.276
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            optionExpand.this.getSelectedText().rotate3d(textRotationX4, textRotationY4);
                                        }
                                    };
                                    optionexpand.resetAbility.setVisibility(0);
                                    optionexpand.resetAbility.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.277
                                        @Override // android.view.View.OnClickListener
                                        public void onClick(View view5) {
                                            slider_uiVar92.setBarValue(0);
                                            slider_uiVar93.setBarValue(0);
                                        }
                                    });
                                    optionexpand.controlsLayout.addView(option_labelVar106);
                                    optionexpand.controlsLayout.addView(slider_uiVar92);
                                    optionexpand.controlsLayout.addView(option_labelVar107);
                                    optionexpand.controlsLayout.addView(slider_uiVar93);
                                    return;
                                }
                                if (i == 17) {
                                    final boolean z4 = getSelectedText().reflectionEnabled;
                                    final int i25 = getSelectedText().reflection_dy;
                                    final LinearLayout linearLayout36 = new LinearLayout(optionexpand.v.getContext());
                                    linearLayout36.setVisibility(z4 ? 0 : 8);
                                    linearLayout36.setOrientation(1);
                                    final option_label option_labelVar108 = new option_label(optionexpand.v.getContext(), optionexpand.callback.getString(R.string.option_label_offset_vertical), true, i25, 3);
                                    final slider_ui slider_uiVar94 = new slider_ui(optionexpand.v.getContext(), -optionexpand.dpToPixels(30), optionexpand.dpToPixels(30), i25);
                                    final option_toggle option_toggleVar33 = new option_toggle(optionexpand.v.getContext(), z4, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.278
                                        @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                        public void onCheckedChanged(CompoundButton compoundButton, boolean z5) {
                                            linearLayout36.setVisibility(z5 ? 0 : 8);
                                            optionExpand.this.getSelectedText().setReflection(z5, slider_uiVar94.getBarValue());
                                        }
                                    });
                                    slider_uiVar94.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.279
                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i26, boolean z5) {
                                            optionExpand.this.getSelectedText().setReflection(option_toggleVar33.getState(), i26);
                                            option_labelVar108.setValue(i26);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                        }

                                        @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                        public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                            DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                        }
                                    });
                                    linearLayout36.addView(option_labelVar108);
                                    linearLayout36.addView(slider_uiVar94);
                                    optionexpand.controlsLayout.addView(option_toggleVar33);
                                    optionexpand.controlsLayout.addView(linearLayout36, new LinearLayout.LayoutParams(-2, -2));
                                    optionexpand.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.280
                                        @Override // java.lang.Runnable
                                        public void run() {
                                            optionExpand.this.getSelectedText().setReflection(z4, i25);
                                        }
                                    };
                                    return;
                                }
                                return;
                            }
                            final boolean outerShadowEnabled = getSelectedText().getOuterShadowEnabled();
                            final int outerShadowColor = getSelectedText().getOuterShadowColor();
                            int iAlphaPercentFromColor = optionexpand2.alphaPercentFromColor(outerShadowColor);
                            final int outer_shadow_radius = (int) getSelectedText().getOuter_shadow_radius();
                            final int outer_shadow_dx = getSelectedText().getOuter_shadow_dx();
                            final int outer_shadow_dy = getSelectedText().getOuter_shadow_dy();
                            final boolean outerGlowEnabled = getSelectedText().getOuterGlowEnabled();
                            final LinearLayout linearLayout37 = new LinearLayout(optionexpand2.v.getContext());
                            if (outerShadowEnabled) {
                                i7 = 0;
                            } else {
                                i7 = 8;
                            }
                            linearLayout37.setVisibility(i7);
                            linearLayout37.setOrientation(1);
                            final unifiedColor_selector unifiedcolor_selector19 = new unifiedColor_selector(optionexpand2.v.getContext(), false, unifiedColor_selector.TYPE_COLOR, outerShadowColor, null);
                            final option_label option_labelVar109 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.controls_opacity), true, iAlphaPercentFromColor, 2);
                            final slider_ui slider_uiVar95 = new slider_ui(optionexpand2.v.getContext(), 0, 100, iAlphaPercentFromColor);
                            final option_label option_labelVar110 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_blur_radius), true, outer_shadow_radius, 3);
                            final slider_ui slider_uiVar96 = new slider_ui(optionexpand2.v.getContext(), 0, 50, outer_shadow_radius);
                            option_label option_labelVar111 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.outer_glow), false, 0, 3);
                            final option_label option_labelVar112 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_offset_x), true, outer_shadow_dx, 3);
                            final slider_ui slider_uiVar97 = new slider_ui(optionexpand2.v.getContext(), -optionexpand2.dpToPixels(70), optionexpand2.dpToPixels(70), outer_shadow_dx);
                            final option_label option_labelVar113 = new option_label(optionexpand2.v.getContext(), optionexpand2.callback.getString(R.string.option_label_offset_y), true, outer_shadow_dy, 3);
                            final slider_ui slider_uiVar98 = new slider_ui(optionexpand2.v.getContext(), -optionexpand2.dpToPixels(70), optionexpand2.dpToPixels(70), outer_shadow_dy);
                            final option_toggle option_toggleVar34 = new option_toggle(optionexpand2.v.getContext(), outerGlowEnabled, null);
                            final option_toggle option_toggleVar35 = new option_toggle(optionexpand2.v.getContext(), outerShadowEnabled, new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.229
                                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                public void onCheckedChanged(CompoundButton compoundButton, boolean z5) {
                                    linearLayout37.setVisibility(z5 ? 0 : 8);
                                    optionExpand.this.getSelectedText().setOuterShadow(z5, option_toggleVar34.getState(), slider_uiVar96.getBarValue(), slider_uiVar97.getBarValue(), slider_uiVar98.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                }
                            });
                            option_toggleVar34.setOnCheckedChange(new CompoundButton.OnCheckedChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.230
                                @Override // android.widget.CompoundButton.OnCheckedChangeListener
                                public void onCheckedChanged(CompoundButton compoundButton, boolean z5) {
                                    optionExpand.this.getSelectedText().setOuterShadow(option_toggleVar35.getState(), z5, slider_uiVar96.getBarValue(), slider_uiVar97.getBarValue(), slider_uiVar98.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                }
                            });
                            slider_uiVar95.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.231
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i26, boolean z5) {
                                    option_labelVar109.setValue(i26);
                                    if (z5) {
                                        int currColor2 = unifiedcolor_selector19.getCurrColor();
                                        optionExpand.this.getSelectedText().setOuterShadowColor(Color.argb(optionExpand.this.toNum(i26, 255), Color.red(currColor2), Color.green(currColor2), Color.blue(currColor2)));
                                    }
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            slider_uiVar96.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.232
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i26, boolean z5) {
                                    optionExpand.this.getSelectedText().setOuterShadow(option_toggleVar35.getState(), option_toggleVar34.getState(), i26, slider_uiVar97.getBarValue(), slider_uiVar98.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                    option_labelVar110.setValue(i26);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            slider_uiVar97.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.233
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i26, boolean z5) {
                                    optionExpand.this.getSelectedText().setOuterShadow(option_toggleVar35.getState(), option_toggleVar34.getState(), slider_uiVar96.getBarValue(), i26, slider_uiVar98.getBarValue(), optionExpand.this.getSelectedText().getOuterShadowColor());
                                    option_labelVar112.setValue(i26);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            slider_uiVar98.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.234
                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i26, boolean z5) {
                                    optionExpand.this.getSelectedText().setOuterShadow(option_toggleVar35.getState(), option_toggleVar34.getState(), slider_uiVar96.getBarValue(), slider_uiVar97.getBarValue(), i26, optionExpand.this.getSelectedText().getOuterShadowColor());
                                    option_labelVar113.setValue(i26);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStartTrackingTouch(this, discreteSeekBar);
                                }

                                @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
                                public /* synthetic */ void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
                                    DiscreteSeekBar.OnProgressChangeListener.CC.$default$onStopTrackingTouch(this, discreteSeekBar);
                                }
                            });
                            unifiedcolor_selector19.setOnColorChangeListener(new unifiedColor_selector.onColorChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.235
                                @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector.onColorChangeListener
                                public void colorChanged(int i26, int i27, GradientMaker.GradientFill gradientFill2) {
                                    slider_uiVar95.setBarValue(optionExpand.this.toPercent(Color.alpha(i27), 255));
                                    optionExpand.this.getSelectedText().setOuterShadowColor(i27);
                                }
                            });
                            linearLayout37.addView(unifiedcolor_selector19);
                            linearLayout37.addView(option_labelVar109);
                            linearLayout37.addView(slider_uiVar95);
                            linearLayout37.addView(option_labelVar110);
                            linearLayout37.addView(slider_uiVar96);
                            linearLayout37.addView(option_labelVar111);
                            linearLayout37.addView(option_toggleVar34);
                            linearLayout37.addView(option_labelVar112);
                            linearLayout37.addView(slider_uiVar97);
                            linearLayout37.addView(option_labelVar113);
                            linearLayout37.addView(slider_uiVar98);
                            optionexpand2.controlsLayout.addView(option_toggleVar35);
                            optionexpand2.controlsLayout.addView(linearLayout37, new LinearLayout.LayoutParams(-2, -2));
                            optionexpand2.cancelAction = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.236
                                @Override // java.lang.Runnable
                                public void run() {
                                    optionExpand.this.getSelectedText().setOuterShadow(outerShadowEnabled, outerGlowEnabled, outer_shadow_radius, outer_shadow_dx, outer_shadow_dy, outerShadowColor);
                                }
                            };
                        }
                    }
                }
            }
        }

    private int alphaPercentFromColor(int i) {
        return toPercent(Color.alpha(i), 255);
    }

    private ShapeComponent createDummyShape() {
        return new ShapeComponent(this.v.getContext(), ShapeComponent.SHAPE_TYPE_STICKER, new ImageSource(), 2.0f, 2.0f, "dummyS");
    }

    private TextComponent createDummyText() {
        return new TextComponent(this.v.getContext(), ViewCompat.MEASURED_STATE_MASK, "dummyT");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public ShapeComponent getSelectedShape() {
        MainActivity mainActivity = this.callback;
        if (mainActivity == null || mainActivity.textContain == null) {
            return null;
        }
        return this.callback.textContain.getCurrentShape();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public TextComponent getSelectedText() {
        MainActivity mainActivity = this.callback;
        if (mainActivity == null || mainActivity.textContain == null) {
            return null;
        }
        return this.callback.textContain.getCurrentText();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public textContainer getTextContainer() {
        return this.callback.textContain;
    }

    public static optionExpand newInstance(int i, History.ComponentType componentType, ArrayList<String> arrayList) {
        optionExpand optionexpand = new optionExpand();
        Bundle bundle = new Bundle(2);
        bundle.putInt("editFor", i);
        bundle.putSerializable("type", componentType);
        bundle.putStringArrayList("references", arrayList);
        optionexpand.setArguments(bundle);
        return optionexpand;
    }

    private void setLParamMargin(LinearLayout.LayoutParams layoutParams, int i) {
        setLParamMarginHor(layoutParams, i);
        setLParamMarginVer(layoutParams, i);
    }

    private void setLParamMarginHor(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.leftMargin = i;
        layoutParams.rightMargin = i;
    }

    private void setLParamMarginVer(LinearLayout.LayoutParams layoutParams, int i) {
        layoutParams.topMargin = i;
        layoutParams.bottomMargin = i;
    }

    public void DoBgImagesJob(presets_holder presets_holderVar, int i) {
        AsyncJob.doInBackground(new AnonymousClass2(this.v.getContext().getAssets(), presets_holderVar));
    }

    public void DoStickersJob(presets_holder presets_holderVar, int i, int i2) {
        this.currentStickersJob = i2;
        presets_holderVar.removeAll();
        presets_holderVar.startLoading();
        String str = "stickers";
        if (i2 != 1) {
            if (i2 == 2) {
                str = "emojis";
            } else if (appDefault.isPremium && i2 == 4) {
                str = "pro_stickers";
            }
        }
        AsyncJob.doInBackground(new AnonymousClass1(i2, this.v.getContext().getAssets(), str, presets_holderVar));
    }

    int colorToPercent(int i) {
        return (i * 100) / 255;
    }

    public void doCancelAction() {
        this.cancelAbility.performClick();
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    public ScrollView getScroller() {
        return (ScrollView) this.v.findViewById(R.id.scrollView);
    }

    public /* synthetic */ void lambda$addControlsForMessage$0$optionExpand(option_label option_labelVar, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        this.callback.bg_layout.setHue(i);
        option_labelVar.setValue(i);
    }

    public /* synthetic */ void lambda$addControlsForMessage$1$optionExpand(option_label option_labelVar, slider_ui slider_uiVar, BoundedShape.ShapeLabel shapeLabel) {
        this.callback.shapesCreatorTool.setShape(shapeLabel, false, true);
        option_labelVar.setVisibility(shapeLabel == BoundedShape.ShapeLabel.rect ? 0 : 8);
        slider_uiVar.setVisibility(option_labelVar.getVisibility());
        slider_uiVar.setBarValue(0);
    }

    public /* synthetic */ void lambda$addControlsForMessage$11$optionExpand(option_label option_labelVar, slider_ui slider_uiVar, slider_ui slider_uiVar2, slider_ui slider_uiVar3, slider_ui slider_uiVar4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        getSelectedShape().setEffects(slider_uiVar.getBarValue(), slider_uiVar2.getBarValue(), slider_uiVar3.getBarValue(), slider_uiVar4.getBarValue());
    }

    public /* synthetic */ void lambda$addControlsForMessage$12$optionExpand(option_label option_labelVar, slider_ui slider_uiVar, slider_ui slider_uiVar2, slider_ui slider_uiVar3, slider_ui slider_uiVar4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        getSelectedShape().setEffects(slider_uiVar.getBarValue(), slider_uiVar2.getBarValue(), slider_uiVar3.getBarValue(), slider_uiVar4.getBarValue());
    }

    public /* synthetic */ void lambda$addControlsForMessage$13$optionExpand(option_label option_labelVar, slider_ui slider_uiVar, slider_ui slider_uiVar2, slider_ui slider_uiVar3, slider_ui slider_uiVar4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        getSelectedShape().setEffects(slider_uiVar.getBarValue(), slider_uiVar2.getBarValue(), slider_uiVar3.getBarValue(), slider_uiVar4.getBarValue());
    }

    public /* synthetic */ void lambda$addControlsForMessage$14$optionExpand(option_label option_labelVar, slider_ui slider_uiVar, slider_ui slider_uiVar2, slider_ui slider_uiVar3, slider_ui slider_uiVar4, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        getSelectedShape().setEffects(slider_uiVar.getBarValue(), slider_uiVar2.getBarValue(), slider_uiVar3.getBarValue(), slider_uiVar4.getBarValue());
    }

    public /* synthetic */ void lambda$addControlsForMessage$15$optionExpand(int i, int i2, int i3, int i4) {
        getSelectedShape().setEffects(i, i2, i3, i4);
    }

    public /* synthetic */ void lambda$addControlsForMessage$16$optionExpand(option_label option_labelVar, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        getSelectedShape().setShapeOpacity(i);
    }

    public /* synthetic */ void lambda$addControlsForMessage$18$optionExpand(slider_ui slider_uiVar) {
        slider_uiVar.setBarValue((int) getSelectedText().getTextSize());
    }

    public /* synthetic */ void lambda$addControlsForMessage$19$optionExpand(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4) {
        getSelectedText().setPerspectivePoints(pointF, pointF2, pointF3, pointF4);
    }

    public /* synthetic */ void lambda$addControlsForMessage$2$optionExpand(option_label option_labelVar, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        this.callback.shapesCreatorTool.setBorderRadius(i);
    }

    public /* synthetic */ void lambda$addControlsForMessage$3$optionExpand(option_label option_labelVar, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        this.callback.shapesCreatorTool.setOpacity(i);
    }

    public /* synthetic */ void lambda$addControlsForMessage$4$optionExpand(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.callback.shapesCreatorTool.setFillColor(i2);
        } else if (i == unifiedColor_selector.TYPE_GRADIENT) {
            this.callback.shapesCreatorTool.setFillGradient(gradientFill);
        }
        this.callback.updateBackground();
    }

    public /* synthetic */ void lambda$addControlsForMessage$5$optionExpand(option_label option_labelVar, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        this.callback.shapesCreatorTool.setStroke_width(i);
    }

    public /* synthetic */ void lambda$addControlsForMessage$6$optionExpand(option_label option_labelVar, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        this.callback.shapesCreatorTool.setStroke_alpha(i);
    }

    public /* synthetic */ void lambda$addControlsForMessage$7$optionExpand(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.callback.shapesCreatorTool.setStroke_colorFill(i2);
        } else if (i == unifiedColor_selector.TYPE_GRADIENT) {
            this.callback.shapesCreatorTool.setStroke_gradientFill(gradientFill);
        }
        this.callback.updateBackground();
    }

    public /* synthetic */ void lambda$addControlsForMessage$8$optionExpand(option_label option_labelVar, DiscreteSeekBar discreteSeekBar, int i, boolean z) {
        option_labelVar.setValue(i);
        this.callback.shapesCreatorTool.setStroke_blur(i);
    }

    public /* synthetic */ void lambda$addControlsForMessage$9$optionExpand(int i) {
        Paint.Cap cap;
        ShapesCreator shapesCreator = this.callback.shapesCreatorTool;
        if (i == 2) {
            cap = Paint.Cap.SQUARE;
        } else {
            cap = i == 1 ? Paint.Cap.BUTT : Paint.Cap.ROUND;
        }
        shapesCreator.setStrokeCap(cap);
    }

    @Override // android.support.v4.app.Fragment
    public void onAttach(Context context) {
        Activity activity = context instanceof Activity ? (Activity) context : null;
        if (activity != null) {
            this.callback = MainActivity.class.isAssignableFrom(activity.getClass()) ? (MainActivity) activity : null;
        }
        super.onAttach(context);
    }

    @Override // android.support.v4.app.Fragment
    public View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        ArrayList<String> arrayList;
        this.v = layoutInflater.inflate(R.layout.fragment_option_expand, viewGroup, false);
        this.newShapeSize = dpToPixels(60);
        this.controlsLayout = (LinearLayout) this.v.findViewById(R.id.controls_layout);
        this.cancelAbility = (ImageButton) this.v.findViewById(R.id.option_edit_cancel);
        this.resetAbility = (ImageButton) this.v.findViewById(R.id.option_edit_reset);
        this.doneAbility = (ImageButton) this.v.findViewById(R.id.option_edit_done);
        int i = getArguments().getInt("editFor");
        this.cancelButtonListener = new AnonymousClass3(i);
        this.doneButtonListener = new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.controls.optionExpand.4
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                if (optionExpand.this.positiveAction != null) {
                    optionExpand.this.positiveAction.run();
                }
                if (optionExpand.this.callback != null) {
                    optionExpand.this.callback.doneEditing();
                }
            }
        };
        this.doneAbility.setOnClickListener(this.doneButtonListener);
        this.cancelAbility.setOnClickListener(this.cancelButtonListener);
        History.ComponentType componentType = (History.ComponentType) getArguments().getSerializable("type");
        this.references = getArguments().getStringArrayList("references");
        if (i >= 0 || i == -16 || i == -83) {
            if (componentType == History.ComponentType.shape) {
                ShapeComponent selectedShape = getSelectedShape();
                if (selectedShape != null && this.callback != null && this.callback.history != null) {
                    try {
                        this.callback.history.addAction(selectedShape.saveToBundle(), HistoryType.shape_action, selectedShape.reference);
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
            } else if (componentType == History.ComponentType.text) {
                TextComponent selectedText = getSelectedText();
                if (selectedText != null && this.callback != null && this.callback.history != null) {
                    try {
                        this.callback.history.addAction(selectedText.saveToBundle(), HistoryType.text_action, selectedText.reference);
                    } catch (Exception e2) {
                        e2.printStackTrace();
                    }
                }
            } else if (componentType == History.ComponentType.multiple && (arrayList = this.references) != null && arrayList.size() > 0) {
                try {
                    this.callback.saveStatesForReferences(this.references);
                } catch (Exception e3) {
                    e3.printStackTrace();
                }
            }
        }
        addControlsForMessage(i);
        return this.v;
    }

    @Override // android.support.v4.app.Fragment
    public void onDestroyView() {
        super.onDestroyView();
        this.cancelled = true;
        MainActivity mainActivity = (MainActivity) getActivity();
        if (mainActivity != null) {
            mainActivity.doneEditingFromDestroyView();
        }
        this.v = null;
    }

    @Override // android.support.v4.app.Fragment
    public void onDetach() {
        super.onDetach();
    }

    int percentToColor(int i) {
        return (i * 255) / 100;
    }

    void setResetAbility(View.OnClickListener onClickListener) {
        this.resetAbility.setVisibility(0);
        this.resetAbility.setOnClickListener(onClickListener);
    }

    public int toNum(int i, int i2) {
        return (int) ((i * i2) / 100.0f);
    }

    public int toPercent(int i, int i2) {
        return (int) ((i / i2) * 100.0f);
    }
}
