package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.os.Bundle;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class BmpPathMasks {
    private List<EraserMask> masks = new ArrayList();

    public BmpPathMasks() {
    }

    public BmpPathMasks(Bundle bundle) {
        this.masks.clear();
        if (bundle == null) {
            return;
        }
        ArrayList<String> keys = new ArrayList<String>(bundle.keySet());
        Collections.sort(keys, new Comparator<String>() {
            @Override
            public int compare(String a, String b) {
                try {
                    return Integer.compare(Integer.parseInt(a), Integer.parseInt(b));
                } catch (NumberFormatException ignored) {
                    return a.compareTo(b);
                }
            }
        });
        for (String key : keys) {
            Bundle item = bundle.getBundle(key);
            if (item != null) {
                this.masks.add(new EraserMask(item));
            }
        }
    }

    public void add(EraserMask eraserMask) {
        this.masks.add(eraserMask);
    }

    public BmpPathMasks copy() {
        BmpPathMasks bmpPathMasks = new BmpPathMasks();
        for (EraserMask eraserMask : this.masks) {
            EraserMask eraserMask2 = new EraserMask(eraserMask.getPath(), eraserMask.relativeArea);
            eraserMask2.setStrokeFill(eraserMask.isStrokeFill());
            eraserMask2.setStrokeWidth(eraserMask.getStrokeWidth());
            eraserMask2.setBlur(eraserMask.blur);
            bmpPathMasks.masks.add(eraserMask2);
        }
        return bmpPathMasks;
    }

    public int getCount() {
        return this.masks.size();
    }

    public EraserMask getLast() {
        List<EraserMask> list = this.masks;
        return list.get(list.size() - 1);
    }

    public List<EraserMask> getMasks() {
        return this.masks;
    }

    public boolean isEmpty() {
        return this.masks.isEmpty();
    }

    public void remAll() {
        this.masks.clear();
    }

    public void remLast() {
        if (this.masks.size() > 0) {
            List<EraserMask> list = this.masks;
            list.remove(list.size() - 1);
        }
    }

    public Bundle toBundle() {
        Bundle bundle = new Bundle();
        Iterator<EraserMask> it = this.masks.iterator();
        int i = 0;
        while (it.hasNext()) {
            bundle.putBundle(Integer.toString(i), it.next().toBundle());
            i++;
        }
        return bundle;
    }
}
