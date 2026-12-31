package com.imaginstudio.imagetools.pixellab.segmentation;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.res.AssetFileDescriptor;
import android.content.res.AssetManager;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.nio.charset.Charset;

/**
 * Checks bundled ONNX model assets and copies them to a cached file path so
 * OrtEnvironment.createSession(path, opts) loads directly from disk without
 * doubling memory via readAssetBytes().
 */
final class ModelAssetCache {
    private static final String CACHE_SUBDIR = "onnx_models";
    private static final int COPY_BUFFER_BYTES = 16384;
    private static final Charset UTF8 = Charset.forName("UTF-8");

    private ModelAssetCache() {
    }

    /**
     * Returns true if the given asset path (e.g. "models/pp_humanseg_lite.onnx")
     * exists in the APK without throwing FileNotFoundException on missing optional models.
     */
    static boolean assetExists(Context context, String assetPath) {
        if (context == null || assetPath == null || assetPath.length() == 0) {
            return false;
        }
        AssetManager assets = context.getApplicationContext().getAssets();
        int slash = assetPath.lastIndexOf('/');
        String dir = slash >= 0 ? assetPath.substring(0, slash) : "";
        String targetName = slash >= 0 ? assetPath.substring(slash + 1) : assetPath;
        try {
            String[] entries = assets.list(dir);
            if (entries != null) {
                for (int i = 0; i < entries.length; i++) {
                    if (targetName.equals(entries[i])) {
                        return true;
                    }
                }
                return false;
            }
        } catch (IOException ignored) {
        }
        // Fallback if AssetManager.list() returns null on a particular OEM build.
        InputStream probe = null;
        try {
            probe = assets.open(assetPath);
            return true;
        } catch (IOException ignored) {
            return false;
        } finally {
            closeQuietly(probe);
        }
    }

    /**
     * Copies an asset model to cacheDir/onnx_models/<name> when absent or stale
     * (based on APK lastUpdateTime and uncompressed asset length) and returns the file.
     */
    static File ensureModelFile(Context context, String assetPath) throws IOException {
        Context appContext = context.getApplicationContext();
        int slash = assetPath.lastIndexOf('/');
        String fileName = slash >= 0 ? assetPath.substring(slash + 1) : assetPath;

        File cacheDir = new File(appContext.getCacheDir(), CACHE_SUBDIR);
        if (!cacheDir.exists() && !cacheDir.mkdirs() && !cacheDir.isDirectory()) {
            throw new IOException("Unable to create model cache directory: " + cacheDir.getAbsolutePath());
        }

        File outFile = new File(cacheDir, fileName);
        File stampFile = new File(cacheDir, fileName + ".stamp");
        AssetManager assets = appContext.getAssets();

        long expectedLen = getAssetLength(assets, assetPath);
        long apkUpdateTime = getApkLastUpdateTime(appContext);
        String expectedStamp = apkUpdateTime + ":" + expectedLen;

        if (outFile.isFile() && outFile.length() > 0L) {
            boolean lengthOk = (expectedLen < 0L) || (outFile.length() == expectedLen);
            if (lengthOk && expectedStamp.equals(readStamp(stampFile))) {
                return outFile;
            }
        }

        File tmpFile = new File(cacheDir, fileName + ".tmp");
        InputStream is = null;
        FileOutputStream fos = null;
        boolean copied = false;
        try {
            is = assets.open(assetPath);
            fos = new FileOutputStream(tmpFile, false);
            byte[] buffer = new byte[COPY_BUFFER_BYTES];
            int read;
            while ((read = is.read(buffer)) != -1) {
                fos.write(buffer, 0, read);
            }
            fos.flush();
            copied = true;
        } finally {
            closeQuietly(fos);
            closeQuietly(is);
            if (!copied && tmpFile.exists()) {
                tmpFile.delete();
            }
        }

        if (tmpFile.length() <= 0L) {
            tmpFile.delete();
            throw new IOException("Copied model asset is empty: " + assetPath);
        }

        if (outFile.exists() && !outFile.delete()) {
            // Some filesystems allow atomic rename over existing file even if delete fails.
        }
        if (!tmpFile.renameTo(outFile)) {
            tmpFile.delete();
            throw new IOException("Failed to move cached model file into place: " + outFile.getAbsolutePath());
        }

        writeStamp(stampFile, expectedStamp);
        return outFile;
    }

    private static long getAssetLength(AssetManager assets, String assetPath) {
        AssetFileDescriptor afd = null;
        try {
            afd = assets.openFd(assetPath);
            return afd.getLength();
        } catch (IOException ignored) {
            return -1L;
        } finally {
            if (afd != null) {
                try {
                    afd.close();
                } catch (IOException ignored) {
                }
            }
        }
    }

    private static long getApkLastUpdateTime(Context context) {
        try {
            PackageInfo info = context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return info != null ? info.lastUpdateTime : 0L;
        } catch (Exception ignored) {
            return 0L;
        }
    }

    private static String readStamp(File stampFile) {
        if (!stampFile.isFile()) {
            return null;
        }
        BufferedReader reader = null;
        try {
            reader = new BufferedReader(new InputStreamReader(new FileInputStream(stampFile), UTF8));
            return reader.readLine();
        } catch (IOException ignored) {
            return null;
        } finally {
            closeQuietly(reader);
        }
    }

    private static void writeStamp(File stampFile, String stamp) {
        FileOutputStream fos = null;
        try {
            fos = new FileOutputStream(stampFile, false);
            fos.write(stamp.getBytes(UTF8));
            fos.flush();
        } catch (IOException ignored) {
        } finally {
            closeQuietly(fos);
        }
    }

    private static void closeQuietly(java.io.Closeable c) {
        if (c != null) {
            try {
                c.close();
            } catch (IOException ignored) {
            }
        }
    }
}
