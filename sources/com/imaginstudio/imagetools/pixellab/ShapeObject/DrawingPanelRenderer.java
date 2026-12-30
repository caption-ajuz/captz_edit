package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;

/* JADX INFO: loaded from: classes.dex */
public class DrawingPanelRenderer {
    public static Bitmap autoCropBitmap(Bitmap bitmap, Rect rect) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(rect.width(), rect.height(), Bitmap.Config.ARGB_8888);
        new Canvas(bitmapCreateBitmap).drawBitmap(bitmap, -rect.left, -rect.top, new Paint(2));
        return bitmapCreateBitmap;
    }

    public static Rect getAutoCropBound(Bitmap bitmap) {
        int bitmapTopPadding = getBitmapTopPadding(bitmap);
        return new Rect(getBitmapLeftPadding(bitmap), bitmapTopPadding, getBitmapRightPadding(bitmap), getBitmapBottomPadding(bitmap));
    }

    private static int getBitmapBottomPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int[] iArr = new int[width];
        for (int height = bitmap.getHeight() - 1; height >= 0; height--) {
            bitmap.getPixels(iArr, 0, width, 0, height, width, 1);
            for (int i : iArr) {
                if (Color.alpha(i) != 0) {
                    int height2 = height + 1;
                    if (height2 >= bitmap.getHeight()) {
                        height2 = bitmap.getHeight();
                    }
                    return height2;
                }
            }
        }
        return -1;
    }

    public static Bitmap getBitmapFromDrawing(DrawingPanel drawingPanel, int i) {
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(drawingPanel.getWidth() * i, drawingPanel.getHeight() * i, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        float f = i;
        canvas.scale(f, f);
        drawingPanel.draw(canvas);
        return bitmapCreateBitmap;
    }

    private static int getBitmapLeftPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[height];
        for (int i = 0; i < width; i++) {
            bitmap.getPixels(iArr, 0, 1, i, 0, 1, height);
            for (int i2 : iArr) {
                if (Color.alpha(i2) != 0) {
                    int i3 = i - 1;
                    if (i3 > 0) {
                        return i3;
                    }
                    return 0;
                }
            }
        }
        return -1;
    }

    private static int getBitmapRightPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[height];
        while (true) {
            width--;
            if (width < 0) {
                return -1;
            }
            bitmap.getPixels(iArr, 0, 1, width, 0, 1, height);
            for (int i : iArr) {
                if (Color.alpha(i) != 0) {
                    int width2 = width + 1;
                    if (width2 >= bitmap.getWidth()) {
                        width2 = bitmap.getWidth();
                    }
                    return width2;
                }
            }
        }
    }

    private static int getBitmapTopPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width];
        for (int i = 0; i < height; i++) {
            bitmap.getPixels(iArr, 0, width, 0, i, width, 1);
            for (int i2 : iArr) {
                if (Color.alpha(i2) != 0) {
                    int i3 = i - 1;
                    if (i3 > 0) {
                        return i3;
                    }
                    return 0;
                }
            }
        }
        return -1;
    }
}
