package com.tsf.shell.compat;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.OpenableColumns;
import android.widget.Toast;

import com.tsf.shell.manager.b.c;
import com.tsf.shell.manager.b.d;

import java.io.BufferedInputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/**
 * Backup/restore compatibility helper:
 * 1. Cleans up SQLite WAL/SHM/journal sidecar files and theme_config.xml on desktop reset.
 * 2. Provides native SAF file-picker import for .config backup archives from any location,
 *    copying them into the backup directory (with app-private fallback on Android 11-16).
 */
public final class BackupImportCompat {
    private static final long MAX_BACKUP_BYTES = 128L * 1024L * 1024L;

    private BackupImportCompat() {
    }

    /**
     * Attaches the "Import from file" button to the restore backup AlertDialog.
     */
    public static void attachImportButton(AlertDialog.Builder builder, final Context context) {
        if (builder == null || context == null) {
            return;
        }
        builder.setNeutralButton(getImportButtonText(context), new DialogInterface.OnClickListener() {
            @Override
            public void onClick(DialogInterface dialog, int which) {
                launchImportActivity(context);
            }
        });
    }

    public static void launchImportActivity(Context context) {
        if (context == null) {
            return;
        }
        try {
            Intent intent = new Intent(context, BackupImportActivity.class);
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            context.startActivity(intent);
        } catch (Throwable ignored) {
            Toast.makeText(context, getNoPickerText(context), Toast.LENGTH_SHORT).show();
        }
    }

    /**
     * Scans the app-private fallback backup directory and appends any .config backups
     * not already present in the list.
     */
    public static void appendPrivateBackups(Context context, ArrayList<c> list) {
        if (context == null || list == null) {
            return;
        }
        File privateDir = getPrivateBackupDir(context, false);
        if (privateDir == null || !privateDir.isDirectory()) {
            return;
        }
        File[] files = privateDir.listFiles();
        if (files == null || files.length == 0) {
            return;
        }
        Set<String> existingPaths = new HashSet<String>();
        for (int i = 0; i < list.size(); i++) {
            c item = list.get(i);
            if (item != null && item.c != null && item.a != null) {
                existingPaths.add(item.c + item.a + ".config");
            }
        }
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm", Locale.getDefault());
        for (int i = 0; i < files.length; i++) {
            File f = files[i];
            if (f == null || f.isDirectory()) {
                continue;
            }
            String fileName = f.getName();
            if (fileName == null || !fileName.toLowerCase(Locale.US).endsWith(".config") || fileName.length() <= 7) {
                continue;
            }
            String parent = f.getParent();
            if (parent == null) {
                continue;
            }
            String dirWithSlash = parent.endsWith("/") ? parent : (parent + "/");
            String fullPath = dirWithSlash + fileName;
            if (existingPaths.contains(fullPath)) {
                continue;
            }
            Calendar cal = Calendar.getInstance();
            cal.setTimeInMillis(f.lastModified());
            String baseName = fileName.substring(0, fileName.length() - 7);
            list.add(new c(baseName, sdf.format(cal.getTime()), dirWithSlash));
            existingPaths.add(fullPath);
        }
    }

    /**
     * Thoroughly cleans SQLite sidecar files (-wal, -shm, -journal) and theme_config.xml
     * when resetting the desktop, preventing SQLiteDatabaseCorruptException on Android 9+.
     */
    public static void cleanResetResiduals(File dbFile, File themeFile) {
        deleteSidecar(dbFile, "-wal");
        deleteSidecar(dbFile, "-shm");
        deleteSidecar(dbFile, "-journal");
        if (themeFile != null && themeFile.exists()) {
            try {
                themeFile.delete();
            } catch (Throwable ignored) {
            }
        }
    }

    private static void deleteSidecar(File base, String suffix) {
        if (base == null) {
            return;
        }
        try {
            File f = new File(base.getPath() + suffix);
            if (f.exists()) {
                f.delete();
            }
        } catch (Throwable ignored) {
        }
    }

    public static void importBackupUriAsync(final Context appContext, final Uri uri) {
        if (appContext == null || uri == null) {
            return;
        }
        final Handler mainHandler = new Handler(Looper.getMainLooper());
        new Thread(new Runnable() {
            @Override
            public void run() {
                final File imported = importSingleBackup(appContext, uri);
                mainHandler.post(new Runnable() {
                    @Override
                    public void run() {
                        if (imported != null) {
                            Toast.makeText(
                                    appContext,
                                    getImportSuccessText(appContext, imported.getName()),
                                    Toast.LENGTH_LONG).show();
                            reopenRestoreDialogOnHome();
                        } else {
                            Toast.makeText(
                                    appContext,
                                    getInvalidBackupText(appContext),
                                    Toast.LENGTH_LONG).show();
                        }
                    }
                });
            }
        }, "BackupImportWorker").start();
    }

    private static void reopenRestoreDialogOnHome() {
        try {
            Class<?> homeClass = Class.forName("com.tsf.shell.Home");
            Object home = homeClass.getMethod("b").invoke(null);
            if (home instanceof Context) {
                d.a((Context) home);
            }
        } catch (Throwable ignored) {
        }
    }

    private static File importSingleBackup(Context context, Uri uri) {
        File targetDir = resolveWritableBackupDir(context);
        if (targetDir == null) {
            return null;
        }
        String rawName = queryDisplayName(context, uri);
        File tempFile = new File(targetDir, ".importing_" + System.currentTimeMillis() + ".tmp");
        InputStream in = null;
        FileOutputStream out = null;
        try {
            InputStream raw = context.getContentResolver().openInputStream(uri);
            if (raw == null) {
                return null;
            }
            in = new BufferedInputStream(raw);
            out = new FileOutputStream(tempFile, false);
            byte[] buf = new byte[16384];
            long total = 0L;
            int n;
            while ((n = in.read(buf)) > 0) {
                total += n;
                if (total > MAX_BACKUP_BYTES) {
                    return null;
                }
                out.write(buf, 0, n);
            }
            out.flush();
            out.close();
            out = null;
            in.close();
            in = null;

            if (total < 22L || !isValidTsfBackupZip(tempFile)) {
                return null;
            }

            String finalName = sanitizeBackupFileName(rawName);
            File target = new File(targetDir, finalName);
            if (target.exists()) {
                target.delete();
            }
            if (!tempFile.renameTo(target)) {
                copyFile(tempFile, target);
                tempFile.delete();
            }
            return (target.exists() && target.length() >= 22L) ? target : null;
        } catch (Throwable ignored) {
            return null;
        } finally {
            closeQuietly(in);
            closeQuietly(out);
            if (tempFile.exists()) {
                tempFile.delete();
            }
        }
    }

    private static boolean isValidTsfBackupZip(File file) {
        ZipInputStream zis = null;
        try {
            zis = new ZipInputStream(new BufferedInputStream(new FileInputStream(file)));
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                String name = entry.getName();
                if ("database.db".equals(name) || "config.xml".equals(name) || "theme.xml".equals(name)) {
                    return true;
                }
            }
            return false;
        } catch (Throwable ignored) {
            return false;
        } finally {
            closeQuietly(zis);
        }
    }

    private static File resolveWritableBackupDir(Context context) {
        try {
            File publicDir = d.d();
            if (publicDir != null) {
                if (!publicDir.exists()) {
                    publicDir.mkdirs();
                }
                if (publicDir.isDirectory() && canWriteDir(publicDir)) {
                    return publicDir;
                }
            }
        } catch (Throwable ignored) {
        }
        return getPrivateBackupDir(context, true);
    }

    private static File getPrivateBackupDir(Context context, boolean create) {
        try {
            File base = context.getExternalFilesDir(null);
            if (base == null) {
                base = context.getFilesDir();
            }
            if (base == null) {
                return null;
            }
            File dir = new File(base, "TSFShell_data");
            if (create && !dir.exists()) {
                dir.mkdirs();
            }
            return dir.isDirectory() ? dir : null;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static boolean canWriteDir(File dir) {
        File probe = new File(dir, ".tsf_probe_" + System.currentTimeMillis());
        try {
            if (probe.createNewFile()) {
                probe.delete();
                return true;
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static String queryDisplayName(Context context, Uri uri) {
        Cursor cursor = null;
        try {
            cursor = context.getContentResolver().query(
                    uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
            if (cursor != null && cursor.moveToFirst()) {
                String name = cursor.getString(0);
                if (name != null && name.trim().length() > 0) {
                    return name.trim();
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (cursor != null) {
                try {
                    cursor.close();
                } catch (Throwable ignored) {
                }
            }
        }
        String segment = uri.getLastPathSegment();
        if (segment != null) {
            int slash = Math.max(segment.lastIndexOf('/'), segment.lastIndexOf(':'));
            if (slash >= 0 && slash + 1 < segment.length()) {
                segment = segment.substring(slash + 1);
            }
            if (segment.trim().length() > 0) {
                return segment.trim();
            }
        }
        return "backup_" + System.currentTimeMillis() + ".config";
    }

    private static String sanitizeBackupFileName(String rawName) {
        String name = rawName == null ? "" : rawName.trim();
        name = name.replace('/', '_').replace('\\', '_').replace('\0', '_');
        while (name.startsWith(".")) {
            name = name.substring(1);
        }
        if (name.length() == 0) {
            name = "backup_" + System.currentTimeMillis();
        }
        if (!name.toLowerCase(Locale.US).endsWith(".config")) {
            name = name + ".config";
        }
        return name;
    }

    private static void copyFile(File src, File dst) throws Exception {
        InputStream in = null;
        FileOutputStream out = null;
        try {
            in = new BufferedInputStream(new FileInputStream(src));
            out = new FileOutputStream(dst, false);
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.flush();
        } finally {
            closeQuietly(in);
            closeQuietly(out);
        }
    }

    private static void closeQuietly(Closeable c) {
        if (c != null) {
            try {
                c.close();
            } catch (Throwable ignored) {
            }
        }
    }

    private static boolean isZh(Context context) {
        try {
            Configuration cfg = context.getResources().getConfiguration();
            Locale locale = (Build.VERSION.SDK_INT >= 24 && !cfg.getLocales().isEmpty())
                    ? cfg.getLocales().get(0) : cfg.locale;
            return locale != null && "zh".equalsIgnoreCase(locale.getLanguage());
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static String getImportButtonText(Context context) {
        return isZh(context) ? "从文件导入" : "Import file";
    }

    public static String getNoPickerText(Context context) {
        return isZh(context) ? "无法打开系统文件选择器" : "Unable to open file picker";
    }

    private static String getImportSuccessText(Context context, String fileName) {
        return isZh(context)
                ? "已导入备份 " + fileName + "，请在列表中点击恢复"
                : "Imported " + fileName + ". Tap it to restore.";
    }

    private static String getInvalidBackupText(Context context) {
        return isZh(context)
                ? "无效的 TSF 桌面备份文件（请选择 .config 备份）"
                : "Invalid TSF backup file (.config required)";
    }
}
