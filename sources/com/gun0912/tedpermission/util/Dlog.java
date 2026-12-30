package com.gun0912.tedpermission.util;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public class Dlog {
    static final String TAG = "tedpark";

    public static String buildLogMsg(String str) {
        return "[::" + Thread.currentThread().getStackTrace()[4].getMethodName() + "]" + str;
    }

    public static void d(String str) {
        Log.d(TAG, buildLogMsg(str));
    }

    public static void e(String str) {
        Log.e(TAG, buildLogMsg(str));
    }

    public static void i(String str) {
        Log.i(TAG, buildLogMsg(str));
    }

    public static void v(String str) {
        Log.v(TAG, buildLogMsg(str));
    }

    public static void w(String str) {
        Log.w(TAG, buildLogMsg(str));
    }
}
