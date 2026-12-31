package com.imaginstudio.imagetools.pixellab.segmentation;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Handler;
import android.os.Looper;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.io.File;
import java.io.FileOutputStream;
import java.util.Arrays;
import java.util.Comparator;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/**
 * Coordinates one-tap Select Subject inference, marching-ants feedback,
 * feather refinement, and non-destructive Copy / Cut / Paste layer integration.
 */
public class SelectSubjectController {
    private static final int MAX_CACHED_CUTOUTS = 12;
    private static final int[] FEATHER_STEPS = new int[]{0, 3, 6};

    private final MainActivity activity;
    private final SelectionOverlayView overlayView;
    private final View progressPill;
    private final View floatPanel;
    private final TextView btnCopy;
    private final TextView btnCut;
    private final TextView btnPaste;
    private final TextView btnFeather;
    private final View btnClose;

    private final SubjectSegmenter segmenter;
    private final ExecutorService worker = Executors.newSingleThreadExecutor();
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private final SegmentationOptions options = new SegmentationOptions();

    private SegmentationResult currentResult;
    private Bitmap currentSourceBitmap;
    private boolean ownsSourceBitmap = false;
    private boolean currentIsBackground = false;
    private String currentShapeRef = null;
    private float targetLeft, targetTop, targetWidth, targetHeight;

    private String copiedSubjectPath = null;
    private float copiedViewWidth = 0f;
    private float copiedViewHeight = 0f;
    private float copiedViewX = 0f;
    private float copiedViewY = 0f;
    private int featherStepIndex = 0;
    private volatile boolean isBusy = false;

    public SelectSubjectController(MainActivity activity, FrameLayout workingArea) {
        this.activity = activity;
        this.overlayView = new SelectionOverlayView(activity);
        workingArea.addView(this.overlayView, new FrameLayout.LayoutParams(-1, -1));

        this.progressPill = activity.findViewById(R.id.selection_progress_pill);
        this.floatPanel = activity.findViewById(R.id.selection_float_panel);
        this.btnCopy = (TextView) activity.findViewById(R.id.selection_btn_copy);
        this.btnCut = (TextView) activity.findViewById(R.id.selection_btn_cut);
        this.btnPaste = (TextView) activity.findViewById(R.id.selection_btn_paste);
        this.btnFeather = (TextView) activity.findViewById(R.id.selection_btn_feather);
        this.btnClose = activity.findViewById(R.id.selection_btn_close);

        this.segmenter = OnnxU2NetSegmenter.getInstance(activity);
        this.segmenter.warmUpAsync();

        bindActions();
    }

    private void bindActions() {
        if (this.btnCopy != null) {
            this.btnCopy.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    performCopy();
                }
            });
        }
        if (this.btnCut != null) {
            this.btnCut.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    performCut();
                }
            });
        }
        if (this.btnPaste != null) {
            this.btnPaste.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    performPaste();
                }
            });
        }
        if (this.btnFeather != null) {
            this.btnFeather.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    cycleFeather();
                }
            });
        }
        if (this.btnClose != null) {
            this.btnClose.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    clearSelection();
                }
            });
        }
    }

    public void selectFromCurrentShape() {
        if (this.isBusy) return;
        ShapeComponent shape = this.activity.textContain != null ? this.activity.textContain.getCurrentShape() : null;
        if (shape == null || shape.getShapeType() != ShapeComponent.SHAPE_TYPE_GALLERY) {
            Toast.makeText(this.activity, R.string.select_subject_no_subject, Toast.LENGTH_SHORT).show();
            return;
        }
        Bitmap visibleBitmap = shape.createSegmentationInputBitmap(1280);
        if (visibleBitmap == null || visibleBitmap.isRecycled()) {
            Toast.makeText(this.activity, R.string.select_subject_no_subject, Toast.LENGTH_SHORT).show();
            return;
        }
        clearSelectionStateOnly();
        this.currentIsBackground = false;
        this.currentShapeRef = shape.reference;
        this.currentSourceBitmap = visibleBitmap;
        this.ownsSourceBitmap = true;
        this.targetLeft = shape.getX();
        this.targetTop = shape.getY();
        this.targetWidth = shape.getWidth() > 0 ? shape.getWidth() : shape.getShapeWidth();
        this.targetHeight = shape.getHeight() > 0 ? shape.getHeight() : shape.getShapeHeight();

        runSegmentation(this.currentSourceBitmap, this.targetLeft, this.targetTop,
                this.targetWidth, this.targetHeight, shape.getRotation(),
                shape.getPivotX(), shape.getPivotY());
    }

    public void selectFromBackground() {
        if (this.isBusy) return;
        if (this.activity.usedImage == null || this.activity.usedImage.getType() != 4
                || this.activity.bg_layout == null
                || this.activity.bg_layout.getWidth() <= 0
                || this.activity.bg_layout.getHeight() <= 0) {
            Toast.makeText(this.activity, R.string.select_subject_no_subject, Toast.LENGTH_SHORT).show();
            return;
        }

        clearSelectionStateOnly();
        int w = this.activity.bg_layout.getWidth();
        int h = this.activity.bg_layout.getHeight();
        Bitmap renderedBg = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(renderedBg);
        this.activity.bg_layout.draw(canvas);

        this.currentIsBackground = true;
        this.currentShapeRef = null;
        this.currentSourceBitmap = renderedBg;
        this.ownsSourceBitmap = true;
        this.targetLeft = 0f;
        this.targetTop = 0f;
        this.targetWidth = w;
        this.targetHeight = h;

        runSegmentation(renderedBg, 0f, 0f, w, h, 0f, 0f, 0f);
    }

    private void runSegmentation(final Bitmap input, final float left, final float top,
                                 final float width, final float height, final float rotation,
                                 final float pivotX, final float pivotY) {
        this.isBusy = true;
        showProgress(true);
        final SegmentationOptions optsCopy = this.options.copy();

        this.worker.execute(new Runnable() {
            @Override
            public void run() {
                try {
                    final SegmentationResult result = SelectSubjectController.this.segmenter.segment(input, optsCopy);
                    SelectSubjectController.this.mainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            SelectSubjectController.this.isBusy = false;
                            showProgress(false);
                            if (result == null || !result.hasSubject()) {
                                Toast.makeText(SelectSubjectController.this.activity,
                                        R.string.select_subject_no_subject, Toast.LENGTH_SHORT).show();
                                clearSelection();
                                return;
                            }
                            SelectSubjectController.this.currentResult = result;
                            SelectSubjectController.this.overlayView.showSelection(
                                    result, SelectSubjectController.this.options,
                                    left, top, width, height, rotation, pivotX, pivotY);
                            setSelectionButtonsVisible(true);
                            if (SelectSubjectController.this.floatPanel != null) {
                                SelectSubjectController.this.floatPanel.setVisibility(View.VISIBLE);
                            }
                            updatePasteButtonVisibility();
                        }
                    });
                } catch (final Throwable t) {
                    SelectSubjectController.this.mainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            SelectSubjectController.this.isBusy = false;
                            showProgress(false);
                            clearSelection();
                            Toast.makeText(SelectSubjectController.this.activity,
                                    R.string.select_subject_no_subject, Toast.LENGTH_SHORT).show();
                        }
                    });
                }
            }
        });
    }

    private void cycleFeather() {
        if (this.currentResult == null || this.isBusy) return;
        this.featherStepIndex = (this.featherStepIndex + 1) % FEATHER_STEPS.length;
        int radius = FEATHER_STEPS[this.featherStepIndex];
        this.options.featherRadiusPx = radius;
        if (this.btnFeather != null) {
            this.btnFeather.setText("Feather: " + radius + "px");
        }
        this.overlayView.updateRefinement(this.currentResult, this.options);
    }

    private void performCopy() {
        if (this.isBusy || this.currentResult == null || this.currentSourceBitmap == null) return;
        this.isBusy = true;
        showProgress(true);
        final Bitmap src = this.currentSourceBitmap;
        final SegmentationResult res = this.currentResult;
        final SegmentationOptions opts = this.options.copy();

        this.worker.execute(new Runnable() {
            @Override
            public void run() {
                Bitmap extracted = null;
                try {
                    Rect bounds = new Rect();
                    extracted = MaskRefiner.extractSubjectBitmap(src, res.saliencyMap, opts, bounds);
                    if (extracted == null) {
                        postFailure();
                        return;
                    }
                    final String path = saveBitmapToCache(extracted, "subject_");
                    final float scaleX = SelectSubjectController.this.targetWidth / (float) src.getWidth();
                    final float scaleY = SelectSubjectController.this.targetHeight / (float) src.getHeight();
                    final float viewX = SelectSubjectController.this.targetLeft + bounds.left * scaleX;
                    final float viewY = SelectSubjectController.this.targetTop + bounds.top * scaleY;
                    final float viewW = Math.max(20f, bounds.width() * scaleX);
                    final float viewH = Math.max(20f, bounds.height() * scaleY);

                    SelectSubjectController.this.mainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            SelectSubjectController.this.isBusy = false;
                            showProgress(false);
                            SelectSubjectController.this.copiedSubjectPath = path;
                            SelectSubjectController.this.copiedViewX = viewX;
                            SelectSubjectController.this.copiedViewY = viewY;
                            SelectSubjectController.this.copiedViewWidth = viewW;
                            SelectSubjectController.this.copiedViewHeight = viewH;
                            updatePasteButtonVisibility();
                            Toast.makeText(SelectSubjectController.this.activity, "Subject copied", Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (Throwable t) {
                    postFailure();
                } finally {
                    if (extracted != null && !extracted.isRecycled()) {
                        extracted.recycle();
                    }
                }
            }
        });
    }

    private void performCut() {
        if (this.isBusy || this.currentResult == null || this.currentSourceBitmap == null) return;
        this.isBusy = true;
        showProgress(true);
        final Bitmap src = this.currentSourceBitmap;
        final SegmentationResult res = this.currentResult;
        final SegmentationOptions opts = this.options.copy();
        final boolean isBg = this.currentIsBackground;
        final String shapeRef = this.currentShapeRef;

        this.worker.execute(new Runnable() {
            @Override
            public void run() {
                Bitmap extracted = null;
                Bitmap punched = null;
                try {
                    Rect bounds = new Rect();
                    extracted = MaskRefiner.extractSubjectBitmap(src, res.saliencyMap, opts, bounds);
                    punched = MaskRefiner.punchOutSubjectBitmap(src, res.saliencyMap, opts);
                    if (extracted == null || punched == null) {
                        postFailure();
                        return;
                    }
                    final String copyPath = saveBitmapToCache(extracted, "subject_");
                    final String cutPath = saveBitmapToCache(punched, "cut_");

                    final float scaleX = SelectSubjectController.this.targetWidth / (float) src.getWidth();
                    final float scaleY = SelectSubjectController.this.targetHeight / (float) src.getHeight();
                    final float viewX = SelectSubjectController.this.targetLeft + bounds.left * scaleX;
                    final float viewY = SelectSubjectController.this.targetTop + bounds.top * scaleY;
                    final float viewW = Math.max(20f, bounds.width() * scaleX);
                    final float viewH = Math.max(20f, bounds.height() * scaleY);

                    SelectSubjectController.this.mainHandler.post(new Runnable() {
                        @Override
                        public void run() {
                            SelectSubjectController.this.isBusy = false;
                            showProgress(false);

                            SelectSubjectController.this.copiedSubjectPath = copyPath;
                            SelectSubjectController.this.copiedViewX = viewX;
                            SelectSubjectController.this.copiedViewY = viewY;
                            SelectSubjectController.this.copiedViewWidth = viewW;
                            SelectSubjectController.this.copiedViewHeight = viewH;

                            if (isBg) {
                                SelectSubjectController.this.activity.saveCurrBgState();
                                SelectSubjectController.this.activity.usedImage.setAsBitmap(
                                        SelectSubjectController.this.activity.getApplicationContext(),
                                        cutPath, new RectF(0f, 0f, 100f, 100f), 0);
                                SelectSubjectController.this.activity.updateBackground(true);
                            } else if (shapeRef != null && SelectSubjectController.this.activity.textContain != null) {
                                ShapeComponent shape = SelectSubjectController.this.activity.textContain.getShapeByRef(shapeRef);
                                if (shape != null) {
                                    SelectSubjectController.this.activity.saveCurrShapeState(shape);
                                    shape.replaceWithCutoutImage(new ImageSource(cutPath));
                                }
                            }

                            showPasteOnlyBar();
                            Toast.makeText(SelectSubjectController.this.activity, "Subject cut — tap Paste to place layer", Toast.LENGTH_SHORT).show();
                        }
                    });
                } catch (Throwable t) {
                    postFailure();
                } finally {
                    if (extracted != null && !extracted.isRecycled()) extracted.recycle();
                    if (punched != null && !punched.isRecycled()) punched.recycle();
                }
            }
        });
    }

    public void performPaste() {
        if (this.copiedSubjectPath == null || this.activity.textContain == null) {
            return;
        }
        File f = new File(this.copiedSubjectPath);
        if (!f.exists()) {
            this.copiedSubjectPath = null;
            updatePasteButtonVisibility();
            return;
        }
        float offset = commonFuncs.dpToPxInt(8);
        this.activity.textContain.addNewShape(
                ShapeComponent.SHAPE_TYPE_GALLERY,
                new ImageSource(this.copiedSubjectPath),
                false,
                this.copiedViewX + offset,
                this.copiedViewY + offset,
                this.copiedViewWidth,
                this.copiedViewHeight);
        this.copiedViewX += offset;
        this.copiedViewY += offset;
        clearSelection();
    }

    public void clearSelection() {
        this.overlayView.hide();
        if (this.floatPanel != null) {
            this.floatPanel.setVisibility(View.GONE);
        }
        clearSelectionStateOnly();
    }

    private void clearSelectionStateOnly() {
        this.currentResult = null;
        this.currentShapeRef = null;
        this.currentIsBackground = false;
        if (this.ownsSourceBitmap && this.currentSourceBitmap != null && !this.currentSourceBitmap.isRecycled()) {
            this.currentSourceBitmap.recycle();
        }
        this.currentSourceBitmap = null;
        this.ownsSourceBitmap = false;
    }

    private void setSelectionButtonsVisible(boolean visible) {
        int vis = visible ? View.VISIBLE : View.GONE;
        if (this.btnCopy != null) this.btnCopy.setVisibility(vis);
        if (this.btnCut != null) this.btnCut.setVisibility(vis);
        if (this.btnFeather != null) this.btnFeather.setVisibility(vis);
    }

    private void showPasteOnlyBar() {
        this.overlayView.hide();
        clearSelectionStateOnly();
        setSelectionButtonsVisible(false);
        updatePasteButtonVisibility();
        if (this.floatPanel != null) {
            this.floatPanel.setVisibility(View.VISIBLE);
        }
    }

    private void updatePasteButtonVisibility() {
        if (this.btnPaste != null) {
            this.btnPaste.setVisibility(this.copiedSubjectPath != null ? View.VISIBLE : View.GONE);
        }
    }

    private void showProgress(boolean show) {
        if (this.progressPill != null) {
            this.progressPill.setVisibility(show ? View.VISIBLE : View.GONE);
        }
    }

    private void postFailure() {
        this.mainHandler.post(new Runnable() {
            @Override
            public void run() {
                SelectSubjectController.this.isBusy = false;
                showProgress(false);
                Toast.makeText(SelectSubjectController.this.activity,
                        R.string.select_subject_no_subject, Toast.LENGTH_SHORT).show();
            }
        });
    }

    private String saveBitmapToCache(Bitmap bmp, String prefix) throws Exception {
        File dir = new File(this.activity.getCacheDir(), "select_subject");
        if (!dir.exists()) {
            dir.mkdirs();
        }
        pruneOldCacheFiles(dir);
        File out = new File(dir, prefix + System.currentTimeMillis() + ".png");
        FileOutputStream fos = new FileOutputStream(out);
        try {
            bmp.compress(Bitmap.CompressFormat.PNG, 100, fos);
            fos.flush();
        } finally {
            fos.close();
        }
        return out.getAbsolutePath();
    }

    private void pruneOldCacheFiles(File dir) {
        File[] files = dir.listFiles();
        if (files == null || files.length <= MAX_CACHED_CUTOUTS) return;
        Arrays.sort(files, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return Long.compare(a.lastModified(), b.lastModified());
            }
        });
        int toDelete = files.length - MAX_CACHED_CUTOUTS;
        for (int i = 0; i < toDelete; i++) {
            if (this.copiedSubjectPath != null && files[i].getAbsolutePath().equals(this.copiedSubjectPath)) {
                continue;
            }
            files[i].delete();
        }
    }

    public void destroy() {
        clearSelection();
        this.worker.shutdownNow();
    }
}
