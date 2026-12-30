package com.gun0912.tedpermission.busevent;

import android.os.Handler;
import android.os.Looper;
import com.squareup.otto.Bus;

/* JADX INFO: loaded from: classes.dex */
public final class TedBusProvider extends Bus {
    private static TedBusProvider instance;
    private final Handler mHandler = new Handler(Looper.getMainLooper());

    public static TedBusProvider getInstance() {
        if (instance == null) {
            instance = new TedBusProvider();
        }
        return instance;
    }

    @Override // com.squareup.otto.Bus
    public void post(final Object obj) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            super.post(obj);
        } else {
            this.mHandler.post(new Runnable() { // from class: com.gun0912.tedpermission.busevent.TedBusProvider.1
                @Override // java.lang.Runnable
                public void run() {
                    TedBusProvider.getInstance().post(obj);
                }
            });
        }
    }
}
