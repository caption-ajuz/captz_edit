package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.os.Environment;
import android.preference.PreferenceManager;
import android.text.TextUtils;
import android.util.Log;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class TinyDB {
    public static String lastImagePath = "";
    String DEFAULT_APP_IMAGEDATA_DIRECTORY;
    Context mContext;
    File mFolder = null;
    SharedPreferences preferences;

    public TinyDB(Context context) {
        this.mContext = context;
        this.preferences = PreferenceManager.getDefaultSharedPreferences(this.mContext);
    }

    private boolean saveBitmapPNG(String str, Bitmap bitmap) {
        boolean zCreateNewFile;
        FileOutputStream fileOutputStream;
        boolean zCompress;
        boolean z;
        if (str == null || bitmap == null) {
            return false;
        }
        File file = new File(str);
        if (file.exists() && !file.delete()) {
            return false;
        }
        try {
            zCreateNewFile = file.createNewFile();
        } catch (IOException e) {
            e.printStackTrace();
            zCreateNewFile = false;
        }
        try {
            fileOutputStream = new FileOutputStream(file);
            try {
                zCompress = bitmap.compress(Bitmap.CompressFormat.PNG, 100, fileOutputStream);
            } catch (Exception e2) {
                e = e2;
                e.printStackTrace();
                zCompress = false;
            }
        } catch (Exception e3) {
            e = e3;
            fileOutputStream = null;
        }
        try {
            if (fileOutputStream != null) {
                try {
                    fileOutputStream.flush();
                    fileOutputStream.close();
                    z = true;
                } catch (IOException e4) {
                    e4.printStackTrace();
                    if (fileOutputStream != null) {
                        try {
                            fileOutputStream.close();
                        } catch (IOException e5) {
                            e5.printStackTrace();
                        }
                    }
                    z = false;
                }
            } else {
                z = false;
            }
            if (fileOutputStream != null) {
                try {
                    fileOutputStream.close();
                } catch (IOException e6) {
                    e6.printStackTrace();
                }
            }
            return zCreateNewFile && zCompress && z;
        } catch (Throwable th) {
            if (fileOutputStream != null) {
                try {
                    fileOutputStream.close();
                } catch (IOException e7) {
                    e7.printStackTrace();
                }
            }
            throw th;
        }
    }

    private String setupFolderPath(String str) {
        this.mFolder = new File(Environment.getExternalStorageDirectory(), this.DEFAULT_APP_IMAGEDATA_DIRECTORY);
        if (!this.mFolder.exists() && !this.mFolder.mkdirs()) {
            Log.e("While creatingsave path", "Default Save Path Creation Error");
        }
        return this.mFolder.getPath() + '/' + str;
    }

    public void clear() {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.clear();
        editorEdit.apply();
    }

    public Boolean deleteImage(String str) {
        return Boolean.valueOf(new File(str).delete());
    }

    public Map<String, ?> getAll() {
        return this.preferences.getAll();
    }

    public boolean getBoolean(String str) {
        return this.preferences.getBoolean(str, false);
    }

    public boolean getBoolean(String str, boolean z) {
        return this.preferences.getBoolean(str, z);
    }

    public double getDouble(String str) {
        try {
            return Double.parseDouble(getString(str));
        } catch (NumberFormatException unused) {
            return 0.0d;
        }
    }

    public float getFloat(String str) {
        return this.preferences.getFloat(str, 0.0f);
    }

    public Bitmap getImage(String str) {
        try {
            return BitmapFactory.decodeFile(str);
        } catch (Exception unused) {
            return null;
        }
    }

    public int getInt(String str) {
        return this.preferences.getInt(str, 0);
    }

    public ArrayList<String> getList(String str) {
        return new ArrayList<>(Arrays.asList(TextUtils.split(this.preferences.getString(str, ""), "‚‗‚")));
    }

    public ArrayList<Boolean> getListBoolean(String str) {
        ArrayList<String> list = getList(str);
        ArrayList<Boolean> arrayList = new ArrayList<>();
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            if (it.next().equals("true")) {
                arrayList.add(true);
            } else {
                arrayList.add(false);
            }
        }
        return arrayList;
    }

    public ArrayList<Double> getListDouble(String str) {
        ArrayList arrayList = new ArrayList(Arrays.asList(TextUtils.split(this.preferences.getString(str, ""), "â€šâ€—â€š")));
        ArrayList<Double> arrayList2 = new ArrayList<>();
        for (int i = 0; i < arrayList.size(); i++) {
            arrayList2.add(Double.valueOf(Double.parseDouble((String) arrayList.get(i))));
        }
        return arrayList2;
    }

    public ArrayList<Integer> getListInt(String str) {
        ArrayList arrayList = new ArrayList(Arrays.asList(TextUtils.split(this.preferences.getString(str, ""), "‚‗‚")));
        ArrayList<Integer> arrayList2 = new ArrayList<>();
        for (int i = 0; i < arrayList.size(); i++) {
            arrayList2.add(Integer.valueOf(Integer.parseInt((String) arrayList.get(i))));
        }
        return arrayList2;
    }

    public long getLong(String str) {
        return this.preferences.getLong(str, 0L);
    }

    public String getSavedImagePath() {
        return lastImagePath;
    }

    public String getString(String str) {
        return this.preferences.getString(str, "");
    }

    public void putBoolean(String str, boolean z) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putBoolean(str, z);
        editorEdit.apply();
    }

    public void putDouble(String str, double d) {
        putString(str, String.valueOf(d));
    }

    public void putFloat(String str, float f) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putFloat(str, f);
        editorEdit.apply();
    }

    public String putImagePNG(String str, String str2, Bitmap bitmap) {
        this.DEFAULT_APP_IMAGEDATA_DIRECTORY = str;
        String str3 = setupFolderPath(str2);
        saveBitmapPNG(str3, bitmap);
        lastImagePath = str3;
        return str3;
    }

    public Boolean putImagePNGwithfullPath(String str, Bitmap bitmap) {
        return Boolean.valueOf(saveBitmapPNG(str, bitmap));
    }

    public void putInt(String str, int i) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putInt(str, i);
        editorEdit.apply();
    }

    public void putList(String str, ArrayList<String> arrayList) {
        putList(str, arrayList, false);
    }

    public void putList(String str, ArrayList<String> arrayList, boolean z) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putString(str, TextUtils.join("‚‗‚", (String[]) arrayList.toArray(new String[arrayList.size()])));
        if (z) {
            editorEdit.commit();
        } else {
            editorEdit.apply();
        }
    }

    public void putListBoolean(String str, ArrayList<Boolean> arrayList) {
        ArrayList<String> arrayList2 = new ArrayList<>();
        Iterator<Boolean> it = arrayList.iterator();
        while (it.hasNext()) {
            if (it.next().booleanValue()) {
                arrayList2.add("true");
            } else {
                arrayList2.add("false");
            }
        }
        putList(str, arrayList2);
    }

    public void putListDouble(String str, ArrayList<Double> arrayList) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putString(str, TextUtils.join("â€šâ€—â€š", (Double[]) arrayList.toArray(new Double[arrayList.size()])));
        editorEdit.apply();
    }

    public void putListInt(String str, ArrayList<Integer> arrayList) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putString(str, TextUtils.join("‚‗‚", (Integer[]) arrayList.toArray(new Integer[arrayList.size()])));
        editorEdit.apply();
    }

    public void putLong(String str, long j) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putLong(str, j);
        editorEdit.apply();
    }

    public void putString(String str, String str2) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.putString(str, str2);
        editorEdit.apply();
    }

    public void registerOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        this.preferences.registerOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
    }

    public void remove(String str) {
        SharedPreferences.Editor editorEdit = this.preferences.edit();
        editorEdit.remove(str);
        editorEdit.apply();
    }

    public void unregisterOnSharedPreferenceChangeListener(SharedPreferences.OnSharedPreferenceChangeListener onSharedPreferenceChangeListener) {
        this.preferences.unregisterOnSharedPreferenceChangeListener(onSharedPreferenceChangeListener);
    }
}
