package com.imaginstudio.imagetools.pixellab;

import android.animation.Animator;
import android.app.AlertDialog;
import android.app.ProgressDialog;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ComponentCallbacks2;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.media.MediaScannerConnection;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.Handler;
import android.os.Parcel;
import android.provider.Settings;
import android.support.v4.app.Fragment;
import android.support.v4.app.FragmentManager;
import android.support.v4.app.FragmentTransaction;
import android.support.v4.content.ContextCompat;
import android.support.v4.content.FileProvider;
import android.support.v4.view.GravityCompat;
import android.support.v4.view.ViewCompat;
import android.support.v7.app.AppCompatActivity;
import android.text.Html;
import android.util.DisplayMetrics;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import com.imaginstudio.imagetools.pixellab.segmentation.SelectSubjectController;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.PopupWindow;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.arasthel.asyncjob.AsyncJob;
import com.gun0912.tedpermission.PermissionListener;
import com.gun0912.tedpermission.TedPermission;
import com.imaginstudio.imagetools.pixellab.Image.BackgroundImageHolder;
import com.imaginstudio.imagetools.pixellab.Image.CropInfo;
import com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog;
import com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.ImageInfo.displayInfo;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BezierPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BmpPathMasks;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ColorPickerTool;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanel;
import com.imaginstudio.imagetools.pixellab.ShapeObject.PerspectiveTool;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapesCreator;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.controls.ControlsHolder;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.controls.optionExpand;
import com.imaginstudio.imagetools.pixellab.controls.widgets.CustomTextMenu;
import com.imaginstudio.imagetools.pixellab.controls.widgets.EraseBitmapDialog;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui;
import com.imaginstudio.imagetools.pixellab.effects.noise_bg;
import com.imaginstudio.imagetools.pixellab.effects.stripes_bg;
import com.imaginstudio.imagetools.pixellab.effects.vignette_fg;
import com.imaginstudio.imagetools.pixellab.font.fontDialogFragment;
import com.imaginstudio.imagetools.pixellab.layers.LayersHolder;
import com.imaginstudio.imagetools.pixellab.undo.History;
import com.imaginstudio.imagetools.pixellab.undo.HistoryType;
import com.imaginstudio.imagetools.pixellab.undo.UndoOperation;
import java.io.BufferedInputStream;
import java.io.BufferedOutputStream;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FileWriter;
import java.io.FilenameFilter;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.lang.ref.WeakReference;
import java.text.DateFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Date;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public class MainActivity extends AppCompatActivity implements LayersHolder.OnButtonsListener, History.OnHistoryListener, textContainer.OnSelectionChangedListener, GridPanel.OnGridUpdated {
    private static final String BASE64_PUBLIC_KEY = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhhFt48jv897bNBrpZNrTWyO28s4XGWL+DRoKlpd7CfUu4r228P6d5RR8tyoU0PJqil2PjJS+5Sic/NOqFrfY2kby9D4gsKPxotNSQLVt1HVUQuMY1dfpbU3vUVwMsVHKmAJ+0tSDg0KBkEihD+kFoAC1iWhF0HMSWZXvJJhNuSCzuy6BzwnJNvTJPOqebSWqfTjGHCujxEncj2xazL5vYmlUllYzWKEDffuXeJtu9gT51QpM4QQuI1eW0KN5pmh0cXzlomb691Myue08XUCvmZ6qsbyMSK6HJoVpVUxXKFwpcCIXSYSEfkwioGTrMlysXavTu/3Xft2+hfcwkT5qYQIDAQAB";
    public static final int BROWSE_QUOTES = 12;
    private static final String EXITED_BY_USER = "exitedByUser";
    public static final int GET_IMAGE_BG_GALLERY = 13;
    public static final int GET_IMAGE_SHAPE_TEXTURE_GALLERY = 45;
    public static final int GET_IMAGE_TEXT_TEXTURE_GALLERY = 19;
    public static final int GET_IMPORT_SHAPE_GALLERY = 20;
    public static final int GET_IMPORT_SHAPE_GALLERY_EDIT = 21;
    public static final String PERSISTED_STATE = "persistedState";
    static final int REQUEST_IMAGE_CAPTURE = 16;
    private static final byte[] SALT = "vzK=L1M+{A[!AxH-Lt]0A_,BaJ}>tW>@oHOB`.^3EAG6_gr+ao?y;nQuIssh?-E".getBytes();
    private static final String USER_IN_EU = "1X1EQoF";
    private static final String USER_PREMIUM = "Ax3Rf3";
    public static displayInfo helperClass;
    public ArrowPanel arrowPanel;
    private Handler autoSaveHandler;
    public BezierPanel bezierPanel;
    public BackgroundImageHolder bg_layout;
    public ColorPickerTool colorPickerTool;
    LinearLayout content;
    public DrawingPanel drawingPanel;
    private ControlsHolder fragmentTools;
    public GridPanel gridPanel;
    ImageButton layersHandle;
    LayersHolder layersHolder;
    LinearLayout layersLayout;
    private Context mContext;
    File mCurrentPhotoFile;
    private boolean minimizedLayersForAction;
    public PerspectiveTool perspectiveTool;
    View previewContainer;
    RelativeLayout previewPanel;
    public noise_bg quoteEffect;
    Resources rsc;
    public ShapesCreator shapesCreatorTool;
    public stripes_bg stripesEffect;
    public textContainer textContain;
    TinyDB tinydb;
    public vignette_fg vignetteEffect;
    FrameLayout workingArea;
    public ZoomButton zoomButton;
    public ZoomWidget zoomWidget;
    public SelectSubjectController selectSubjectController;
    public History history = new History(this);
    View toolsPanel = null;
    View topBar = null;
    View exitFScreen = null;
    public CurrImage usedImage = null;
    int displayWidth = 0;
    int displayHeight = 0;
    private List<WeakReference<Fragment>> mFragments = new ArrayList();
    Bundle instanceState = null;
    boolean loadedContent = false;
    private View.OnTouchListener layerHandleListener = new View.OnTouchListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.1
        float dX;
        float minX = -10.0f;
        float previousX;

        @Override // android.view.View.OnTouchListener
        public boolean onTouch(View view, MotionEvent motionEvent) {
            float rawX = motionEvent.getRawX();
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.previousX = rawX;
                this.dX = 0.0f;
                this.minX = (MainActivity.this.layersLayoutWidth - MainActivity.this.layersHandle.getWidth()) * (-1.0f);
                return true;
            }
            if (actionMasked != 2) {
                return true;
            }
            this.dX = rawX - this.previousX;
            this.previousX = rawX;
            MainActivity.this.layersLayout.setX(Math.max(this.minX, Math.min(0.0f, MainActivity.this.layersLayout.getX() + this.dX)));
            if (MainActivity.this.layersLayout.getAlpha() == 1.0f || !MainActivity.this.minimizedLayersForAction) {
                return true;
            }
            MainActivity.this.layersLayout.setAlpha(1.0f);
            return true;
        }
    };
    private float layersLayoutWidth = 10.0f;
    private boolean exitedByUser = true;
    private String currentProjectDir = null;
    private int currentAction = 1000;
    private boolean isDoneEditing = false;
    private long autoSaveInterval = 25000;
    Runnable autoSaveRunnable = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.15
        @Override // java.lang.Runnable
        public void run() {
            int i = 1;
            try {
                try {
                    if (MainActivity.this.history.hasHistory() && MainActivity.this.history.shouldAutoSave()) {
                        AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.15.1
                            @Override // com.arasthel.asyncjob.AsyncJob.OnBackgroundJob
                            public void doOnBackground() {
                                try {
                                    MainActivity.this.autoSave();
                                    MainActivity.this.history.autoSaveDone();
                                } catch (Exception e) {
                                    e.printStackTrace();
                                }
                            }
                        });
                        i = 2;
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                Handler handler = MainActivity.this.autoSaveHandler;
                Runnable runnable = MainActivity.this.autoSaveRunnable;
                long j = MainActivity.this.autoSaveInterval * ((long) i);
            } finally {
                MainActivity.this.autoSaveHandler.postDelayed(MainActivity.this.autoSaveRunnable, MainActivity.this.autoSaveInterval * ((long) 1));
            }
        }
    };
    boolean openedQuotes = false;
    PopupWindow quickTextMenu = null;
    PopupWindow quickShapeMenu = null;
    PopupWindow quickMultipleMenu = null;
    PopupWindow textStylesMenu = null;
    CustomTextMenu mainMenu = null;
    CustomTextMenu addNewMenu = null;
    CustomTextMenu saveMenu = null;
    boolean isFullscreen = false;
    boolean hiddenNonModal = false;

    /* JADX INFO: renamed from: com.imaginstudio.imagetools.pixellab.MainActivity$30, reason: invalid class name */
    class AnonymousClass30 implements DialogInterface.OnClickListener {
        final /* synthetic */ TextComponent val$text;

        AnonymousClass30(TextComponent textComponent) {
            this.val$text = textComponent;
        }

        @Override // android.content.DialogInterface.OnClickListener
        public void onClick(DialogInterface dialogInterface, int i) {
            String string = Long.toString(System.currentTimeMillis() / 1000);
            final File file = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/textstyles/" + string);
            final File file2 = new File(file, "data.plab");
            new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/textstyles/" + string + "/res");
            file2.delete();
            final Bundle bundleSaveToBundle = this.val$text.saveToBundle();
            final ProgressDialog progressDialog = new ProgressDialog(MainActivity.this);
            progressDialog.setMessage(MainActivity.this.getString(R.string.pending_saving));
            progressDialog.show();
            AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.30.1
                @Override // com.arasthel.asyncjob.AsyncJob.OnBackgroundJob
                public void doOnBackground() {
                    boolean zTmp;
                    try {
                        MainActivity.this.doOpOnBundleRes(bundleSaveToBundle, file.getAbsolutePath(), ResOp.persist);
                        file.mkdirs();
                        commonFuncs.putNoMediaHere(new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/textstyles"));
                        JSONObject jSONObjectConvertToJSON = BundleJSONConverter.convertToJSON(bundleSaveToBundle);
                        if (jSONObjectConvertToJSON != null) {
                            String string2 = jSONObjectConvertToJSON.toString();
                            BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file2));
                            bufferedWriter.write(string2);
                            bufferedWriter.close();
                        }
                        zTmp = true;
                    } catch (Exception unused) {
                        zTmp = false;
                    }
                    final boolean z = zTmp;
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.30.1.1
                        @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                        public void doInUIThread() {
                            try {
                                TextComponent.renderPreview(AnonymousClass30.this.val$text.saveToBundle(), MainActivity.this, commonFuncs.dpToPxInt(25)).compress(Bitmap.CompressFormat.PNG, 100, new FileOutputStream(new File(file, "thumb")));
                            } catch (Exception e) {
                                e.printStackTrace();
                            }
                        }
                    });
                    if (!z) {
                        MainActivity.deleteDir(file);
                    }
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.30.1.2
                        @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                        public void doInUIThread() {
                            if (MainActivity.this.getApplicationContext() != null) {
                                if (z) {
                                    MainActivity.this.msg(R.string.info_saving_done);
                                } else {
                                    MainActivity.this.msg(R.string.error_saving);
                                }
                                if (progressDialog == null || !progressDialog.isShowing()) {
                                    return;
                                }
                                try {
                                    progressDialog.dismiss();
                                } catch (Exception unused2) {
                                }
                            }
                        }
                    });
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.imaginstudio.imagetools.pixellab.MainActivity$54, reason: invalid class name */
    class AnonymousClass54 implements AsyncJob.OnBackgroundJob {
        final /* synthetic */ Bundle val$bundleSave;
        final /* synthetic */ String val$chosenName;
        final /* synthetic */ ProgressDialog val$pr;
        final /* synthetic */ File val$whereToSavePresetDir;

        AnonymousClass54(Bundle bundle, String str, File file, ProgressDialog progressDialog) {
            this.val$bundleSave = bundle;
            this.val$chosenName = str;
            this.val$whereToSavePresetDir = file;
            this.val$pr = progressDialog;
        }

        @Override // com.arasthel.asyncjob.AsyncJob.OnBackgroundJob
        public void doOnBackground() {
            boolean zTmp;
            try {
                MainActivity.this.saveJson(this.val$bundleSave, this.val$chosenName);
                zTmp = true;
            } catch (Exception unused) {
                zTmp = false;
            }
            final boolean z = zTmp;
            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.54.1
                @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                public void doInUIThread() {
                    MainActivity.this.textContain.invalidate();
                    try {
                        MainActivity.this.saveAPreview().compress(Bitmap.CompressFormat.JPEG, 100, new FileOutputStream(new File(new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets/" + AnonymousClass54.this.val$chosenName), "thumb")));
                    } catch (FileNotFoundException e) {
                        e.printStackTrace();
                    }
                }
            });
            if (!z) {
                MainActivity.deleteDir(this.val$whereToSavePresetDir);
            }
            AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.54.2
                @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                public void doInUIThread() {
                    if (MainActivity.this.getApplicationContext() != null) {
                        if (z) {
                            Toast.makeText(MainActivity.this.getApplicationContext(), MainActivity.this.getString(R.string.info_saving_done), 0).show();
                        } else {
                            Toast.makeText(MainActivity.this.getApplicationContext(), MainActivity.this.getString(R.string.error_saving), 0).show();
                        }
                        MainActivity.this.presetsChanged();
                        MainActivity.this.workingArea.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.54.2.1
                            @Override // java.lang.Runnable
                            public void run() {
                                MainActivity.this.textContain.redrawAll();
                            }
                        });
                        if (AnonymousClass54.this.val$pr != null && AnonymousClass54.this.val$pr.isShowing()) {
                            try {
                                AnonymousClass54.this.val$pr.dismiss();
                            } catch (Exception unused2) {
                            }
                        }
                        MainActivity.this.showInterstitial();
                    }
                }
            });
        }
    }

    /* JADX INFO: renamed from: com.imaginstudio.imagetools.pixellab.MainActivity$71, reason: invalid class name */
    class AnonymousClass71 implements Runnable {
        AnonymousClass71() {
        }

        @Override // java.lang.Runnable
        public void run() {
            if (MainActivity.this.isNetworkAvailable()) {
                MainActivity mainActivity = MainActivity.this;
                new ContactDialog(mainActivity, mainActivity.getDeviceName()).show();
            } else {
                MainActivity mainActivity2 = MainActivity.this;
                mainActivity2.msg(mainActivity2.getString(R.string.error_no_internet));
            }
        }
    }

    enum ResOp {
        persist,
        fixAbsolute
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void aboutDialog() {
        View viewInflate = getLayoutInflater().inflate(R.layout.about_dialog, (ViewGroup) null);
        ((TextView) viewInflate.findViewById(R.id.textView13)).setVisibility(8);
        ((TextView) viewInflate.findViewById(R.id.textView14)).setVisibility(8);
        ((TextView) viewInflate.findViewById(R.id.textView16)).setText("Mod By Muhaz Mogar");
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setView(viewInflate);
        builder.setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null);
        TextView textView = (TextView) viewInflate.findViewById(R.id.CreditText);
        textView.setPadding(dpToPixels(5), dpToPixels(5), dpToPixels(5), 0);
        StringBuilder sb = new StringBuilder();
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(getAssets().open("misc/credit"), "UTF-8"));
            while (true) {
                String line = bufferedReader.readLine();
                if (line == null) {
                    break;
                } else {
                    sb.append(line);
                }
            }
            bufferedReader.close();
        } catch (IOException e) {
            e.printStackTrace();
        }
        String string = sb.toString();
        if (!string.isEmpty()) {
            textView.setText(Html.fromHtml(string));
            textView.setVisibility(0);
        }
        builder.show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyBlankPreset() {
        loadPresetFromAsset("presets/z.blank");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void applyDefaultPreset() {
        loadPresetFromAsset("presets/1.default");
        if (!this.exitedByUser) {
            final String str = Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/autosave";
            final String[] availableAutosaves = getAvailableAutosaves();
            if (availableAutosaves != null && availableAutosaves.length > 0) {
                AlertDialog.Builder builder = new AlertDialog.Builder(this);
                builder.setTitle(getString(R.string.confirm_operation));
                builder.setMessage(R.string.recover_autosave_prompt);
                builder.setNegativeButton(android.R.string.no, (DialogInterface.OnClickListener) null);
                builder.setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.17
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                        try {
                            MainActivity.this.loadPresetFromFile(str + File.separator + availableAutosaves[0], false);
                        } catch (Exception unused) {
                        }
                    }
                });
                builder.show();
            }
        }
    }

    private String arrayToStr(String[] strArr) {
        StringBuilder sb = new StringBuilder();
        int i = 0;
        while (i < strArr.length) {
            StringBuilder sb2 = new StringBuilder();
            sb2.append(strArr[i]);
            sb2.append(i < strArr.length + (-1) ? "-" : "");
            sb.append(sb2.toString());
            i++;
        }
        return sb.toString();
    }

    private void askPositionGrid() {
        LinearLayout linearLayout = new LinearLayout(getApplicationContext());
        linearLayout.setBackgroundResource(R.drawable.rounded_gray_bg);
        linearLayout.setOrientation(1);
        linearLayout.setGravity(GravityCompat.START);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -2);
        int iDpToPixels = dpToPixels(5);
        layoutParams.topMargin = iDpToPixels;
        layoutParams.bottomMargin = iDpToPixels;
        int iDpToPixels2 = dpToPixels(16);
        layoutParams.rightMargin = iDpToPixels2;
        layoutParams.leftMargin = iDpToPixels2;
        int currentMarkerPosition = (int) (this.gridPanel.getCurrentMarkerPosition() * 100.0f);
        final option_label option_labelVar = new option_label(getApplicationContext(), getString(R.string.controls_position), true, currentMarkerPosition, 2);
        final slider_ui slider_uiVar = new slider_ui(getApplicationContext(), 0, 100, currentMarkerPosition);
        option_labelVar.setPadding(0, dpToPixels(10), 0, 0);
        linearLayout.addView(option_labelVar, layoutParams);
        linearLayout.addView(slider_uiVar, layoutParams);
        slider_uiVar.setNotifyValueChange(new DiscreteSeekBar.OnProgressChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.43
            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z) {
                option_labelVar.setValue(i);
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar.OnProgressChangeListener
            public void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar) {
            }
        });
        new AlertDialog.Builder(this).setView(linearLayout).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.44
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.gridPanel.setCurrentMarkerPosition(slider_uiVar.getBarValue() / 100.0f);
            }
        }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
    }

    private void askResetGrid() {
        final LinearLayout linearLayout = (LinearLayout) LayoutInflater.from(getApplicationContext()).inflate(R.layout.grid_reset, (ViewGroup) null);
        new AlertDialog.Builder(this).setView(linearLayout).setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.42
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.gridPanel.startNewFromDialog(((EditText) linearLayout.findViewById(R.id.guide_new_h)).getText().toString(), ((EditText) linearLayout.findViewById(R.id.guide_new_v)).getText().toString());
            }
        }).setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void autoSave() {
        String string = Long.toString(System.currentTimeMillis() / 1000);
        File file = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/autosave");
        File file2 = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/autosave/" + string);
        String[] list = file.list(new FilenameFilter() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.14
            @Override // java.io.FilenameFilter
            public boolean accept(File file3, String str) {
                return file3.isDirectory() && !str.equals(".nomedia");
            }
        });
        boolean z = false;
        int length = list != null ? list.length - 10 : 0;
        if (length > 0) {
            Arrays.sort(list);
            for (int i = 0; i < length; i++) {
                deleteDir(new File(file, list[i]));
            }
        }
        File file3 = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/autosave/" + string + "/data.plab");
        try {
            Bundle bundle = new Bundle();
            putStateInBundle(bundle);
            putUiStateInBundle(bundle);
            file2.mkdirs();
            commonFuncs.putNoMediaHere(new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/autosave"));
            JSONObject jSONObjectConvertToJSON = BundleJSONConverter.convertToJSON(bundle);
            if (jSONObjectConvertToJSON != null) {
                String string2 = jSONObjectConvertToJSON.toString();
                BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file3));
                bufferedWriter.write(string2);
                bufferedWriter.close();
            }
            z = true;
        } catch (Exception unused) {
        }
        if (z) {
            commonFuncs.putEmptyFileHere(file2, "valid");
        } else {
            deleteDir(file2);
        }
    }

    private String capitalize(String str) {
        if (str != null && str.length() != 0) {
            char cCharAt = str.charAt(0);
            if (Character.isUpperCase(cCharAt)) {
                return str;
            }
            return Character.toUpperCase(cCharAt) + str.substring(1);
        }
        return "";
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void clearHistory() {
        if (this.history.clearHistory() > 20) {
            showInterstitial();
        }
    }

    private File createImageFile() throws IOException {
        File file = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), "CAMERA_" + new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date()) + ".jpg");
        this.mCurrentPhotoFile = file;
        return file;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void deleteCurrObject() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getString(R.string.operation_confirmation));
        builder.setMessage(getString(R.string.confirmation_delete));
        builder.setPositiveButton(getApplicationContext().getString(android.R.string.yes), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.19
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.removeObject();
            }
        });
        builder.setNegativeButton(getApplicationContext().getString(android.R.string.no), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    public static boolean deleteDir(File file) {
        if (file != null && file.exists() && file.isDirectory()) {
            for (String str : file.list()) {
                if (!deleteDir(new File(file, str))) {
                    return false;
                }
            }
        }
        if (file != null) {
            return file.delete();
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dismissExportDialog(export_image_dialog export_image_dialogVar) {
        if (export_image_dialogVar == null || !export_image_dialogVar.isShowing()) {
            return;
        }
        try {
            export_image_dialogVar.dismiss();
        } catch (Exception unused) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void dismissProgressDialog(ProgressDialog progressDialog) {
        if (progressDialog != null) {
            try {
                progressDialog.dismiss();
            } catch (Exception unused) {
            }
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void doneLoadingContent() {
        this.instanceState = null;
        this.loadedContent = true;
        this.tinydb.putBoolean(EXITED_BY_USER, false);
    }

    private boolean doneSomething() {
        return this.history.hasHistory();
    }

    private void expandOptionFor(int i, History.ComponentType componentType, ArrayList<String> arrayList) {
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        if (((optionExpand) supportFragmentManager.findFragmentByTag("option_expand")) != null) {
            doneEditing();
        }
        if (supportFragmentManager.isStateSaved()) {
            return;
        }
        FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.setCustomAnimations(R.anim.enter, R.anim.exit, R.anim.popenter, R.anim.popexit);
        ControlsHolder controlsHolder = (ControlsHolder) supportFragmentManager.findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            fragmentTransactionBeginTransaction.hide(controlsHolder);
        }
        optionExpand optionexpandNewInstance = optionExpand.newInstance(i, componentType, arrayList);
        this.mFragments.add(new WeakReference<>(optionexpandNewInstance));
        fragmentTransactionBeginTransaction.add(R.id.toolsPanel, optionexpandNewInstance, "option_expand");
        fragmentTransactionBeginTransaction.addToBackStack(null);
        try {
            fragmentTransactionBeginTransaction.commitAllowingStateLoss();
        } catch (Exception e) {
            e.printStackTrace();
        }
        minimizeLayers();
    }

    private String getDate(long j) {
        return DateFormat.getDateTimeInstance(2, 2, Locale.getDefault()).format(new Date(j));
    }

    private Bundle getState(Bundle bundle) {
        String string;
        if (bundle != null && (string = bundle.getString(PERSISTED_STATE)) != null) {
            Bundle bundle2 = null;
            try {
                Parcel parcelObtain = Parcel.obtain();
                FileInputStream fileInputStreamOpenFileInput = openFileInput(string);
                ByteArrayOutputStream baos = new ByteArrayOutputStream();
                byte[] chunk = new byte[8192];
                int read;
                while ((read = fileInputStreamOpenFileInput.read(chunk)) != -1) {
                    baos.write(chunk, 0, read);
                }
                fileInputStreamOpenFileInput.close();
                byte[] bArr = baos.toByteArray();
                parcelObtain.unmarshall(bArr, 0, bArr.length);
                parcelObtain.setDataPosition(0);
                bundle2 = parcelObtain.readBundle();
                parcelObtain.recycle();
                Log.d("PixelLabState", "getState: converted " + string + " to bundle");
                return bundle2;
            } catch (Exception e) {
                e.printStackTrace();
                Log.d("PixelLabState", "getState: file " + string + " not found, returning null bundle");
                return bundle2;
            }
        }
        Log.d("PixelLabState", "getState: no previous state");
        return bundle;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void handleImageReceiveFromOtherApp(Intent intent, String str) {
        Uri data;
        if ("android.intent.action.EDIT".equals(str) || "android.intent.action.VIEW".equals(str)) {
            data = intent.getData();
        } else {
            data = "android.intent.action.SEND".equals(str) ? (Uri) intent.getParcelableExtra("android.intent.extra.STREAM") : null;
        }
        try {
            final String strSaveUriToFile = saveUriToFile(data);
            ImageSource imageSource = new ImageSource();
            imageSource.setLocalFilePath(strSaveUriToFile);
            ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, imageSource, null, 0, false, false, false, false, true);
            if (this.usedImage.forcedDims) {
                imageCropperDialog.setAspectAndLock(this.usedImage.getWidth(), this.usedImage.getHeight());
            }
            imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.16
                @Override // com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.OnCropEventListener
                public void cropDone(RectF rectF, int i, boolean z, boolean z2, boolean z3, int[] iArr) {
                    MainActivity.this.usedImage.setFlipH(z2);
                    MainActivity.this.usedImage.setFlipV(z3);
                    MainActivity.this.usedImage.setCircular(z);
                    MainActivity.this.usedImage.setAsBitmap(MainActivity.this.getApplicationContext(), strSaveUriToFile, rectF, i);
                    if (iArr != null) {
                        MainActivity.this.usedImage.setForcedDims(iArr[0], iArr[1], true, MainActivity.this.getApplicationContext());
                    }
                    MainActivity.this.updateBackground(true);
                }
            });
            imageCropperDialog.show();
        } catch (Throwable th) {
            Toast.makeText(getApplicationContext(), getString(R.string.error_load_image), 0).show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isNetworkAvailable() {
        NetworkInfo activeNetworkInfo = ((ConnectivityManager) getSystemService("connectivity")).getActiveNetworkInfo();
        return activeNetworkInfo != null && activeNetworkInfo.isConnected();
    }

    private void print(String str) {
        Toast.makeText(getApplicationContext(), str, 0).show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void promptSaveProject() {
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        View viewInflate = getLayoutInflater().inflate(R.layout.preset_name_prompt, (ViewGroup) null);
        final AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView) viewInflate.findViewById(R.id.nameField);
        String[] list = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets/").list(new FilenameFilter() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.28
            @Override // java.io.FilenameFilter
            public boolean accept(File file, String str) {
                return !str.equals(".nomedia");
            }
        });
        if (list != null && list.length > 0) {
            autoCompleteTextView.setAdapter(new ArrayAdapter(this, android.R.layout.simple_list_item_1, list));
        }
        builder.setView(viewInflate);
        builder.setPositiveButton(getString(android.R.string.ok), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.29
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                String string = autoCompleteTextView.getText().toString();
                if (!string.isEmpty() && !string.equals("autosave")) {
                    MainActivity.this.saveCurrentAsPreset(string);
                } else {
                    MainActivity mainActivity = MainActivity.this;
                    Toast.makeText(mainActivity, mainActivity.getString(R.string.invalid_name), 0).show();
                }
            }
        });
        builder.setNegativeButton(getString(android.R.string.cancel), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    private void putUiStateInBundle(Bundle bundle) {
        bundle.putInt(appStateConstants.BG_TYPE, this.usedImage.getType());
        bundle.putInt(appStateConstants.BG_WIDTH, this.usedImage.getWidth());
        bundle.putInt(appStateConstants.BG_HEIGHT, this.usedImage.getHeight());
        bundle.putInt(appStateConstants.BG_COLOR, this.usedImage.getCurrColor());
        bundle.putInt(appStateConstants.BG_ACTUAL_WIDTH, this.usedImage.getActualWidth());
        bundle.putInt(appStateConstants.BG_ACTUAL_HEIGHT, this.usedImage.getActualHeight());
        bundle.putBoolean(appStateConstants.BG_PHOTO_FORCED_DIM, this.usedImage.forcedDims);
        bundle.putBundle(appStateConstants.BG_PHOTO_CROP, CropInfo.makeBundle(this.usedImage.getBitmapPortion(), this.usedImage.getRotation(), this.usedImage.isCircular(), this.usedImage.isFlipH(), this.usedImage.isFlipV()));
        bundle.putBundle(appStateConstants.BG_PHOTO_SRC, this.usedImage.getImageSource().toBundle());
        bundle.putBoolean(appStateConstants.BG_PHOTO_V2, true);
        bundle.putString(appStateConstants.BG_GRADIENT_V2, this.usedImage.getCurrGradient().convertToStringV2());
        bundle.putInt(appStateConstants.BG_ROTATION, this.usedImage.getRotation());
        bundle.putBoolean(appStateConstants.EFFECT_VIGNETTE_ENABLED, this.vignetteEffect.getVisibility() == 0);
        bundle.putInt(appStateConstants.EFFECT_VIGNETTE_COLOR, this.vignetteEffect.getVignetteColor());
        bundle.putInt(appStateConstants.EFFECT_VIGNETTE_ALPHA, this.vignetteEffect.getVignetteColorAlpha());
        bundle.putBoolean(appStateConstants.EFFECT_NOISE_ENABLED, this.quoteEffect.getVisibility() == 0);
        bundle.putInt(appStateConstants.EFFECT_NOISE_VAL2, this.quoteEffect.getNumberToRepeat());
        bundle.putInt(appStateConstants.EFFECT_NOISE_ALPHA, this.quoteEffect.getEffectAlpha());
        bundle.putBoolean(appStateConstants.EFFECT_STRIPES_ENABLED, this.stripesEffect.getVisibility() == 0);
        bundle.putInt(appStateConstants.EFFECT_STRIPES_ALPHA, this.stripesEffect.getEffectAlpha());
        bundle.putInt(appStateConstants.EFFECT_STRIPES_VAL2, this.stripesEffect.getNumberToRepeat());
        bundle.putInt(appStateConstants.EFFECT_BRIGHTNESS_VAL, this.bg_layout.getBrightness());
        bundle.putInt(appStateConstants.EFFECT_CONTRAST_VAL, this.bg_layout.getContrast());
        bundle.putInt(appStateConstants.EFFECT_HUE_VAL, this.bg_layout.getHue());
        bundle.putInt(appStateConstants.EFFECT_SATURATION_VAL, this.bg_layout.getSaturation());
        ControlsHolder controlsHolder = (ControlsHolder) getSupportFragmentManager().findFragmentByTag("fragment_tools");
        bundle.putInt("currTab", controlsHolder != null ? controlsHolder.getTab() : 0);
    }

    private void recycleFragments() {
        FragmentTransaction fragmentTransactionBeginTransaction = getSupportFragmentManager().beginTransaction();
        Iterator<WeakReference<Fragment>> it = this.mFragments.iterator();
        while (it.hasNext()) {
            Fragment fragment = it.next().get();
            if (fragment != null) {
                fragmentTransactionBeginTransaction.remove(fragment);
            }
        }
        try {
            fragmentTransactionBeginTransaction.commitAllowingStateLoss();
        } catch (Exception unused) {
        }
        this.mFragments.clear();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void removeObject() {
        this.textContain.removeCurrentObject();
    }

    private void requestNewInterstitial() {
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void saveCurrentAsPresetOverwrite(String str) {
        File file = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets/" + str);
        new File(file, "data.plab").delete();
        Bundle bundle = new Bundle();
        putStateInBundle(bundle);
        putUiStateInBundle(bundle);
        ProgressDialog progressDialog = new ProgressDialog(this);
        progressDialog.setMessage(getString(R.string.pending_saving));
        progressDialog.show();
        AsyncJob.doInBackground(new AnonymousClass54(bundle, str, file, progressDialog));
    }

    private void saveState(Bundle bundle, Bundle bundle2) {
        if (bundle == bundle2) {
            Log.d("PixelLabState", "saveState: saving state as is");
            return;
        }
        String randomString = commonFuncs.getRandomString(6);
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeBundle(bundle);
        boolean saved = false;
        try {
            FileOutputStream fileOutputStreamOpenFileOutput = openFileOutput(randomString, 0);
            fileOutputStreamOpenFileOutput.write(parcelObtain.marshall());
            fileOutputStreamOpenFileOutput.flush();
            fileOutputStreamOpenFileOutput.close();
            saved = true;
        } catch (Exception e) {
            e.printStackTrace();
        }
        parcelObtain.recycle();
        if (saved) {
            for (String str : fileList()) {
                if (randomString.equals(str) || "select_subject".equals(str) || new File(getFilesDir(), str).isDirectory()) {
                    continue;
                }
                deleteFile(str);
            }
            bundle2.putString(PERSISTED_STATE, randomString);
            Log.d("PixelLabState", "saveState: saved state as " + randomString);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setProgressMessage(ProgressDialog progressDialog, String str) {
        if (progressDialog != null) {
            try {
                progressDialog.setMessage(str);
            } catch (Exception unused) {
            }
        }
    }

    private void showCropForCurrentShape() {
        if (this.textContain.curr_id_shape != -1) {
            final int i = this.textContain.curr_id_shape;
            ShapeComponent shapeComponent = this.textContain.shapes.get(Integer.valueOf(i));
            ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, shapeComponent.getImageSource(), shapeComponent.getBitmapPortion(true), shapeComponent.getBitmapInRotation(), shapeComponent.isBitmapCircularCrop(), true, shapeComponent.isFlipHor(), shapeComponent.isFlipVer(), false);
            imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.38
                @Override // com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.OnCropEventListener
                public void cropDone(RectF rectF, int i2, boolean z, boolean z2, boolean z3, int[] iArr) {
                    ShapeComponent shapeComponent2 = MainActivity.this.textContain.shapes.get(Integer.valueOf(i));
                    if (shapeComponent2 == null || shapeComponent2.compareCrop(rectF, i2, z, z2, z3)) {
                        return;
                    }
                    MainActivity.this.saveCurrShapeState(shapeComponent2);
                    shapeComponent2.setCrop(rectF, i2, z, z2, z3);
                }
            });
            imageCropperDialog.show();
        }
    }

    private void startAutoSave() {
        stopAutoSave();
        this.autoSaveHandler.postDelayed(this.autoSaveRunnable, this.autoSaveInterval);
    }

    private void stopAutoSave() {
        this.autoSaveHandler.removeCallbacks(this.autoSaveRunnable);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void takeCameraImage() {
        Intent intent = new Intent("android.media.action.IMAGE_CAPTURE");
        if (intent.resolveActivity(getPackageManager()) != null) {
            File fileCreateImageFile = null;
            try {
                fileCreateImageFile = createImageFile();
            } catch (IOException unused) {
            }
            if (fileCreateImageFile != null) {
                Uri uriForFile = FileProvider.getUriForFile(this, "com.imaginstudio.imagetools.pixellab.fileprovider", fileCreateImageFile);
                intent.addFlags(524288);
                intent.putExtra("output", uriForFile);
                intent.addFlags(1);
                if (Build.VERSION.SDK_INT <= 21) {
                    intent.setClipData(ClipData.newRawUri("", uriForFile));
                    intent.addFlags(3);
                }
                startActivityForResult(intent, 16);
            } else {
                msg(getString(R.string.error_get_image));
            }
        } else {
            msg(getString(R.string.error_get_camera));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void toggleFullscreen() {
        if (this.isFullscreen) {
            this.exitFScreen.animate().alpha(0.0f).setListener(null);
            this.exitFScreen.setVisibility(8);
            this.zoomWidget.resetZoom(false);
            this.topBar.setVisibility(0);
            this.topBar.animate().y(0.0f).alpha(1.0f).setListener(null);
            this.toolsPanel.setVisibility(0);
            this.toolsPanel.animate().alpha(1.0f).setListener(null);
        } else {
            this.topBar.animate().y(this.topBar.getHeight() * (-1)).alpha(0.0f).setDuration(150L).setListener(null);
            this.exitFScreen.setAlpha(0.0f);
            this.exitFScreen.setVisibility(0);
            this.toolsPanel.animate().alpha(0.0f).setListener(null);
            this.topBar.setVisibility(8);
            this.toolsPanel.setVisibility(8);
            this.zoomWidget.setZoomLevel(Math.min(this.content.getWidth() / this.workingArea.getWidth(), this.content.getHeight() / this.workingArea.getHeight()));
            this.exitFScreen.animate().alpha(1.0f).setListener(null);
        }
        this.isFullscreen = !this.isFullscreen;
    }

    private void toggleQuickActions(boolean z) {
        View viewFindViewById = findViewById(R.id.quick_tools_text);
        View viewFindViewById2 = findViewById(R.id.quick_tools_actions);
        View viewFindViewById3 = findViewById(R.id.quick_edit_action);
        View viewFindViewById4 = findViewById(R.id.quick_delete_action);
        if (z && viewFindViewById != null && viewFindViewById2 != null && viewFindViewById3 != null && viewFindViewById4 != null) {
            viewFindViewById.animate().alpha(0.0f).scaleY(0.5f).setDuration(250L).start();
            viewFindViewById2.animate().alpha(1.0f).scaleY(1.0f).setDuration(150L).start();
            viewFindViewById3.setEnabled(true);
            viewFindViewById4.setEnabled(true);
        } else if (viewFindViewById != null && viewFindViewById2 != null && viewFindViewById3 != null && viewFindViewById4 != null) {
            viewFindViewById2.animate().alpha(0.0f).scaleY(0.5f).setDuration(250L).start();
            viewFindViewById.animate().alpha(1.0f).scaleY(1.0f).setDuration(150L).start();
            viewFindViewById3.setEnabled(false);
            viewFindViewById4.setEnabled(false);
        }
    }

    public static void trimCache() {
        try {
            String absolutePath = Environment.getExternalStorageDirectory().getAbsolutePath();
            final String str = absolutePath + "/pixelLab/presets";
            final String str2 = absolutePath + "/pixelLab/textstyles";
            File file = new File(absolutePath + "/pixelLab/.cache");
            File file2 = new File(str);
            File file3 = new File(str2);
            File file4 = new File(absolutePath + "/pixelLab/autosave");
            String[] list = file2.list(new FilenameFilter() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.40
                @Override // java.io.FilenameFilter
                public boolean accept(File file5, String str3) {
                    return new File(str + File.separator + str3, "deleted").exists();
                }
            });
            if (list != null) {
                for (String str3 : list) {
                    deleteDir(new File(str + File.separator + str3));
                }
            }
            String[] list2 = file3.list(new FilenameFilter() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.41
                @Override // java.io.FilenameFilter
                public boolean accept(File file5, String str4) {
                    return new File(str2 + File.separator + str4, "deleted").exists();
                }
            });
            if (list2 != null) {
                for (String str4 : list2) {
                    deleteDir(new File(str2 + File.separator + str4));
                }
            }
            deleteDir(file);
            deleteDir(file4);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void actionButtonClicked(View view) {
        switch (view.getId()) {
            case R.id.action_add /* 2131230735 */:
                this.addNewMenu.showAsDropDown(view);
                break;
            case R.id.action_grid /* 2131230749 */:
                this.gridPanel.toggle();
                break;
            case R.id.action_layers /* 2131230751 */:
                toggleLayers();
                break;
            case R.id.action_menu /* 2131230752 */:
                this.mainMenu.showAsDropDown(view);
                break;
            case R.id.action_quotes /* 2131230773 */:
                startActivityForResult(new Intent(this, (Class<?>) quotes_browser.class), 12);
                quoteOpened();
                break;
            case R.id.action_save /* 2131230775 */:
                this.saveMenu.hideFirstItem(!doneSomething() || this.currentProjectDir == null);
                this.saveMenu.showAsDropDown(view);
                break;
            case R.id.action_share /* 2131230778 */:
                showExportDialog();
                break;
            case R.id.action_undo /* 2131230780 */:
                UndoOperation.undo(this);
                break;
        }
    }

    void activityResultLogic(int i, int i2, final Intent intent) throws Throwable {
        if (i2 == 12) {
            final Runnable runnable = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.32
                @Override // java.lang.Runnable
                public void run() {
                    if (MainActivity.this.textContain.curr_id != -1) {
                        final TextComponent textComponent = MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id));
                        MainActivity.this.saveCurrTextState(textComponent);
                        textComponent.setText(intent.getExtras().getString(quotes_browser.QUOTE_EXPORTED), false);
                        textComponent.setMax((int) (MainActivity.helperClass.getContainerWidth() * 0.75f));
                        textComponent.setTextAlign(17);
                        textComponent.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.32.1
                            @Override // java.lang.Runnable
                            public void run() {
                                textComponent.setX((MainActivity.helperClass.getContainerWidth() / 2.0f) - (textComponent.textWidth / 2.0f));
                                textComponent.setY((MainActivity.helperClass.getContainerHeight() / 2.0f) - (textComponent.textHeight / 2.0f));
                            }
                        });
                    }
                }
            };
            if (this.textContain.curr_id != -1) {
                AlertDialog.Builder builder = new AlertDialog.Builder(this);
                builder.setTitle(getString(R.string.add_quote_title));
                builder.setMessage(getString(R.string.question_use_text));
                builder.setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.33
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        runnable.run();
                    }
                });
                builder.setNegativeButton(getString(R.string.create_new), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.34
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i3) {
                        MainActivity.this.doActionFor(1);
                        runnable.run();
                    }
                });
                builder.show();
            } else {
                doActionFor(1);
                runnable.run();
            }
        }
        if (i == 13) {
            final String strSaveUriToFile = saveUriToFile(intent.getData());
            ImageSource imageSource = new ImageSource();
            imageSource.setLocalFilePath(strSaveUriToFile);
            ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, imageSource, null, 0, false, false, false, false, true);
            if (this.usedImage.forcedDims) {
                imageCropperDialog.setAspectAndLock(this.usedImage.getWidth(), this.usedImage.getHeight());
            }
            imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.36
                @Override // com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.OnCropEventListener
                public void cropDone(RectF rectF, int i3, boolean z, boolean z2, boolean z3, int[] iArr) {
                    MainActivity.this.usedImage.setCircular(z);
                    MainActivity.this.usedImage.setFlipH(z2);
                    MainActivity.this.usedImage.setFlipV(z3);
                    MainActivity.this.usedImage.setAsBitmap(MainActivity.this.getApplicationContext(), strSaveUriToFile, rectF, i3);
                    if (iArr != null) {
                        MainActivity.this.usedImage.setForcedDims(iArr[0], iArr[1], true, MainActivity.this.getApplicationContext());
                    }
                    MainActivity.this.updateBackground(true);
                }
            });
            imageCropperDialog.show();
            return;
        }
        if (i == 16) {
            final String path = this.mCurrentPhotoFile.getPath();
            ImageSource imageSource2 = new ImageSource();
            imageSource2.setLocalFilePath(path);
            ImageCropperDialog imageCropperDialog2 = new ImageCropperDialog(this, imageSource2, null, 0, false, false, false, false, true);
            if (this.usedImage.forcedDims) {
                imageCropperDialog2.setAspectAndLock(this.usedImage.getWidth(), this.usedImage.getHeight());
            }
            imageCropperDialog2.setCropListener(new ImageCropperDialog.OnCropEventListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.37
                @Override // com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.OnCropEventListener
                public void cropDone(RectF rectF, int i3, boolean z, boolean z2, boolean z3, int[] iArr) {
                    MainActivity.this.usedImage.setCircular(z);
                    MainActivity.this.usedImage.setFlipH(z2);
                    MainActivity.this.usedImage.setFlipV(z3);
                    MainActivity.this.usedImage.setAsBitmap(MainActivity.this.getApplicationContext(), path, rectF, i3);
                    if (iArr != null) {
                        MainActivity.this.usedImage.setForcedDims(iArr[0], iArr[1], true, MainActivity.this.getApplicationContext());
                    }
                    MainActivity.this.updateBackground(true);
                }
            });
            imageCropperDialog2.show();
            return;
        }
        if (i != 19 && i != 45) {
            switch (i) {
                case 20:
                    String strSaveUriToFile2 = saveUriToFile(intent.getData());
                    ImageSource imageSource3 = new ImageSource();
                    imageSource3.setLocalFilePath(strSaveUriToFile2);
                    try {
                        int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(strSaveUriToFile2);
                        float fMax = (int) (Math.max(helperClass.getContainerWidth(), helperClass.getContainerHeight()) * 0.75f);
                        float fMin = Math.min(fMax / dimensionsFromPath[0], fMax / dimensionsFromPath[1]);
                        this.textContain.addNewShape(ShapeComponent.SHAPE_TYPE_GALLERY, imageSource3, true, 0.0f, 0.0f, (int) (dimensionsFromPath[0] * fMin), (int) (dimensionsFromPath[1] * fMin));
                        showCropForCurrentShape();
                    } catch (Exception e) {
                        return;
                    }
                    break;
                case 21:
                    String strSaveUriToFile3 = saveUriToFile(intent.getData());
                    ImageSource imageSource4 = new ImageSource();
                    imageSource4.setLocalFilePath(strSaveUriToFile3);
                    try {
                        int[] dimensionsFromPath2 = commonFuncs.getDimensionsFromPath(strSaveUriToFile3);
                        float fMax2 = (int) (Math.max(helperClass.getContainerWidth(), helperClass.getContainerHeight()) * 0.75f);
                        float fMin2 = Math.min(fMax2 / dimensionsFromPath2[0], fMax2 / dimensionsFromPath2[1]);
                        saveCurrShapeState(this.textContain.getCurrentShape());
                        this.textContain.editCurrShape(ShapeComponent.SHAPE_TYPE_GALLERY, imageSource4, true, (int) (dimensionsFromPath2[0] * fMin2), (int) (dimensionsFromPath2[1] * fMin2));
                        showCropForCurrentShape();
                    } catch (Exception e2) {
                        return;
                    }
                    break;
            }
            return;
        }
        final boolean z = i == 19;
        final String strSaveUriToFile4 = saveUriToFile(intent.getData());
        ImageCropperDialog imageCropperDialog3 = new ImageCropperDialog(this, new ImageSource(strSaveUriToFile4), new RectF(0.0f, 0.0f, 100.0f, 100.0f), 0, false, true, false, false, false);
        imageCropperDialog3.setCircularSupported(false);
        imageCropperDialog3.setCropListener(new ImageCropperDialog.OnCropEventListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.35
            @Override // com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.OnCropEventListener
            public void cropDone(RectF rectF, int i3, boolean z2, boolean z3, boolean z4, int[] iArr) {
                if (z) {
                    if (MainActivity.this.textContain.curr_id != -1) {
                        MainActivity mainActivity = MainActivity.this;
                        mainActivity.saveCurrTextState(mainActivity.textContain.getCurrentText());
                        MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id)).setNewTextureSrc(new ImageSource(strSaveUriToFile4), i3, rectF, z3, z4);
                        MainActivity.this.doActionFor(49);
                        return;
                    }
                    return;
                }
                if (MainActivity.this.textContain.curr_id_shape != -1) {
                    MainActivity mainActivity2 = MainActivity.this;
                    mainActivity2.saveCurrShapeState(mainActivity2.textContain.getCurrentShape());
                    MainActivity.this.textContain.shapes.get(Integer.valueOf(MainActivity.this.textContain.curr_id_shape)).setNewTextureSrc(new ImageSource(strSaveUriToFile4), i3, rectF, z3, z4);
                    MainActivity.this.doActionFor(85);
                }
            }
        });
        imageCropperDialog3.show();
    }

    void addClickListenersTo(ViewGroup viewGroup, final History.ComponentType componentType) {
        for (int i = 0; i < viewGroup.getChildCount(); i++) {
            View childAt = viewGroup.getChildAt(i);
            if (childAt instanceof option_ui) {
                final option_ui option_uiVar = (option_ui) childAt;
                option_uiVar.setActionEvent(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.77
                    @Override // android.view.View.OnClickListener
                    public void onClick(View view) {
                        if (MainActivity.this.quickTextMenu != null && MainActivity.this.quickTextMenu.isShowing()) {
                            MainActivity.this.quickTextMenu.dismiss();
                        }
                        if (MainActivity.this.quickShapeMenu != null && MainActivity.this.quickShapeMenu.isShowing()) {
                            MainActivity.this.quickShapeMenu.dismiss();
                        }
                        if (MainActivity.this.quickMultipleMenu != null && MainActivity.this.quickMultipleMenu.isShowing()) {
                            MainActivity.this.quickMultipleMenu.dismiss();
                        }
                        if (MainActivity.this.textStylesMenu != null && MainActivity.this.textStylesMenu.isShowing()) {
                            MainActivity.this.textStylesMenu.dismiss();
                        }
                        MainActivity.this.doActionFor(option_uiVar.actionDo, componentType, componentType == History.ComponentType.multiple ? MainActivity.this.layersHolder.getSelectedReferences() : null);
                    }
                });
            } else if (childAt instanceof ViewGroup) {
                addClickListenersTo((ViewGroup) childAt, componentType);
            }
        }
    }

    void wireQuickClipRow(final PopupWindow popupWindow) {
        if (popupWindow == null || popupWindow.getContentView() == null) {
            return;
        }
        View content = popupWindow.getContentView();
        ImageView clipIcon = (ImageView) content.findViewById(R.id.quick_clip_icon);
        if (clipIcon != null) {
            clipIcon.setColorFilter(Color.parseColor("#6f6f6f"), PorterDuff.Mode.SRC_ATOP);
        }
        View clipRow = content.findViewById(R.id.quick_clip_row);
        if (clipRow != null) {
            clipRow.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.QuickClipClickListener
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (popupWindow.isShowing()) {
                        popupWindow.dismiss();
                    }
                    MainActivity.this.toggleClippingForSelected();
                }
            });
        }
    }

    void updateQuickClipRow(PopupWindow popupWindow, AbstractComponent target) {
        if (popupWindow == null || popupWindow.getContentView() == null) {
            return;
        }
        View content = popupWindow.getContentView();
        View divider = content.findViewById(R.id.quick_clip_divider);
        View clipRow = content.findViewById(R.id.quick_clip_row);
        TextView clipLabel = (TextView) content.findViewById(R.id.quick_clip_label);
        boolean canClip = target != null && this.textContain != null && this.textContain.indexOfChild(target) > 0;
        if (divider != null) {
            divider.setVisibility(canClip ? View.VISIBLE : View.GONE);
        }
        if (clipRow != null) {
            clipRow.setVisibility(canClip ? View.VISIBLE : View.GONE);
        }
        if (canClip && clipLabel != null) {
            clipLabel.setText(target.isClipped ? R.string.controls_release_clip : R.string.controls_clip);
        }
    }

    public void toggleClippingForSelected() {
        if (this.textContain == null) {
            return;
        }
        AbstractComponent selected = this.textContain.getSelectedComponent();
        if (selected == null) {
            return;
        }
        if (this.textContain.indexOfChild(selected) <= 0) {
            selected.setClipped(false);
            return;
        }
        if (selected instanceof TextComponent) {
            saveCurrTextState((TextComponent) selected);
        } else if (selected instanceof ShapeComponent) {
            saveCurrShapeState((ShapeComponent) selected);
        }
        this.textContain.toggleClipping(selected);
    }

    public void applyStyle(String str, boolean z) {
        Bundle bundleDoOpOnBundleRes;
        TextComponent currentText = this.textContain.getCurrentText();
        if (currentText != null) {
            if (z) {
                bundleDoOpOnBundleRes = assetJsonToBundle(str + "/data.plab");
            } else {
                bundleDoOpOnBundleRes = doOpOnBundleRes(fileJsonToBundle(str + "/data.plab"), str, ResOp.fixAbsolute);
            }
            if (bundleDoOpOnBundleRes != null) {
                saveCurrTextState(currentText);
                currentText.applyBundle(bundleDoOpOnBundleRes, false, true);
            }
        }
    }

    Bundle assetJsonToBundle(String str) {
        try (BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(getAssets().open(str)))) {
            StringBuilder sb = new StringBuilder();
            char[] cArr = new char[1024];
            int i;
            while ((i = bufferedReader.read(cArr)) > 0) {
                sb.append(cArr, 0, i);
            }
            return BundleJSONConverter.convertToBundle(new JSONObject(sb.toString()));
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    void checkPermissionsAndDo(final Runnable runnable) {
        new TedPermission(this).setPermissionListener(new PermissionListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.4
            @Override // com.gun0912.tedpermission.PermissionListener
            public void onPermissionDenied(ArrayList<String> arrayList) {
                Toast.makeText(MainActivity.this, R.string.permission_denied, 0).show();
            }

            @Override // com.gun0912.tedpermission.PermissionListener
            public void onPermissionGranted() {
                Runnable runnable2 = runnable;
                if (runnable2 != null) {
                    runnable2.run();
                }
            }
        }).setDeniedMessage(R.string.denied_message).setPermissions("android.permission.WRITE_EXTERNAL_STORAGE").check();
    }

    public void cleanMemory() {
        Runtime.getRuntime().gc();
        System.gc();
    }

    @Override // com.imaginstudio.imagetools.pixellab.layers.LayersHolder.OnButtonsListener
    public void clickedQuickEditLayers(View view, History.ComponentType componentType, Rect rect) {
        PopupWindow popupWindow;
        PopupWindow popupWindow2;
        if (componentType == History.ComponentType.text && (popupWindow2 = this.quickTextMenu) != null) {
            updateQuickClipRow(popupWindow2, this.textContain.getCurrentText());
            int[] menuOffsetForLocation = getMenuOffsetForLocation(popupWindow2, rect);
            this.quickTextMenu.showAtLocation(view, 0, menuOffsetForLocation[0], menuOffsetForLocation[1]);
        }
        if (componentType != History.ComponentType.shape || (popupWindow = this.quickShapeMenu) == null) {
            return;
        }
        updateQuickClipRow(popupWindow, this.textContain.getCurrentShape());
        int[] menuOffsetForLocation2 = getMenuOffsetForLocation(popupWindow, rect);
        this.quickShapeMenu.showAtLocation(view, 0, menuOffsetForLocation2[0], menuOffsetForLocation2[1]);
    }

    public File copyDirectory(File file, File file2) throws IOException {
        if (!file.isDirectory()) {
            File parentFile = file2.getParentFile();
            if (parentFile != null && !parentFile.exists() && !parentFile.mkdirs()) {
                throw new IOException("Cannot create dir " + parentFile.getAbsolutePath());
            }
            FileInputStream fileInputStream = new FileInputStream(file);
            FileOutputStream fileOutputStream = new FileOutputStream(file2);
            byte[] bArr = new byte[1024];
            while (true) {
                int i = fileInputStream.read(bArr);
                if (i <= 0) {
                    break;
                }
                fileOutputStream.write(bArr, 0, i);
            }
            fileInputStream.close();
            fileOutputStream.close();
        } else {
            if (!file2.exists() && !file2.mkdirs()) {
                throw new IOException("Cannot create dir " + file2.getAbsolutePath());
            }
            String[] list = file.list();
            for (int i2 = 0; i2 < list.length; i2++) {
                copyDirectory(new File(file, list[i2]), new File(file2, list[i2]));
            }
        }
        return file2;
    }

    @Override // com.imaginstudio.imagetools.pixellab.undo.History.OnHistoryListener
    public void countChange(int i) {
        updateUndoButtonEnabled(Boolean.valueOf(i > 0));
    }

    void createAddNewMenu() {
        this.addNewMenu = new CustomTextMenu(this);
        this.addNewMenu.addItem(R.string.action_addText, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.60
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(1);
            }
        });
        this.addNewMenu.addItem(R.string.action_addText_date, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.61
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(1);
                MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id)).setText(android.text.format.DateFormat.getDateFormat(MainActivity.this.getApplicationContext()).format(new Date()), true);
            }
        });
        this.addNewMenu.addItem(R.string.action_addSticker, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.62
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(21);
            }
        });
        this.addNewMenu.addItem(R.string.sticker_shapes, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.63
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(-60);
            }
        });
        this.addNewMenu.addItem(R.string.action_addGallery, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.64
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(29);
            }
        });
        this.addNewMenu.addItem(R.string.action_addDraw, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.65
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(-30);
            }
        });
        this.addNewMenu.done();
    }

    void createMainMenu() {
        this.mainMenu = new CustomTextMenu(this);
        this.mainMenu.addItem(R.string.action_setBg_gallery, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.66
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(31);
            }
        });
        this.mainMenu.addItem(R.string.fullscreen_set, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.67
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.toggleFullscreen();
            }
        });
        this.mainMenu.addItem(R.string.action_setBg_camera, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.68
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(32);
            }
        });
        this.mainMenu.addItem(R.string.action_export_image, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.69
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.showExportDialog();
            }
        });
        this.mainMenu.addItem(R.string.image_size, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.70
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(65);
            }
        });
        this.mainMenu.addItem(R.string.action_tutorials, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.72
            @Override // java.lang.Runnable
            public void run() {
                try {
                    MainActivity.this.startActivity(new Intent("android.intent.action.VIEW", Uri.parse(MainActivity.this.getString(R.string.youtube_tutorials))));
                } catch (Exception unused) {
                }
            }
        });
        this.mainMenu.addItem(R.string.action_remove_ads, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.-$$Lambda$ftDbq3e62SAK_lOjmwgFq_Rn6tw
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.unlockPremium();
            }
        }, appDefault.isPremium);
        this.mainMenu.addItem(R.string.open_autosave, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.73
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.openAutoSaveDialog();
            }
        });
        this.mainMenu.addItem(R.string.open_plp, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.74
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.showProjectBrowser(true);
            }
        });
        this.mainMenu.addItem(R.string.action_about, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.75
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.aboutDialog();
            }
        });
        this.mainMenu.addItem(R.string.action_exit, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.76
            @Override // java.lang.Runnable
            public void run() {
                new AlertDialog.Builder(MainActivity.this).setMessage(R.string.exit_confirm).setTitle(R.string.confirm_operation).setNegativeButton(android.R.string.no, (DialogInterface.OnClickListener) null).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.76.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface, int i) {
                        MainActivity.this.tinydb.putBoolean(MainActivity.EXITED_BY_USER, true);
                        MainActivity.this.finish();
                    }
                }).show();
            }
        });
        this.mainMenu.done();
    }

    void createSaveMenu() {
        this.saveMenu = new CustomTextMenu(this);
        this.saveMenu.addItem(R.string.save_changes, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.57
            @Override // java.lang.Runnable
            public void run() {
                if (MainActivity.this.currentProjectDir == null || MainActivity.this.currentProjectDir.isEmpty()) {
                    return;
                }
                MainActivity mainActivity = MainActivity.this;
                mainActivity.saveCurrentAsPresetOverwrite(mainActivity.currentProjectDir.substring(MainActivity.this.currentProjectDir.lastIndexOf("/") + 1));
            }
        });
        this.saveMenu.addItem(R.string.action_save_project, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.58
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doActionFor(76);
            }
        });
        this.saveMenu.addItem(R.string.save_image, new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.59
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.showExportDialog();
            }
        });
        this.saveMenu.done();
        this.saveMenu.hideFirstItem(true);
    }

    public void deleteAppFiles() {
        Log.d("PixelLabState", "deleteAppFiles");
        File filesDir = getFilesDir();
        for (String str : fileList()) {
            if ("select_subject".equals(str) || new File(filesDir, str).isDirectory()) {
                continue;
            }
            deleteFile(str);
        }
    }

    public void doActionFor(int i) {
        doActionFor(i, History.ComponentType.unspecified);
    }

    public void doActionFor(int i, History.ComponentType componentType) {
        doActionFor(i, componentType, null);
    }

    public void doActionFor(int i, History.ComponentType componentType, ArrayList<String> arrayList) {
        int i9;
        int iMax;
        this.currentAction = i;
        if (componentType == History.ComponentType.bg) {
            saveCurrBgState();
        }
        if (i == 77) {
            openAutoSaveDialog();
            return;
        } else if (i == 75) {
            showProjectBrowser(false);
            return;
        } else if (i == 76) {
            checkPermissionsAndDo(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.20
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.promptSaveProject();
                }
            });
            return;
        }
        if (componentType == History.ComponentType.multiple) {
            ArrayList<String> effectiveRefs = this.textContain.expandWithGroupMembers(arrayList);
            if (i == 71) {
                this.textContain.hideLockObjects(effectiveRefs, false);
            } else if (i == 72) {
                this.textContain.hideLockObjects(effectiveRefs, true);
            } else {
                expandOptionFor(i, componentType, effectiveRefs);
            }
            findViewById(R.id.layers_layout_selection).performClick();
            return;
        }
        if (i == 1) {
            this.textContain.addNewText(this.bg_layout.getContrastColor());
        } else if (i == 40 || i == 41 || i == 42 || i == 53 || i == 54 || i == 55 || i == 56) {
            expandOptionFor(i, componentType, arrayList);
        } else if (i == 94) {
            if (this.selectSubjectController != null) {
                this.selectSubjectController.selectFromBackground();
            }
        } else if (i == 39) {
            this.usedImage.rotate90();
            updateBackground(true);
        } else if (i == 66) {
            ImageCropperDialog imageCropperDialog = new ImageCropperDialog(this, this.usedImage.getImageSource(), this.usedImage.getBitmapPortion(true), this.usedImage.getRotation(), this.usedImage.isCircular(), true, this.usedImage.isFlipH(), this.usedImage.isFlipV(), false);
            if (this.usedImage.forcedDims) {
                imageCropperDialog.lockAspect(true);
            }
            imageCropperDialog.setCropListener(new ImageCropperDialog.OnCropEventListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.21
                @Override // com.imaginstudio.imagetools.pixellab.Image.ImageCropperDialog.OnCropEventListener
                public void cropDone(RectF rectF, int i10, boolean z, boolean z2, boolean z3, int[] iArr) {
                    MainActivity.this.usedImage.setFlipH(z2);
                    MainActivity.this.usedImage.setFlipV(z3);
                    MainActivity.this.usedImage.setCircular(z);
                    MainActivity.this.usedImage.updateBitmapPortion(rectF, i10, MainActivity.this.getApplicationContext());
                    MainActivity.this.updateBackground(true);
                }
            });
            imageCropperDialog.show();
        } else if (i == 33 || i == 43) {
            expandOptionFor(i, componentType, arrayList);
        } else if (i == 58) {
            this.usedImage.setAsColor(0);
            updateBackground();
        } else if (i == 31) {
            pickGalleryImage(13);
        } else if (i == 65) {
            int actualWidth = this.usedImage.getActualWidth();
            int actualHeight = this.usedImage.getActualHeight();
            if (this.usedImage.forcedDims) {
                i9 = actualWidth;
                iMax = actualHeight;
            } else {
                int width = this.usedImage.getWidth();
                int height = this.usedImage.getHeight();
                i9 = (int) ((appDefault.DIM_PRESET_DEFAULT * width) / Math.max(width, height));
                iMax = (int) ((appDefault.DIM_PRESET_DEFAULT * height) / Math.max(width, height));
            }
            new imageSizeDialog(this, helperClass.getUsedBitmapBg() != null, i9, iMax, new imageSizeDialog.imageSizeListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.22
                @Override // com.imaginstudio.imagetools.pixellab.imageSizeDialog.imageSizeListener
                public void onSizePicked(int i10, int i11, boolean z) {
                    MainActivity.this.usedImage.setForcedDims(i10, i11, z, MainActivity.this.getApplicationContext());
                    MainActivity.this.updateBackground(true);
                }
            }).show();
        } else if (i == 32) {
            checkPermissionsAndDo(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.23
                @Override // java.lang.Runnable
                public void run() {
                    MainActivity.this.takeCameraImage();
                }
            });
        } else if (i == 2) {
            startActivityForResult(new Intent(this, (Class<?>) quotes_browser.class), 12);
            quoteOpened();
        } else if (i == 21) {
            ImageSource imageSource = new ImageSource();
            imageSource.setAssetsPath("misc/empty", true);
            this.textContain.addNewShape(ShapeComponent.SHAPE_TYPE_STICKER, imageSource, true, 0.0f, 0.0f, dpToPixels(60), dpToPixels(60));
            expandOptionFor(i, componentType, arrayList);
        } else if (i == 29) {
            pickGalleryImage(20);
        } else if (i == -30 || i == -82 || i == -84 || i == -60) {
            expandOptionFor(i, componentType, arrayList);
        } else if (this.textContain.curr_id_shape != -1) {
            if (i == 38 || i == 25 || i == 46 || i == 63 || i == 61 || i == 27 || i == 62 || i == 35 || i == 52 || i == 85 || i == 36 || i == 57 || i == 91 || i == 59 || i == 37 || i == -83 || ((i == 22 && this.textContain.shapes.get(Integer.valueOf(this.textContain.curr_id_shape)).getShapeType() == ShapeComponent.SHAPE_TYPE_STICKER) || i == 51)) {
                expandOptionFor(i, componentType, arrayList);
            } else if (i == 22 && this.textContain.shapes.get(Integer.valueOf(this.textContain.curr_id_shape)).getShapeType() == ShapeComponent.SHAPE_TYPE_GALLERY) {
                pickGalleryImage(21);
            } else if (i == -88 && this.textContain.shapes.get(Integer.valueOf(this.textContain.curr_id_shape)).getShapeType() == ShapeComponent.SHAPE_TYPE_BEZIER) {
                this.bezierPanel.prepareEdit(this.textContain.getCurrentShape());
                expandOptionFor(-82, componentType, arrayList);
            } else if (i == -90 && this.textContain.getCurrentShape().getShapeType() == ShapeComponent.SHAPE_TYPE_ARROW) {
                this.arrowPanel.prepareEdit(this.textContain.getCurrentShape());
                expandOptionFor(-84, componentType, arrayList);
            } else if (i == -89 && this.textContain.getCurrentShape().getShapeType() == ShapeComponent.SHAPE_TYPE_SHAPE) {
                this.shapesCreatorTool.prepareEdit(this.textContain.getCurrentShape());
                expandOptionFor(-60, componentType, arrayList);
            } else if (i == 67) {
                showCropForCurrentShape();
            } else if (i == 23) {
                removeObject();
            } else if (i == 24) {
                this.textContain.copyCurrentShape();
            } else if (i == 28) {
                this.textContain.moveCurrShapeToFront();
            } else if (i == 45) {
                this.textContain.moveCurrShapeToBack();
            } else if (i == 93) {
                ShapeComponent currentShape = this.textContain.getCurrentShape();
                if (currentShape != null && currentShape.getShapeType() == ShapeComponent.SHAPE_TYPE_GALLERY && this.selectSubjectController != null) {
                    this.selectSubjectController.selectFromCurrentShape();
                }
            } else if (i == 81) {
                new EraseBitmapDialog(this, this.textContain.getCurrentShape().getBmpPathMasks(), this.textContain.getCurrentShape().getCurrBitmap(), new EraseBitmapDialog.EraseBitmapInterface() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.24
                    @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.EraseBitmapDialog.EraseBitmapInterface
                    public void OnDoneErase(BmpPathMasks bmpPathMasks) {
                        if (MainActivity.this.textContain.getCurrentShape() != null) {
                            MainActivity mainActivity = MainActivity.this;
                            mainActivity.saveCurrShapeState(mainActivity.textContain.getCurrentShape());
                            MainActivity.this.textContain.getCurrentShape().setBmpPathMasks(bmpPathMasks);
                        }
                    }
                }).show();
            }
        } else if (this.textContain.curr_id != -1) {
            if (i == 3) {
                TextComponent currentText = this.textContain.texts.get(Integer.valueOf(this.textContain.curr_id));
                String currentFontPath = null;
                if (currentText != null && currentText.getFonts() != null && currentText.getFonts().getLastAttr() != null && currentText.getFonts().getLastAttr().getFont() != null) {
                    currentFontPath = currentText.getFonts().getLastAttr().getFont().getPath();
                }
                new textEditorDialog(this, currentText.returnText(), currentFontPath, new textEditorDialog.onTextChangedListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.25
                    @Override // com.imaginstudio.imagetools.pixellab.textEditorDialog.onTextChangedListener
                    public void onTextDone(String str) {
                        MainActivity.this.doneEditing();
                        MainActivity mainActivity = MainActivity.this;
                        mainActivity.saveCurrTextState(mainActivity.textContain.getCurrentText());
                        MainActivity.this.textContain.editCurrentText(str);
                    }
                }).show();
            } else if (i == 0) {
                removeObject();
            } else if (i == 8) {
                fontDialogFragment fontdialogfragment = new fontDialogFragment();
                fontdialogfragment.setInitParams(this.textContain.texts.get(Integer.valueOf(this.textContain.curr_id)).returnText(), this.textContain.texts.get(Integer.valueOf(this.textContain.curr_id)).getFonts().copy());
                fontdialogfragment.setInterface(new fontDialogFragment.fontDialogInterface() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.26
                    @Override // com.imaginstudio.imagetools.pixellab.font.fontDialogFragment.fontDialogInterface
                    public void onOkButton(spansIntervals spansintervals) {
                        if (MainActivity.this.textContain.curr_id != -1) {
                            MainActivity mainActivity = MainActivity.this;
                            mainActivity.saveCurrTextState(mainActivity.textContain.getCurrentText());
                            MainActivity.this.textContain.texts.get(Integer.valueOf(MainActivity.this.textContain.curr_id)).setTextFont(spansintervals);
                            MainActivity.this.fontApplied();
                        }
                    }
                });
                fontdialogfragment.show(getSupportFragmentManager(), "item_font_dialog");
            } else if (i == 14) {
                this.textContain.copyCurrentText();
            } else if (i == 26) {
                this.textContain.moveCurrTextToFront();
            } else if (i == 44) {
                this.textContain.moveCurrTextToBack();
            } else if (i == 5 || i == 6 || i == 4 || i == 49 || i == 50 || i == 7 || i == 9 || i == 10 || i == 20 || i == 11 || i == 12 || i == 13 || i == 47 || i == 92 || i == 48 || i == 64 || i == 15 || i == -16 || i == 17 || i == 18 || i == 19 || i == 86 || i == 36 || i == 37) {
                expandOptionFor(i, componentType, arrayList);
            } else if (i == 78) {
                if (this.quickShapeMenu != null) {
                    int[] menuOffsetForLocation = getMenuOffsetForLocation(this.textStylesMenu, getTextStylesButtonRegion());
                    this.textStylesMenu.showAtLocation(this.workingArea, 0, menuOffsetForLocation[0], menuOffsetForLocation[1]);
                }
            } else if (i == 80) {
                saveCurrentTextAsStyle();
            } else if (i == 79) {
                new stylesBrowser(this, new stylesBrowser.stylePickEvent() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.27
                    @Override // com.imaginstudio.imagetools.pixellab.stylesBrowser.stylePickEvent
                    public void loadStyle(String str, boolean z) {
                        MainActivity.this.applyStyle(str, z);
                    }

                    @Override // com.imaginstudio.imagetools.pixellab.stylesBrowser.stylePickEvent
                    public void removeStyle(String str) {
                        MainActivity.this.removePreset(str);
                    }
                }).show();
            }
        }
        if (i < 0) {
            toggleNonModalControls(false);
        }
    }

    Bundle doOpOnBundleRes(Bundle bundle, String str, ResOp resOp) {
        if (bundle == null) {
            return null;
        }
        if (str.contains("/autosave/")) {
            return bundle;
        }
        for (String str2 : bundle.keySet()) {
            if (bundle.get(str2) instanceof Bundle) {
                doOpOnBundleRes(bundle.getBundle(str2), str, resOp);
            } else if (str2.equals(appStateConstants.IMG_SRC_PATH) || str2.equals(appStateConstants.TEXTS_SPANS_INTERVALS_FONT)) {
                String string = bundle.getString(str2);
                if (string != null && !string.isEmpty()) {
                    String str3 = File.separator + "res" + File.separator;
                    if ((str2.equals(appStateConstants.IMG_SRC_PATH) && ((resOp == ResOp.persist && ImageSource.SourceType.local_file.name().equals(bundle.getString(appStateConstants.IMG_SRC_SOURCE_TYPE))) || (resOp == ResOp.fixAbsolute && string.contains(str3)))) || (str2.equals(appStateConstants.TEXTS_SPANS_INTERVALS_FONT) && ((resOp == ResOp.fixAbsolute && string.contains(str3)) || (resOp == ResOp.persist && !string.startsWith("fonts"))))) {
                        File file = new File(string);
                        try {
                            bundle.putString(str2, resOp == ResOp.persist ? copyDirectory(file, new File(str + str3, commonFuncs.generateName(""))).getAbsolutePath() : str + str3 + file.getName());
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    }
                }
            }
        }
        return bundle;
    }

    void doPickGalleryImage(int i) {
        Intent intent = new Intent();
        intent.setType("image/*");
        intent.setAction("android.intent.action.GET_CONTENT");
        startActivityForResult(Intent.createChooser(intent, "Select Picture"), i);
    }

    public void doneEditing() {
        doneEditingInternal(true);
    }

    public void doneEditingFromDestroyView() {
        doneEditingInternal(false);
    }

    private void doneEditingInternal(boolean popBackStack) {
        if (this.isDoneEditing) {
            return;
        }
        this.isDoneEditing = true;
        try {
            if (this.textContain.getSelectedComponent() != null) {
                this.textContain.getSelectedComponent().clearListeners();
            }
            this.bezierPanel.setVisibility(8);
            this.bezierPanel.clearMe();
            this.arrowPanel.setVisibility(8);
            this.arrowPanel.clearMe();
            this.drawingPanel.setVisibility(8);
            this.drawingPanel.clearMe();
            this.shapesCreatorTool.setVisibility(8);
            this.shapesCreatorTool.clearMe();
            this.perspectiveTool.disable();
            this.colorPickerTool.disable();
            FragmentManager supportFragmentManager = getSupportFragmentManager();
            if (!supportFragmentManager.isDestroyed()) {
                if (popBackStack && supportFragmentManager.getBackStackEntryCount() > 0 && !supportFragmentManager.isStateSaved()) {
                    try {
                        supportFragmentManager.popBackStackImmediate();
                    } catch (Exception e) {
                        e.printStackTrace();
                    }
                }
                FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
                ControlsHolder controlsHolder = (ControlsHolder) supportFragmentManager.findFragmentByTag("fragment_tools");
                if (controlsHolder != null) {
                    fragmentTransactionBeginTransaction.show(controlsHolder);
                }
                if (popBackStack) {
                    optionExpand optionexpand = (optionExpand) supportFragmentManager.findFragmentByTag("option_expand");
                    if (optionexpand != null) {
                        fragmentTransactionBeginTransaction.remove(optionexpand);
                    }
                }
                try {
                    fragmentTransactionBeginTransaction.commitAllowingStateLoss();
                } catch (Exception e2) {
                    e2.printStackTrace();
                }
            }
            recycleFragments();
            if (this.minimizedLayersForAction) {
                maximizeLayers();
            }
            if (this.hiddenNonModal) {
                toggleNonModalControls(true);
            }
        } finally {
            this.isDoneEditing = false;
        }
    }

    void donePressed() {
    }

    int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, i, getResources().getDisplayMetrics());
    }

    void enableLayers(boolean z) {
        findViewById(R.id.action_layers).setSelected(z);
        findViewById(R.id.layers_layout_delete).setVisibility(8);
        findViewById(R.id.layers_layout_edit).setVisibility(8);
        findViewById(R.id.layers_layout_merge).setVisibility(8);
        ((ImageButton) findViewById(R.id.layers_layout_selection)).setImageResource(R.drawable.layers_select_start);
        if (z) {
            this.layersLayout.setX(this.layersLayoutWidth * (-1.0f));
            this.layersLayout.setAlpha(0.0f);
            this.layersLayout.setVisibility(0);
            this.layersHolder.enable();
            maximizeLayers();
        } else {
            hideLayers();
        }
    }

    public void exportImage(final int i, final int i2, final Bitmap.CompressFormat compressFormat, final export_image_dialog export_image_dialogVar, final boolean z, final String str) {
        Bitmap bitmapCreateBitmap;
        int containerWidth = helperClass.getContainerWidth();
        int containerHeight = helperClass.getContainerHeight();
        Bitmap.Config config = Bitmap.Config.ARGB_8888;
        float f = containerWidth;
        float f2 = containerHeight;
        float fMax = Math.max(1.0f, Math.max(i / f, i2 / f2));
        this.workingArea.setVisibility(4);
        setRenderMode(true, fMax);
        try {
            bitmapCreateBitmap = Bitmap.createBitmap((int) (f * fMax), (int) (f2 * fMax), config);
        } catch (Throwable unused) {
            bitmapCreateBitmap = null;
        }
        if (bitmapCreateBitmap == null) {
            new AlertDialog.Builder(this).setMessage(getString(R.string.error_render_size)).setPositiveButton(android.R.string.ok, (DialogInterface.OnClickListener) null).show();
            setRenderMode(false, 1.0f);
            this.workingArea.setVisibility(0);
            updateBackground();
            this.textContain.redrawAll();
            return;
        }
        final Canvas canvas = new Canvas(bitmapCreateBitmap);
        canvas.scale(fMax, fMax);
        final ProgressDialog progressDialog = new ProgressDialog(this);
        progressDialog.setMessage(getString(R.string.image_render));
        progressDialog.setCancelable(false);
        progressDialog.show();
        final Bitmap bitmap = bitmapCreateBitmap;
        AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.49
            /* JADX INFO: Access modifiers changed from: private */
            public void doAfterDone() {
                MainActivity.this.dismissProgressDialog(progressDialog);
                MainActivity.this.setRenderMode(false, 1.0f);
                MainActivity.this.workingArea.setVisibility(0);
                MainActivity.this.updateBackground();
                MainActivity.this.textContain.redrawAll();
            }

            private File getWhereToSave() {
                StringBuilder sb = new StringBuilder();
                sb.append(new SimpleDateFormat("yyyyMMdd_HHmmss").format(new Date()));
                sb.append(compressFormat == Bitmap.CompressFormat.PNG ? ".png" : ".jpg");
                String string = sb.toString();
                File file = new File(Environment.getExternalStorageDirectory() + File.separator + "pixelLab");
                file.mkdirs();
                return new File(file, string);
            }

            /* JADX INFO: Access modifiers changed from: private */
            public void putInGalleryAndShare(File file) {
                StringBuilder sb = new StringBuilder();
                sb.append("image/");
                sb.append(compressFormat == Bitmap.CompressFormat.PNG ? "png" : "jpg");
                String string = sb.toString();
                MediaScannerConnection.scanFile(MainActivity.this, new String[]{file.getPath()}, new String[]{string}, null);
                Uri uriForFile = FileProvider.getUriForFile(MainActivity.this, "com.imaginstudio.imagetools.pixellab.fileprovider", file);
                if (z && str == null) {
                    Intent intent = new Intent("android.intent.action.SEND");
                    intent.addFlags(524288);
                    intent.setType(string);
                    intent.putExtra("android.intent.extra.STREAM", uriForFile);
                    if (Build.VERSION.SDK_INT <= 21) {
                        intent.setClipData(ClipData.newRawUri("", uriForFile));
                        intent.addFlags(3);
                    }
                    intent.addFlags(1);
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.startActivity(Intent.createChooser(intent, mainActivity.getString(R.string.image_share)));
                    return;
                }
                if (z) {
                    Intent intent2 = new Intent("android.intent.action.SEND");
                    intent2.setType(string);
                    intent2.putExtra("android.intent.extra.TEXT", "made using Captz Edit");
                    intent2.putExtra("android.intent.extra.STREAM", uriForFile);
                    intent2.setPackage(str);
                    intent2.addFlags(1);
                    if (Build.VERSION.SDK_INT <= 21) {
                        intent2.setClipData(ClipData.newRawUri("", uriForFile));
                        intent2.addFlags(3);
                    }
                    try {
                        MainActivity.this.startActivity(intent2);
                    } catch (ActivityNotFoundException unused2) {
                        MainActivity mainActivity2 = MainActivity.this;
                        mainActivity2.msg(mainActivity2.getString(R.string.error_load_app));
                    }
                }
            }

            private void saveBitmapToStorage(Bitmap bitmap2, File file) throws Throwable {
                try {
                    Bitmap.createScaledBitmap(bitmap2, i, i2, true).compress(compressFormat, 100, new FileOutputStream(file));
                } catch (Throwable unused2) {
                    bitmap2.compress(compressFormat, 100, new FileOutputStream(file));
                }
            }

            @Override // com.arasthel.asyncjob.AsyncJob.OnBackgroundJob
            public void doOnBackground() {
                try {
                    MainActivity.this.bg_layout.draw(canvas);
                    if (MainActivity.this.quoteEffect.getVisibility() == 0) {
                        MainActivity.this.quoteEffect.draw(canvas);
                    }
                    if (MainActivity.this.stripesEffect.getVisibility() == 0) {
                        MainActivity.this.stripesEffect.draw(canvas);
                    }
                    MainActivity.this.textContain.draw(canvas);
                    if (MainActivity.this.vignetteEffect.getVisibility() == 0) {
                        MainActivity.this.vignetteEffect.draw(canvas);
                    }
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.49.2
                        @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                        public void doInUIThread() {
                            MainActivity.this.setProgressMessage(progressDialog, MainActivity.this.getString(R.string.background_saving_image));
                        }
                    });
                    boolean z2Tmp = true;
                    final File whereToSave = getWhereToSave();
                    try {
                        saveBitmapToStorage(bitmap, whereToSave);
                    } catch (Throwable th) {
                        z2Tmp = false;
                    }
                    final boolean z2 = z2Tmp;
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.49.3
                        @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                        public void doInUIThread() {
                            doAfterDone();
                            if (z2) {
                                MainActivity.this.dismissExportDialog(export_image_dialogVar);
                                MainActivity.this.msg(MainActivity.this.getString(R.string.image_saved));
                                putInGalleryAndShare(whereToSave);
                                MainActivity.this.showInterstitial();
                            } else {
                                MainActivity.this.msg(MainActivity.this.getString(R.string.error_save_image));
                            }
                        }
                    });
                } catch (Throwable th2) {
                    AsyncJob.doOnMainThread(new AsyncJob.OnMainThreadJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.49.1
                        @Override // com.arasthel.asyncjob.AsyncJob.OnMainThreadJob
                        public void doInUIThread() {
                            MainActivity.this.msg(MainActivity.this.getString(R.string.rendering_problem_dims));
                            doAfterDone();
                        }
                    });
                }
            }
        });
    }

    Bundle fileJsonToBundle(FileInputStream fileInputStream) {
        try {
            BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(fileInputStream));
            StringBuilder sb = new StringBuilder();
            char[] cArr = new char[1024];
            int i;
            while ((i = bufferedReader.read(cArr)) > 0) {
                sb.append(cArr, 0, i);
            }
            return BundleJSONConverter.convertToBundle(new JSONObject(sb.toString()));
        } catch (Exception e2) {
            e2.printStackTrace();
            return null;
        }
    }

    Bundle fileJsonToBundle(String str) {
        try {
            return fileJsonToBundle(new FileInputStream(str));
        } catch (FileNotFoundException unused) {
            return null;
        }
    }

    void fontApplied() {
    }

    String[] getAvailableAutosaves() {
        String[] list;
        final String str = Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/autosave";
        try {
            list = new File(str).list(new FilenameFilter() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.18
                /* JADX WARN: Code duplicated, block: B:7:0x0032  */
                @Override // java.io.FilenameFilter
                public boolean accept(File file, String str2) {
                    boolean z;
                    if (file.isDirectory()) {
                        if (new File(str + File.separator + str2, "valid").exists()) {
                            z = true;
                        } else {
                            z = false;
                        }
                    } else {
                        z = false;
                    }
                    return z;
                }
            });
        } catch (Exception unused) {
            list = null;
        }
        if (list != null && list.length > 0) {
            Arrays.sort(list, Collections.reverseOrder());
        }
        return list;
    }

    public String getDeviceName() {
        return Build.MANUFACTURER + " | " + Build.MODEL + " |  , Android " + Build.VERSION.CODENAME + Build.VERSION.SDK_INT + ", Screen : " + Resources.getSystem().getDisplayMetrics().widthPixels + "x" + Resources.getSystem().getDisplayMetrics().heightPixels;
    }

    int getHeightFromMenu(PopupWindow popupWindow) {
        popupWindow.getContentView().measure(View.MeasureSpec.makeMeasureSpec(0, 0), View.MeasureSpec.makeMeasureSpec(0, 0));
        return popupWindow.getContentView().getMeasuredHeight();
    }

    int[] getMenuOffsetForLocation(PopupWindow popupWindow, Rect rect) {
        if (rect == null) {
            rect = new Rect();
        }
        int[] iArr = {rect.left, 0};
        int heightFromMenu = getHeightFromMenu(popupWindow);
        DisplayMetrics displayMetrics = new DisplayMetrics();
        getWindowManager().getDefaultDisplay().getMetrics(displayMetrics);
        if (rect.bottom + heightFromMenu <= displayMetrics.heightPixels) {
            iArr[1] = rect.bottom;
        } else {
            iArr[1] = rect.top - heightFromMenu;
        }
        return iArr;
    }

    Rect getTextStylesButtonRegion() {
        ControlsHolder controlsHolder = (ControlsHolder) getSupportFragmentManager().findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            return controlsHolder.getTextStylesButtonRegion();
        }
        return null;
    }

    public void gridOptionsClick(View view) {
        switch (view.getId()) {
            case R.id.grid_add_h /* 2131230960 */:
                this.gridPanel.addHorizontal();
                break;
            case R.id.grid_add_v /* 2131230961 */:
                this.gridPanel.addVertical();
                break;
            case R.id.grid_pos /* 2131230963 */:
                askPositionGrid();
                break;
            case R.id.grid_rem /* 2131230964 */:
                this.gridPanel.remMarker();
                break;
            case R.id.grid_reset /* 2131230965 */:
                askResetGrid();
                break;
            case R.id.grid_settings /* 2131230967 */:
                GridPanel gridPanel = this.gridPanel;
                gridPanel.toggleSelection(!gridPanel.selectionEnabled);
                break;
            case R.id.grid_snap /* 2131230968 */:
                GridPanel gridPanel2 = this.gridPanel;
                gridPanel2.setSnap(!gridPanel2.snapEnabled);
                break;
        }
    }

    @Override // com.imaginstudio.imagetools.pixellab.GridPanel.OnGridUpdated
    public void gridSelectionToggled(boolean z) {
        findViewById(R.id.grid_setting_holder).setVisibility(z ? 0 : 8);
        findViewById(R.id.grid_settings).setSelected(z);
    }

    @Override // com.imaginstudio.imagetools.pixellab.GridPanel.OnGridUpdated
    public void gridSnapToggled(boolean z) {
        findViewById(R.id.grid_snap).setSelected(z);
    }

    @Override // com.imaginstudio.imagetools.pixellab.GridPanel.OnGridUpdated
    public void gridToggled(boolean z) {
        findViewById(R.id.action_grid).setSelected(z);
        findViewById(R.id.grid_float_panel).setVisibility(z ? 0 : 8);
    }

    public boolean hasBitmapBg() {
        return this.usedImage.getType() == 4;
    }

    void hideLayers() {
        this.layersLayout.animate().x(this.layersLayoutWidth * (-1.0f)).setDuration(200L).alpha(0.0f).setListener(new Animator.AnimatorListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.48
            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationCancel(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationEnd(Animator animator) {
                MainActivity.this.layersLayout.setVisibility(4);
                MainActivity.this.layersHolder.disable();
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationRepeat(Animator animator) {
            }

            @Override // android.animation.Animator.AnimatorListener
            public void onAnimationStart(Animator animator) {
            }
        }).start();
    }

    public boolean isOptionExpandOpen() {
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        return (supportFragmentManager.getBackStackEntryCount() == 0 || supportFragmentManager.findFragmentByTag("option_expand") == null) ? false : true;
    }

    public void layersSelectClick(View view) {
        if (view.getId() == R.id.layers_layout_selection) {
            this.layersHolder.toggleSelectionMode();
            if (this.layersHolder.isSelectionMode()) {
                findViewById(R.id.layers_layout_delete).setVisibility(0);
                findViewById(R.id.layers_layout_edit).setVisibility(0);
                findViewById(R.id.layers_layout_merge).setVisibility(8);
                ((ImageButton) findViewById(R.id.layers_layout_selection)).setImageResource(R.drawable.layers_select_done);
                return;
            }
            findViewById(R.id.layers_layout_delete).setVisibility(8);
            findViewById(R.id.layers_layout_edit).setVisibility(8);
            findViewById(R.id.layers_layout_merge).setVisibility(8);
            ((ImageButton) findViewById(R.id.layers_layout_selection)).setImageResource(R.drawable.layers_select_start);
            return;
        }
        final ArrayList<String> selectedReferences = this.layersHolder.getSelectedReferences();
        if (selectedReferences.size() <= 0) {
            Toast.makeText(getApplicationContext(), R.string.no_selection, 0).show();
        }
        switch (view.getId()) {
            case R.id.layers_layout_delete /* 2131231012 */:
                this.history.startGrouping();
                this.textContain.removeObjectsByReferences(selectedReferences);
                this.history.endGrouping();
                break;
            case R.id.layers_layout_edit /* 2131231013 */:
                updateQuickMultipleMenu(selectedReferences);
                int[] iArr = {0, 0};
                view.getLocationInWindow(iArr);
                PopupWindow popupWindow = this.quickMultipleMenu;
                popupWindow.showAtLocation(view, 0, iArr[0], iArr[1] - getHeightFromMenu(popupWindow));
                break;
            case R.id.layers_layout_merge /* 2131231015 */:
                promptMergeSelected(selectedReferences);
                break;
        }
    }

    void promptMergeSelected(final ArrayList<String> selectedReferences) {
        if (selectedReferences == null || selectedReferences.size() <= 1) {
            msg(getString(R.string.merge_one_object));
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getString(R.string.confirm_operation));
        builder.setMessage(getString(R.string.merge_layers));
        builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
        builder.setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.78
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.this.history.startGrouping();
                MainActivity.this.textContain.mergeObjects(selectedReferences);
                MainActivity.this.history.endGrouping();
                if (MainActivity.this.layersHolder != null && MainActivity.this.layersHolder.isSelectionMode()) {
                    MainActivity.this.findViewById(R.id.layers_layout_selection).performClick();
                }
            }
        });
        builder.show();
    }

    void wireQuickMultipleMenu(final PopupWindow popupWindow) {
        if (popupWindow == null || popupWindow.getContentView() == null) {
            return;
        }
        View content = popupWindow.getContentView();
        int tint = Color.parseColor("#6f6f6f");
        ImageView groupIcon = (ImageView) content.findViewById(R.id.multi_group_icon);
        ImageView ungroupIcon = (ImageView) content.findViewById(R.id.multi_ungroup_icon);
        ImageView mergeIcon = (ImageView) content.findViewById(R.id.multi_merge_icon);
        if (groupIcon != null) {
            groupIcon.setColorFilter(tint, PorterDuff.Mode.SRC_ATOP);
        }
        if (ungroupIcon != null) {
            ungroupIcon.setColorFilter(tint, PorterDuff.Mode.SRC_ATOP);
        }
        if (mergeIcon != null) {
            mergeIcon.setColorFilter(tint, PorterDuff.Mode.SRC_ATOP);
        }

        View groupRow = content.findViewById(R.id.multi_group_row);
        if (groupRow != null) {
            groupRow.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.MultiGroupListener
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (popupWindow.isShowing()) {
                        popupWindow.dismiss();
                    }
                    ArrayList<String> refs = MainActivity.this.layersHolder.getSelectedReferences();
                    if (refs.size() >= 2) {
                        MainActivity.this.textContain.groupObjects(refs);
                        MainActivity.this.findViewById(R.id.layers_layout_selection).performClick();
                    } else {
                        MainActivity.this.msg(MainActivity.this.getString(R.string.no_selection));
                    }
                }
            });
        }

        View ungroupRow = content.findViewById(R.id.multi_ungroup_row);
        if (ungroupRow != null) {
            ungroupRow.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.MultiUngroupListener
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (popupWindow.isShowing()) {
                        popupWindow.dismiss();
                    }
                    ArrayList<String> refs = MainActivity.this.layersHolder.getSelectedReferences();
                    if (!refs.isEmpty()) {
                        MainActivity.this.textContain.ungroupObjects(refs);
                        MainActivity.this.findViewById(R.id.layers_layout_selection).performClick();
                    }
                }
            });
        }

        View mergeRow = content.findViewById(R.id.multi_merge_row);
        if (mergeRow != null) {
            mergeRow.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.MultiMergeListener
                @Override // android.view.View.OnClickListener
                public void onClick(View view) {
                    if (popupWindow.isShowing()) {
                        popupWindow.dismiss();
                    }
                    ArrayList<String> refs = MainActivity.this.layersHolder.getSelectedReferences();
                    MainActivity.this.promptMergeSelected(refs);
                }
            });
        }
    }

    void updateQuickMultipleMenu(ArrayList<String> selectedReferences) {
        if (this.quickMultipleMenu == null || this.quickMultipleMenu.getContentView() == null) {
            return;
        }
        View content = this.quickMultipleMenu.getContentView();
        boolean canGroup = this.textContain != null && this.textContain.canGroupSelection(selectedReferences);
        boolean canUngroup = this.textContain != null && this.textContain.hasGroupedInSelection(selectedReferences);
        boolean canMerge = selectedReferences != null && selectedReferences.size() >= 2;

        View divider = content.findViewById(R.id.multi_actions_divider);
        View groupRow = content.findViewById(R.id.multi_group_row);
        View ungroupRow = content.findViewById(R.id.multi_ungroup_row);
        View mergeRow = content.findViewById(R.id.multi_merge_row);

        if (groupRow != null) {
            groupRow.setVisibility(canGroup ? View.VISIBLE : View.GONE);
        }
        if (ungroupRow != null) {
            ungroupRow.setVisibility(canUngroup ? View.VISIBLE : View.GONE);
        }
        if (mergeRow != null) {
            mergeRow.setVisibility(canMerge ? View.VISIBLE : View.GONE);
        }
        if (divider != null) {
            divider.setVisibility((canGroup || canUngroup || canMerge) ? View.VISIBLE : View.GONE);
        }
    }

    public void loadPresetFromAsset(final String str) {
        final Runnable runnable = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.50
            @Override // java.lang.Runnable
            public void run() {
                JSONObject jSONObject = null;
                try {
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(MainActivity.this.getAssets().open(str + "/data.plab")));
                    StringBuilder sb = new StringBuilder();
                    char[] cArr = new char[1024];
                    int i;
                    while ((i = bufferedReader.read(cArr)) > 0) {
                        sb.append(cArr, 0, i);
                    }
                    jSONObject = new JSONObject(sb.toString());
                } catch (IOException | JSONException e2) {
                    e2.printStackTrace();
                }
                try {
                    Bundle bundleConvertToBundle = BundleJSONConverter.convertToBundle(jSONObject);
                    if (bundleConvertToBundle != null) {
                        MainActivity.this.layersHolder.disable();
                        MainActivity.this.enableLayers(false);
                        MainActivity.this.textContain.resetAll();
                        MainActivity.this.clearHistory();
                        MainActivity.this.setScreenContent(bundleConvertToBundle);
                        MainActivity.this.updateBackground(false);
                        if (MainActivity.this.zoomWidget != null) {
                            MainActivity.this.zoomWidget.resetZoom(true);
                        }
                    }
                } catch (JSONException e3) {
                    e3.printStackTrace();
                }
            }
        };
        if (!doneSomething()) {
            runnable.run();
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getString(R.string.operation_confirmation));
        builder.setMessage(getString(R.string.confirmation_apply_preset));
        builder.setPositiveButton(getApplicationContext().getString(android.R.string.yes), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.51
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                runnable.run();
            }
        });
        builder.setNegativeButton(getApplicationContext().getString(android.R.string.no), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    public void loadPresetFromFile(final String str, boolean z) {
        final Runnable runnable = new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.52
            @Override // java.lang.Runnable
            public void run() {
                MainActivity mainActivity = MainActivity.this;
                Bundle bundleDoOpOnBundleRes = mainActivity.doOpOnBundleRes(mainActivity.fileJsonToBundle(str + "/data.plab"), str, ResOp.fixAbsolute);
                if (bundleDoOpOnBundleRes != null) {
                    MainActivity.this.layersHolder.disable();
                    MainActivity.this.enableLayers(false);
                    MainActivity.this.textContain.resetAll();
                    MainActivity.this.clearHistory();
                    if (!str.contains("/autosave/")) {
                        bundleDoOpOnBundleRes.putString("projectDir", str);
                    }
                    MainActivity.this.setScreenContent(bundleDoOpOnBundleRes);
                    MainActivity.this.updateBackground(false);
                    if (MainActivity.this.zoomWidget != null) {
                        MainActivity.this.zoomWidget.resetZoom(true);
                    }
                }
            }
        };
        if (!doneSomething() || !z) {
            runnable.run();
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getString(R.string.operation_confirmation));
        builder.setMessage(getString(R.string.confirmation_apply_preset));
        builder.setPositiveButton(getApplicationContext().getString(android.R.string.yes), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.53
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                runnable.run();
            }
        });
        builder.setNegativeButton(getApplicationContext().getString(android.R.string.no), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    void loadQuickMenus() {
        createMainMenu();
        createAddNewMenu();
        createSaveMenu();
        ViewGroup viewGroup = (ViewGroup) getLayoutInflater().inflate(R.layout.quick_edit_text, (ViewGroup) null);
        addClickListenersTo(viewGroup, History.ComponentType.text);
        this.quickTextMenu = new PopupWindow(this);
        this.quickTextMenu.setContentView(viewGroup);
        this.quickTextMenu.setWidth(-2);
        this.quickTextMenu.setHeight(-2);
        this.quickTextMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.quickTextMenu.setFocusable(true);
        wireQuickClipRow(this.quickTextMenu);
        ViewGroup viewGroup2 = (ViewGroup) getLayoutInflater().inflate(R.layout.quick_edit_shape, (ViewGroup) null);
        addClickListenersTo(viewGroup2, History.ComponentType.shape);
        this.quickShapeMenu = new PopupWindow(this);
        this.quickShapeMenu.setContentView(viewGroup2);
        this.quickShapeMenu.setWidth(-2);
        this.quickShapeMenu.setHeight(-2);
        this.quickShapeMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.quickShapeMenu.setFocusable(true);
        wireQuickClipRow(this.quickShapeMenu);
        ViewGroup viewGroup3 = (ViewGroup) getLayoutInflater().inflate(R.layout.quick_edit_multiple, (ViewGroup) null);
        addClickListenersTo(viewGroup3, History.ComponentType.multiple);
        this.quickMultipleMenu = new PopupWindow(this);
        this.quickMultipleMenu.setContentView(viewGroup3);
        this.quickMultipleMenu.setWidth(-2);
        this.quickMultipleMenu.setHeight(-2);
        this.quickMultipleMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.quickMultipleMenu.setFocusable(true);
        wireQuickMultipleMenu(this.quickMultipleMenu);
        ViewGroup viewGroup4 = (ViewGroup) getLayoutInflater().inflate(R.layout.text_style_popup, (ViewGroup) null);
        addClickListenersTo(viewGroup4, History.ComponentType.text);
        this.textStylesMenu = new PopupWindow(this);
        this.textStylesMenu.setContentView(viewGroup4);
        this.textStylesMenu.setWidth(-2);
        this.textStylesMenu.setHeight(-2);
        this.textStylesMenu.setBackgroundDrawable(ContextCompat.getDrawable(getApplicationContext(), R.drawable.quick_edit_bg));
        this.textStylesMenu.setFocusable(true);
    }

    void makePremium(boolean z) {
        appDefault.isPremium = z;
        this.mainMenu.toggleProItems(!z);
    }

    void maximizeLayers() {
        this.minimizedLayersForAction = false;
        if (this.layersLayout.getVisibility() == 0) {
            this.layersLayout.animate().x(0.0f).alpha(1.0f).setDuration(200L).setListener(null).start();
        }
    }

    void minimizeLayers() {
        if (this.layersLayout.getVisibility() == 0) {
            this.layersLayout.animate().x((this.layersLayoutWidth - this.layersHandle.getWidth()) * (-1.0f)).setDuration(200L).alpha(0.5f).setListener(null).start();
            this.minimizedLayersForAction = true;
        }
    }

    public void msg(int i) {
        Toast.makeText(getApplicationContext(), i, 0).show();
    }

    public void msg(String str) {
        Toast.makeText(getApplicationContext(), str, 0).show();
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void objectTouch() {
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onActivityResult(final int i, final int i2, final Intent intent) {
        super.onActivityResult(i, i2, intent);
        if (i2 != 0) {
            if (intent != null || (this.mCurrentPhotoFile != null && i == 16)) {
                this.textContain.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.39
                    @Override // java.lang.Runnable
                    public void run() {
                        try {
                            MainActivity.this.activityResultLogic(i, i2, intent);
                        } catch (Throwable th) {
                            th.printStackTrace();
                        }
                    }
                });
            }
        }
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void onBackPressed() {
        if (getSupportFragmentManager().getBackStackEntryCount() == 0) {
            new AlertDialog.Builder(this).setMessage(R.string.exit_confirm).setTitle(R.string.confirm_operation).setNegativeButton(android.R.string.no, (DialogInterface.OnClickListener) null).setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.3
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.tinydb.putBoolean(MainActivity.EXITED_BY_USER, true);
                    MainActivity.super.onBackPressed();
                }
            }).show();
            return;
        }
        if (this.currentAction >= 0) {
            super.onBackPressed();
            return;
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(getString(R.string.operation_confirmation));
        builder.setMessage(R.string.confirm_stop_op);
        builder.setPositiveButton(getApplicationContext().getString(android.R.string.yes), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i) {
                MainActivity.super.onBackPressed();
            }
        });
        builder.setNegativeButton(getApplicationContext().getString(android.R.string.no), (DialogInterface.OnClickListener) null);
        builder.show();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    protected void onCreate(Bundle bundle) {
        try {
            supportRequestWindowFeature(1);
            getWindow().setFlags(1024, 1024);
        } catch (Exception unused) {
        }
        Bundle state = getState(bundle);
        deleteAppFiles();
        super.onCreate(state);
        if (state != null) {
            this.mCurrentPhotoFile = (File) state.getSerializable("currPath");
        }
        this.tinydb = new TinyDB(getApplicationContext());
        this.exitedByUser = this.tinydb.getBoolean(EXITED_BY_USER, true);
        if (state != null && !state.getBoolean(appStateConstants.INVALID_BUNDLE)) {
            this.instanceState = state;
        } else if (this.exitedByUser) {
            AsyncJob.doInBackground(new AsyncJob.OnBackgroundJob() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.5
                @Override // com.arasthel.asyncjob.AsyncJob.OnBackgroundJob
                public void doOnBackground() {
                    MainActivity.trimCache();
                }
            });
        }
        this.rsc = getResources();
        setContentView(R.layout.activity_main);
        this.toolsPanel = findViewById(R.id.toolsPanel);
        this.topBar = findViewById(R.id.main_topBar);
        this.exitFScreen = findViewById(R.id.exit_fscreen);
        this.exitFScreen.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.6
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.toggleFullscreen();
            }
        });
        ImageButton imageButton = (ImageButton) findViewById(R.id.quick_delete_action);
        ImageButton imageButton2 = (ImageButton) findViewById(R.id.quick_edit_action);
        imageButton.setColorFilter(ContextCompat.getColor(getApplicationContext(), R.color.actionbar_color));
        imageButton2.setColorFilter(ContextCompat.getColor(getApplicationContext(), R.color.actionbar_color));
        imageButton.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.7
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.deleteCurrObject();
            }
        });
        loadQuickMenus();
        imageButton2.setOnClickListener(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.8
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                History.ComponentType currentSelectedType = MainActivity.this.textContain.getCurrentSelectedType();
                if (currentSelectedType == null) {
                    return;
                }
                if (currentSelectedType == History.ComponentType.text && MainActivity.this.quickTextMenu != null) {
                    MainActivity.this.updateQuickClipRow(MainActivity.this.quickTextMenu, MainActivity.this.textContain.getCurrentText());
                    MainActivity.this.quickTextMenu.showAsDropDown(view);
                } else {
                    if (currentSelectedType != History.ComponentType.shape || MainActivity.this.quickShapeMenu == null) {
                        return;
                    }
                    MainActivity.this.updateQuickClipRow(MainActivity.this.quickShapeMenu, MainActivity.this.textContain.getCurrentShape());
                    MainActivity.this.quickShapeMenu.showAsDropDown(view);
                }
            }
        });
        this.content = (LinearLayout) findViewById(R.id.content);
        this.workingArea = (FrameLayout) findViewById(R.id.workingArea);
        this.previewPanel = (RelativeLayout) findViewById(R.id.previewPanel);
        this.previewContainer = findViewById(R.id.preview);
        this.bg_layout = (BackgroundImageHolder) findViewById(R.id.bg_holder);
        this.usedImage = new CurrImage(1, 1, -1);
        this.bg_layout.setUsedImage(this.usedImage);
        this.textContain = new textContainer(getApplicationContext());
        this.zoomWidget = (ZoomWidget) findViewById(R.id.zoom_widget);
        ZoomWidget zoomWidget = this.zoomWidget;
        if (zoomWidget != null) {
            zoomWidget.setChild(this.workingArea);
        }
        updateUndoButtonEnabled(false);
        this.zoomButton = (ZoomButton) findViewById(R.id.zoom_button);
        this.zoomWidget.setNotifyOnChange(this.zoomButton);
        this.zoomButton.setZoomListener(new ZoomButton.OnZoomEvent() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.9
            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.OnZoomEvent
            public void zoomReset() {
                MainActivity.this.zoomWidget.resetZoom(false);
            }

            @Override // com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton.OnZoomEvent
            public void zoomToggle(boolean z) {
                MainActivity.this.zoomWidget.toggleZoom(z);
            }
        });
        helperClass = new displayInfo(this.workingArea, this.zoomWidget);
        helperClass.setLayerHolderScroll((ScrollView) findViewById(R.id.layers_holder_scroll));
        helperClass.setTextContain(this.textContain);
        helperClass.setBgLayout(this.bg_layout);
        this.layersHolder = (LayersHolder) findViewById(R.id.layers_holder);
        this.layersHolder.setButtonsListener(this);
        this.textContain.setLayersListener(this.layersHolder);
        this.layersLayout = (LinearLayout) findViewById(R.id.layers_layout);
        this.layersHandle = (ImageButton) findViewById(R.id.layers_layout_handle);
        ImageButton imageButton3 = this.layersHandle;
        if (imageButton3 != null) {
            imageButton3.setOnTouchListener(this.layerHandleListener);
        }
        this.layersLayoutWidth = getResources().getDimension(R.dimen.layers_layout_width);
        this.bezierPanel = new BezierPanel(getApplicationContext());
        this.zoomWidget.addListener(this.bezierPanel);
        this.arrowPanel = new ArrowPanel(getApplicationContext());
        this.gridPanel = new GridPanel(getApplicationContext());
        this.gridPanel.setControlsListener(this);
        this.gridPanel.setVisibility(8);
        helperClass.setGridPanel(this.gridPanel);
        this.drawingPanel = new DrawingPanel(getApplicationContext(), ViewCompat.MEASURED_STATE_MASK, 10);
        this.perspectiveTool = new PerspectiveTool(getApplicationContext());
        this.colorPickerTool = new ColorPickerTool(getApplicationContext());
        this.shapesCreatorTool = new ShapesCreator(getApplicationContext());
        this.bezierPanel.setVisibility(8);
        this.arrowPanel.setVisibility(8);
        this.drawingPanel.setVisibility(8);
        this.shapesCreatorTool.setVisibility(8);
        this.perspectiveTool.disable();
        this.colorPickerTool.disable();
        this.workingArea.addView(this.textContain, new FrameLayout.LayoutParams(-1, -1));
        this.workingArea.addView(this.bezierPanel);
        this.workingArea.addView(this.arrowPanel);
        this.workingArea.addView(this.drawingPanel);
        this.workingArea.addView(this.shapesCreatorTool);
        this.workingArea.addView(this.perspectiveTool);
        this.workingArea.addView(this.colorPickerTool);
        this.vignetteEffect = new vignette_fg(getApplicationContext());
        this.vignetteEffect.setVisibility(8);
        this.quoteEffect = (noise_bg) findViewById(R.id.noise);
        this.stripesEffect = (stripes_bg) findViewById(R.id.stripes);
        this.autoSaveHandler = new Handler();
        this.workingArea.addView(this.vignetteEffect, new FrameLayout.LayoutParams(-1, -1));
        this.workingArea.addView(this.gridPanel);
        this.selectSubjectController = new SelectSubjectController(this, this.workingArea);
        commonFuncs.setAppCacheDir(getCacheDir());
        FragmentManager supportFragmentManager = getSupportFragmentManager();
        FragmentTransaction fragmentTransactionBeginTransaction = supportFragmentManager.beginTransaction();
        this.fragmentTools = new ControlsHolder();
        Bundle bundle2 = new Bundle(1);
        if (state != null) {
            bundle2.putInt("currTab", state.getInt("currTab"));
        }
        this.fragmentTools.setArguments(bundle2);
        ControlsHolder controlsHolder = (ControlsHolder) supportFragmentManager.findFragmentByTag("fragment_tools");
        optionExpand optionexpand = (optionExpand) supportFragmentManager.findFragmentByTag("option_expand");
        if (controlsHolder != null) {
            fragmentTransactionBeginTransaction.remove(controlsHolder);
        }
        if (optionexpand != null) {
            fragmentTransactionBeginTransaction.remove(optionexpand);
        }
        fragmentTransactionBeginTransaction.add(R.id.toolsPanel, this.fragmentTools, "fragment_tools");
        try {
            fragmentTransactionBeginTransaction.commitAllowingStateLoss();
        } catch (Exception e) {
            e.printStackTrace();
        }
        this.usedImage.setChangeListener(new CurrImage.OnChangeListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.10
            @Override // com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage.OnChangeListener
            public void typeChanged(int i) {
                MainActivity.this.fragmentTools.informBgTypeChanged(i == 4);
            }
        });
        this.textContain.setSelectionListener(this);
        this.content.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.11
            @Override // java.lang.Runnable
            public void run() {
                if (MainActivity.this.instanceState == null) {
                    Intent intent = MainActivity.this.getIntent();
                    String action = intent.getAction();
                    String type = intent.getType();
                    if (("android.intent.action.SEND".equals(action) || "android.intent.action.EDIT".equals(action) || "android.intent.action.VIEW".equals(action)) && type != null && type.startsWith("image/")) {
                        MainActivity.this.applyBlankPreset();
                        MainActivity.this.handleImageReceiveFromOtherApp(intent, action);
                    } else {
                        MainActivity.this.applyDefaultPreset();
                    }
                } else {
                    MainActivity mainActivity = MainActivity.this;
                    mainActivity.setScreenContent(mainActivity.instanceState);
                    MainActivity.this.updateBackground(false);
                    MainActivity.this.history.fromBundle(MainActivity.this.instanceState.getBundle(appStateConstants.HISTORY_UNDO));
                }
                MainActivity.this.workingArea.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.11.1
                    @Override // java.lang.Runnable
                    public void run() {
                        MainActivity.this.doneLoadingContent();
                    }
                });
            }
        });
        checkPermissionsAndDo(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.-$$Lambda$FMtpQF5icsoQmXYlK3wcFYJPank
            @Override // java.lang.Runnable
            public final void run() {
                MainActivity.this.presetsChanged();
            }
        });
        makePremium(true);
        this.mContext = this;
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.menu_main, menu);
        return true;
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        super.onDestroy();
        stopAutoSave();
        if (this.selectSubjectController != null) {
            this.selectSubjectController.destroy();
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks2
    public void onTrimMemory(int level) {
        super.onTrimMemory(level);
        if (this.selectSubjectController != null
                && level >= ComponentCallbacks2.TRIM_MEMORY_RUNNING_LOW) {
            this.selectSubjectController.onMemoryPressure();
        }
    }

    @Override // android.app.Activity, android.content.ComponentCallbacks
    public void onLowMemory() {
        super.onLowMemory();
        if (this.selectSubjectController != null) {
            this.selectSubjectController.onMemoryPressure();
        }
    }

    @Override // android.support.v7.app.AppCompatActivity, android.app.Activity, android.view.KeyEvent.Callback
    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 82) {
            return super.onKeyDown(i, keyEvent);
        }
        View viewFindViewById = findViewById(R.id.action_menu);
        if (viewFindViewById != null && !this.hiddenNonModal) {
            viewFindViewById.performClick();
        }
        return true;
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onObjectZChanged(String str, int i) {
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        super.onPause();
        stopAutoSave();
    }

    @Override // android.app.Activity
    protected void onRestoreInstanceState(Bundle bundle) {
        super.onRestoreInstanceState(bundle);
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        super.onResume();
        startAutoSave();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.support.v4.app.SupportActivity, android.app.Activity
    public void onSaveInstanceState(Bundle bundle) {
        Bundle bundle2 = Build.VERSION.SDK_INT >= 24 ? new Bundle() : bundle;
        Bundle bundle3 = this.instanceState;
        if (bundle3 != null) {
            bundle2.putAll(bundle3);
        } else if (this.loadedContent) {
            putStateInBundle(bundle2);
            putUiStateInBundle(bundle2);
            bundle2.putSerializable("currPath", this.mCurrentPhotoFile);
            bundle2.putBundle(appStateConstants.HISTORY_UNDO, this.history.saveToBundle());
        } else {
            bundle2.putBoolean(appStateConstants.INVALID_BUNDLE, true);
        }
        saveState(bundle2, bundle);
        super.onSaveInstanceState(bundle);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onShapeCreate(String str) {
        this.history.addObjectCreation(str, History.ComponentType.shape);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onShapeDelete(Bundle bundle, int i, String str) {
        this.history.addObjectDeletion(bundle, i, str, History.ComponentType.shape);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onShapeGeometryChanged(Bundle bundle, String str) {
        this.history.addAction(bundle, HistoryType.shape_action, str);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onShapeSelectionChanged(boolean z, int i) {
        this.fragmentTools.informShapeSelectionChanged(z, i);
        doneEditing();
        toggleQuickActions(z);
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    public void onStart() {
        super.onStart();
        startAutoSave();
    }

    @Override // android.support.v7.app.AppCompatActivity, android.support.v4.app.FragmentActivity, android.app.Activity
    public void onStop() {
        super.onStop();
        stopAutoSave();
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onTextCreate(String str) {
        this.history.addObjectCreation(str, History.ComponentType.text);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onTextDelete(Bundle bundle, int i, String str) {
        this.history.addObjectDeletion(bundle, i, str, History.ComponentType.text);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onTextDoubleTap() {
        doActionFor(3);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onTextGeometryChanged(Bundle bundle, String str) {
        this.history.addAction(bundle, HistoryType.text_action, str);
    }

    @Override // com.imaginstudio.imagetools.pixellab.textContainer.OnSelectionChangedListener
    public void onTextSelectionChanged(boolean z) {
        this.fragmentTools.informTextSelectionChanged(z);
        doneEditing();
        toggleQuickActions(z);
    }

    void openAutoSaveDialog() {
        final String str = Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/autosave";
        final String[] list = new File(str).list(new FilenameFilter() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.45
            /* JADX WARN: Code duplicated, block: B:7:0x0031  */
            @Override // java.io.FilenameFilter
            public boolean accept(File file, String str2) {
                boolean z;
                if (file.isDirectory()) {
                    if (new File(str + File.separator + str2, "valid").exists()) {
                        z = true;
                    } else {
                        z = false;
                    }
                } else {
                    z = false;
                }
                return z;
            }
        });
        if (list == null || list.length == 0) {
            msg(getString(R.string.no_autosave));
            return;
        }
        Arrays.sort(list, Collections.reverseOrder());
        String[] strArr = new String[list.length];
        for (int i = 0; i < list.length; i++) {
            strArr[i] = getDate(Long.parseLong(list[i]) * 1000);
        }
        AlertDialog.Builder builder = new AlertDialog.Builder(this);
        builder.setTitle(R.string.available_autosaves);
        builder.setItems(strArr, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.46
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, final int i2) {
                AlertDialog.Builder builder2 = new AlertDialog.Builder(MainActivity.this);
                builder2.setTitle(R.string.confirm_operation);
                builder2.setMessage(R.string.confirm_recover);
                builder2.setPositiveButton(android.R.string.yes, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.46.1
                    @Override // android.content.DialogInterface.OnClickListener
                    public void onClick(DialogInterface dialogInterface2, int i3) {
                        MainActivity.this.loadPresetFromFile(str + File.separator + list[i2], false);
                    }
                });
                builder2.setNegativeButton(android.R.string.no, (DialogInterface.OnClickListener) null);
                builder2.show();
            }
        });
        builder.create().show();
    }

    public void optionExpandCancelAction() {
        optionExpand optionexpand = (optionExpand) getSupportFragmentManager().findFragmentByTag("option_expand");
        if (optionexpand != null) {
            optionexpand.doCancelAction();
        }
    }

    void pickGalleryImage(final int i) {
        checkPermissionsAndDo(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.31
            @Override // java.lang.Runnable
            public void run() {
                MainActivity.this.doPickGalleryImage(i);
            }
        });
    }

    public void pickNewTexture(boolean z) {
        pickGalleryImage(z ? 45 : 19);
    }

    public void presetsChanged() {
        ControlsHolder controlsHolder = (ControlsHolder) getSupportFragmentManager().findFragmentByTag("fragment_tools");
        if (controlsHolder != null) {
            controlsHolder.informPresetsChanged();
        }
    }

    public void putStateInBundle(Bundle bundle) {
        this.textContain.bundleObjects(bundle);
        bundle.putString(appStateConstants.OBJECTS_SELECTED_REFERENCE, this.textContain.getSelectedReference());
    }

    void quoteOpened() {
        if (this.openedQuotes) {
            showInterstitial();
        }
        this.openedQuotes = !this.openedQuotes;
    }

    public void recreatePreview(Bundle bundle) {
        this.textContain.recreateObjects(bundle.getBundle(appStateConstants.OBJECTS_BUNDLE), bundle.getStringArrayList(appStateConstants.OBJECTS_IDS));
        String string = bundle.getString(appStateConstants.OBJECTS_SELECTED_REFERENCE);
        if (string == null) {
            int i = bundle.getInt(appStateConstants.SHAPES_SELECTED_ID);
            int i2 = bundle.getInt(appStateConstants.TEXTS_SELECTED_ID);
            if (i == 0 && i2 == 0) {
                this.textContain.selectShapeId(-1);
                this.textContain.selectTextId(-1);
            } else {
                this.textContain.selectShapeId(i);
                this.textContain.selectTextId(i2);
            }
        } else if (string.equals("0")) {
            this.textContain.selectShapeId(-1);
            this.textContain.selectTextId(-1);
        } else {
            this.textContain.selectByReference(string);
        }
        toggleQuickActions((this.textContain.curr_id == -1 && this.textContain.curr_id_shape == -1) ? false : true);
    }

    public void recreatePreviewBg(Bundle bundle) {
        if (bundle != null) {
            int i = bundle.getInt(appStateConstants.BG_TYPE, 1);
            int i2 = bundle.getInt(appStateConstants.BG_WIDTH, 1);
            int i3 = bundle.getInt(appStateConstants.BG_HEIGHT, 1);
            int i4 = bundle.getInt(appStateConstants.BG_COLOR, -1);
            String string = bundle.getString(appStateConstants.BG_GRADIENT_V2);
            GradientMaker.GradientFill gradientFill = string == null ? new GradientMaker.GradientFill(bundle.getInt(appStateConstants.BG_GRADIENT_TYPE, 1), bundle.getInt(appStateConstants.BG_GRADIENT_START, -3355444), bundle.getInt(appStateConstants.BG_GRADIENT_END, -12303292)) : new GradientMaker.GradientFill(string);
            int i5 = bundle.getInt(appStateConstants.BG_ROTATION, 0);
            if (bundle.getBoolean(appStateConstants.BG_PHOTO_V2)) {
                ImageSource imageSource = new ImageSource(bundle.getBundle(appStateConstants.BG_PHOTO_SRC));
                CropInfo cropInfo = new CropInfo(bundle.getBundle(appStateConstants.BG_PHOTO_CROP));
                this.usedImage.setOptions(imageSource, i4, gradientFill, i, i2, i3, bundle.getInt(appStateConstants.BG_ACTUAL_WIDTH), bundle.getInt(appStateConstants.BG_ACTUAL_HEIGHT), bundle.getBoolean(appStateConstants.BG_PHOTO_FORCED_DIM), i5, cropInfo.getPortion(), cropInfo.isCircular(), cropInfo.isFlipH(), cropInfo.isFlipV());
            } else {
                this.usedImage.setOptions(bundle.getString(appStateConstants.BG_PHOTO_PATH), i4, gradientFill, i, i2, i3, i5);
            }
            this.vignetteEffect.setVignetteColor(bundle.getInt(appStateConstants.EFFECT_VIGNETTE_COLOR, ViewCompat.MEASURED_STATE_MASK));
            this.vignetteEffect.setVignetteAlpha(bundle.getInt(appStateConstants.EFFECT_VIGNETTE_ALPHA, 170));
            this.quoteEffect.setNumberToRepeat(bundle.getInt(appStateConstants.EFFECT_NOISE_VAL2, 7));
            this.quoteEffect.setEffectAlpha(bundle.getInt(appStateConstants.EFFECT_NOISE_ALPHA, 50));
            this.stripesEffect.setEffectAlpha(bundle.getInt(appStateConstants.EFFECT_STRIPES_ALPHA, 90));
            this.stripesEffect.setNumberToRepeat(bundle.getInt(appStateConstants.EFFECT_STRIPES_VAL2, 10));
            boolean z = bundle.getBoolean(appStateConstants.EFFECT_VIGNETTE_ENABLED, false);
            boolean z2 = bundle.getBoolean(appStateConstants.EFFECT_NOISE_ENABLED, false);
            boolean z3 = bundle.getBoolean(appStateConstants.EFFECT_STRIPES_ENABLED, false);
            this.vignetteEffect.setVisibility(z ? 0 : 8);
            this.quoteEffect.setVisibility(z2 ? 0 : 8);
            this.stripesEffect.setVisibility(z3 ? 0 : 8);
            this.bg_layout.setEffectsNoUpdate(bundle.getInt(appStateConstants.EFFECT_BRIGHTNESS_VAL, 0), bundle.getInt(appStateConstants.EFFECT_CONTRAST_VAL, 0), bundle.getInt(appStateConstants.EFFECT_SATURATION_VAL, 0), bundle.getInt(appStateConstants.EFFECT_HUE_VAL, 0));
        }
    }

    public void removePreset(String str) {
        commonFuncs.putEmptyFileHere(new File(str), "deleted");
    }

    public Bitmap saveAPreview() {
        if (!helperClass.safetyCheck()) {
            return Bitmap.createBitmap(1, 1, Bitmap.Config.RGB_565);
        }
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(helperClass.getContainerWidth(), helperClass.getContainerHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas();
        canvas.setBitmap(bitmapCreateBitmap);
        this.workingArea.draw(canvas);
        float fMin = Math.min(256.0f / bitmapCreateBitmap.getWidth(), 256.0f / bitmapCreateBitmap.getHeight());
        return Bitmap.createScaledBitmap(bitmapCreateBitmap, (int) (bitmapCreateBitmap.getWidth() * fMin), (int) (fMin * bitmapCreateBitmap.getHeight()), true);
    }

    public void saveCurrBgState() {
        Bundle bundle = new Bundle();
        putUiStateInBundle(bundle);
        this.history.addAction(bundle, HistoryType.bg_action, "");
    }

    public void saveCurrShapeState(ShapeComponent shapeComponent) {
        if (shapeComponent != null) {
            this.history.addAction(shapeComponent.saveToBundle(), HistoryType.shape_action, shapeComponent.reference);
        }
    }

    void saveCurrTextState(TextComponent textComponent) {
        if (textComponent != null) {
            this.history.addAction(textComponent.saveToBundle(), HistoryType.text_action, textComponent.reference);
        }
    }

    public void saveCurrentAsPreset(final String str) {
        if (new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets/" + str).exists()) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setTitle(R.string.confirm_operation);
            builder.setMessage(R.string.project_exists);
            builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
            builder.setPositiveButton(android.R.string.ok, new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.55
                @Override // android.content.DialogInterface.OnClickListener
                public void onClick(DialogInterface dialogInterface, int i) {
                    MainActivity.this.saveCurrentAsPresetOverwrite(str);
                }
            });
            builder.show();
        } else {
            saveCurrentAsPresetOverwrite(str);
        }
    }

    void saveCurrentTextAsStyle() {
        TextComponent currentText = this.textContain.getCurrentText();
        if (currentText != null) {
            AlertDialog.Builder builder = new AlertDialog.Builder(this);
            builder.setTitle(R.string.confirm_operation);
            builder.setMessage(R.string.save_text_style);
            builder.setNegativeButton(android.R.string.cancel, (DialogInterface.OnClickListener) null);
            builder.setPositiveButton(android.R.string.yes, new AnonymousClass30(currentText));
            builder.show();
        }
    }

    public void saveJson(Bundle bundle, String str) throws Exception {
        File file = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets/" + str);
        File file2 = new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets/" + str + "/data.plab");
        new File(Environment.getExternalStorageDirectory().getAbsoluteFile() + "/pixelLab/presets/" + str + "/res");
        file.mkdirs();
        StringBuilder sb = new StringBuilder();
        sb.append(Environment.getExternalStorageDirectory().getAbsoluteFile());
        sb.append("/pixelLab/presets");
        commonFuncs.putNoMediaHere(new File(sb.toString()));
        JSONObject jSONObjectConvertToJSON = BundleJSONConverter.convertToJSON(doOpOnBundleRes(bundle, file.getAbsolutePath(), ResOp.persist));
        if (jSONObjectConvertToJSON != null) {
            String string = jSONObjectConvertToJSON.toString();
            try {
                BufferedWriter bufferedWriter = new BufferedWriter(new FileWriter(file2));
                bufferedWriter.write(string);
                bufferedWriter.close();
            } catch (IOException e) {
                e.printStackTrace();
            }
        }
    }

    public void saveStatesForReferences(ArrayList<String> arrayList) {
        this.history.startGrouping();
        Iterator<String> it = arrayList.iterator();
        while (it.hasNext()) {
            View objectByRef = this.textContain.getObjectByRef(it.next());
            if (objectByRef instanceof TextComponent) {
                TextComponent textComponent = (TextComponent) objectByRef;
                this.history.addAction(textComponent.saveToBundle(), HistoryType.text_action, textComponent.reference);
            } else if (objectByRef instanceof ShapeComponent) {
                ShapeComponent shapeComponent = (ShapeComponent) objectByRef;
                this.history.addAction(shapeComponent.saveToBundle(), HistoryType.shape_action, shapeComponent.reference);
            }
        }
        this.history.endGrouping();
    }

    String saveUriToFile(Uri uri) {
        if (uri == null) {
            return null;
        }
        Context applicationContext = getApplicationContext();
        File cacheDir = new File(applicationContext.getCacheDir(), "imported_cache");
        if (!cacheDir.exists()) {
            cacheDir.mkdirs();
        }
        File cacheFile = new File(cacheDir, commonFuncs.generateName("imported"));
        try (InputStream inputStream = applicationContext.getContentResolver().openInputStream(uri)) {
            if (inputStream == null) {
                return null;
            }
            try (BufferedInputStream bufferedInputStream = new BufferedInputStream(inputStream);
                 BufferedOutputStream bufferedOutputStream = new BufferedOutputStream(new FileOutputStream(cacheFile, false))) {
                byte[] buffer = new byte[4096];
                int bytesRead;
                while ((bytesRead = bufferedInputStream.read(buffer)) != -1) {
                    bufferedOutputStream.write(buffer, 0, bytesRead);
                }
                bufferedOutputStream.flush();
            }
            return cacheFile.getPath();
        } catch (Exception e) {
            Log.e("MainActivity", "Failed to save URI to cache file: " + uri, e);
            return null;
        }
    }

    public void setBgFillOptions(int i, int i2, GradientMaker.GradientFill gradientFill) {
        this.usedImage.setFillOptionsNoUpdate(i, i2, gradientFill);
        updateBackground();
    }

    public void setRenderMode(boolean z, float f) {
        this.bg_layout.setRenderMode(z, f);
        this.textContain.setRenderMode(z, f);
        cleanMemory();
    }

    public void setScreenContent(final Bundle bundle) {
        this.currentProjectDir = bundle == null ? null : bundle.getString("projectDir");
        recreatePreviewBg(bundle);
        RelativeLayout relativeLayout = this.previewPanel;
        float height = relativeLayout != null ? relativeLayout.getHeight() : 1.0f;
        RelativeLayout relativeLayout2 = this.previewPanel;
        float fMin = Math.min((relativeLayout2 != null ? relativeLayout2.getWidth() : 1.0f) / this.usedImage.getWidth(), height / this.usedImage.getHeight());
        float height2 = this.usedImage.getHeight() * fMin;
        float width = fMin * this.usedImage.getWidth();
        int i = (int) height2;
        this.workingArea.getLayoutParams().height = i;
        int i2 = (int) width;
        this.workingArea.getLayoutParams().width = i2;
        this.displayHeight = i;
        this.displayWidth = i2;
        this.workingArea.requestLayout();
        this.workingArea.post(new Runnable() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.47
            @Override // java.lang.Runnable
            public void run() {
                Bundle bundle2 = bundle;
                if (bundle2 != null) {
                    MainActivity.this.recreatePreview(bundle2);
                }
            }
        });
    }

    public void setUsedImage(CurrImage currImage) {
        currImage.shouldUnloadBitmap = true;
        this.usedImage = currImage;
        this.bg_layout.setUsedImage(currImage);
    }

    void showExportDialog() {
        final export_image_dialog export_image_dialogVar = new export_image_dialog(this, this.usedImage.getWidth(), this.usedImage.getHeight(), this.usedImage.forcedDims, this.usedImage.getActualWidth(), this.usedImage.getActualHeight(), this.bg_layout.hasTransparency());
        export_image_dialogVar.setOnGalleryButtonClicked(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.79
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.exportImage(commonFuncs.strToInt(export_image_dialogVar.widthVal.getText().toString(), 1), commonFuncs.strToInt(export_image_dialogVar.heightVal.getText().toString(), 1), export_image_dialogVar.getSelectedFormat(), export_image_dialogVar, false, null);
            }
        });
        export_image_dialogVar.setOnShareButtonClicked(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.80
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                MainActivity.this.exportImage(commonFuncs.strToInt(export_image_dialogVar.widthVal.getText().toString(), 1), commonFuncs.strToInt(export_image_dialogVar.heightVal.getText().toString(), 1), export_image_dialogVar.getSelectedFormat(), export_image_dialogVar, true, null);
            }
        });
        export_image_dialogVar.setOnSocialMediaShare(new View.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.81
            @Override // android.view.View.OnClickListener
            public void onClick(View view) {
                String str;
                switch (view.getId()) {
                    case R.id.share_dropbox /* 2131231165 */:
                        str = appDefault.packageName_dropbox;
                        break;
                    case R.id.share_facebook /* 2131231166 */:
                        str = appDefault.packageName_facebook;
                        break;
                    case R.id.share_gplus /* 2131231167 */:
                        str = appDefault.packageName_gplus;
                        break;
                    case R.id.share_istagram /* 2131231168 */:
                        str = appDefault.packageName_instagram;
                        break;
                    case R.id.share_tumblr /* 2131231169 */:
                        str = appDefault.packageName_tumblr;
                        break;
                    case R.id.share_twitter /* 2131231170 */:
                        str = appDefault.packageName_twitter;
                        break;
                    case R.id.share_whatsapp /* 2131231171 */:
                        str = appDefault.packageName_whatsapp;
                        break;
                    default:
                        str = "";
                        break;
                }
                String str2 = str;
                boolean z = false;
                try {
                    MainActivity.this.getPackageManager().getApplicationInfo(str2, 0);
                    z = true;
                } catch (PackageManager.NameNotFoundException unused) {
                }
                if (z) {
                    MainActivity.this.exportImage(commonFuncs.strToInt(export_image_dialogVar.widthVal.getText().toString(), 1), commonFuncs.strToInt(export_image_dialogVar.heightVal.getText().toString(), 1), export_image_dialogVar.getSelectedFormat(), export_image_dialogVar, true, str2);
                } else {
                    AlertDialog.Builder builder = new AlertDialog.Builder(MainActivity.this);
                    builder.setTitle(MainActivity.this.getString(R.string.error_no_app));
                    builder.setMessage(MainActivity.this.getString(R.string.share_alternative));
                    builder.setPositiveButton(MainActivity.this.getString(R.string.error_save_to_gallery), new DialogInterface.OnClickListener() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.81.1
                        @Override // android.content.DialogInterface.OnClickListener
                        public void onClick(DialogInterface dialogInterface, int i) {
                            export_image_dialogVar.gallerySaveButton.performClick();
                        }
                    });
                    builder.setNegativeButton(MainActivity.this.getApplicationContext().getString(android.R.string.cancel), (DialogInterface.OnClickListener) null);
                    builder.show();
                }
            }
        });
        export_image_dialogVar.show();
    }

    void showInterstitial() {
    }

    void showProjectBrowser(final boolean z) {
        new projectsBrowser(this, z, getSupportFragmentManager(), new projectsBrowser.projectPickEvent() { // from class: com.imaginstudio.imagetools.pixellab.MainActivity.56
            @Override // com.imaginstudio.imagetools.pixellab.projectsBrowser.projectPickEvent
            public void loadProject(String str) {
                MainActivity.this.loadPresetFromFile(str, true);
                if (z) {
                    MainActivity.this.presetsChanged();
                }
            }

            @Override // com.imaginstudio.imagetools.pixellab.projectsBrowser.projectPickEvent
            public void removeProject(String str) {
                MainActivity.this.removePreset(str);
                MainActivity.this.presetsChanged();
            }
        }).show();
    }

    @Override // android.support.v4.app.FragmentActivity, android.app.Activity
    public void startActivityForResult(Intent intent, int i) {
        intent.putExtra("requestCode", i);
        super.startActivityForResult(intent, i);
    }

    void toggleLayers() {
        if (this.layersLayout.getVisibility() != 0) {
            enableLayers(true);
        } else {
            enableLayers(false);
        }
    }

    void toggleNonModalControls(boolean z) {
        toggleNonModalControls_r(z, this.topBar);
        this.hiddenNonModal = !z;
    }

    void toggleNonModalControls_r(boolean z, View view) {
        if (view == null) {
            return;
        }
        if (!(view instanceof ViewGroup)) {
            if (view.getId() != R.id.action_grid) {
                view.setVisibility(z ? 0 : 8);
            }
        } else if (view.getId() == R.id.top_Bar_social) {
            view.setVisibility(z ? 0 : 8);
        } else if (view.getId() != R.id.zoom_button) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i = 0; i < viewGroup.getChildCount(); i++) {
                toggleNonModalControls_r(z, viewGroup.getChildAt(i));
            }
        }
    }

    public void undoAddLastHistory() {
        this.history.undoAddLastStep();
    }

    public void unlockPremium() {
        makePremium(true);
    }

    public void updateBackground() {
        this.bg_layout.invalidate();
        this.previewContainer.setBackgroundColor(Color.parseColor(this.bg_layout.contrastColorIsDark() ? "#212121" : "#fafafa"));
    }

    public void updateBackground(boolean z) {
        if (z) {
            this.textContain.willResize = true;
            setScreenContent(null);
        }
        updateBackground();
    }

    void updateUndoButtonEnabled(Boolean bool) {
        View viewFindViewById = findViewById(R.id.action_undo);
        if (bool.booleanValue()) {
            viewFindViewById.setEnabled(true);
            viewFindViewById.animate().alpha(1.0f).setDuration(100L).setListener(null).start();
        } else {
            viewFindViewById.setEnabled(false);
            viewFindViewById.animate().alpha(0.5f).setDuration(100L).setListener(null).start();
        }
    }
}
