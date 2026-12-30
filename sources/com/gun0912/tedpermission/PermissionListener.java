package com.gun0912.tedpermission;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public interface PermissionListener {
    void onPermissionDenied(ArrayList<String> arrayList);

    void onPermissionGranted();
}
