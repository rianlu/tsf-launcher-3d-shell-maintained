package com.tsf.shell.compat;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.ClipData;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.Configuration;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.provider.OpenableColumns;
import android.util.LruCache;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.AdapterView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListAdapter;
import android.widget.ListView;
import android.widget.RelativeLayout;
import android.widget.Toast;

import com.tsf.shell.plugin.fontspicker.FontsPickerActivity;
import com.tsf.shell.plugin.fontspicker.a;
import com.tsf.shell.plugin.fontspicker.b;
import com.tsf.shell.plugin.fontspicker.c;

import java.io.BufferedInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;

/**
 * Modern SAF-based custom font importer for FontsPickerActivity.
 * Allows users on Android 11-16 (where Android/data is restricted) to pick .ttf/.otf
 * files from any location without storage permissions, validates and copies them into
 * the app's private external fonts directory, prioritizes imported fonts at the top of
 * the list, and supports long-pressing to remove imported fonts.
 */
public final class FontImportCompat {
    public static final int REQUEST_IMPORT_FONT = 0x4649;
    private static final long MAX_FONT_BYTES = 64L * 1024L * 1024L;
    private static final String IMPORT_BUTTON_TAG = "tsf_font_import_btn";
    private static final LruCache<String, Typeface> sPreviewTypefaceCache =
            new LruCache<String, Typeface>(64);
    private static Field sItemPkgField;
    private static Field sItemTypeField;
    private static Field sItemPathField;

    private FontImportCompat() {
    }

    public static void setupHeaderAndList(final Activity activity, final ListView listView) {
        if (activity == null) {
            return;
        }
        try {
            if (Build.VERSION.SDK_INT >= 21) {
                Window window = activity.getWindow();
                if (window != null) {
                    window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS);
                    window.setStatusBarColor(0xFF1C262B);
                }
            }
        } catch (Throwable ignored) {
        }

        try {
            String pkg = activity.getPackageName();
            int scanBtnId = activity.getResources().getIdentifier("imageView1", "id", pkg);
            if (scanBtnId != 0) {
                View scanBtn = activity.findViewById(scanBtnId);
                if (scanBtn != null && scanBtn.getParent() instanceof LinearLayout) {
                    LinearLayout header = (LinearLayout) scanBtn.getParent();
                    if (header.findViewWithTag(IMPORT_BUTTON_TAG) == null) {
                        View importBtn = createImportIconButton(activity, pkg);
                        int scanIndex = header.indexOfChild(scanBtn);
                        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                                dp(activity, 54),
                                ViewGroup.LayoutParams.MATCH_PARENT);
                        header.addView(importBtn, scanIndex >= 0 ? scanIndex : header.getChildCount(), lp);
                    }
                }
            }
        } catch (Throwable ignored) {
        }

        if (listView != null) {
            listView.setOnItemLongClickListener(new AdapterView.OnItemLongClickListener() {
                @Override
                public boolean onItemLongClick(AdapterView<?> parent, View view, int position, long id) {
                    return onFontItemLongClick(activity, listView, position);
                }
            });
        }
    }

    private static View createImportIconButton(final Activity activity, String pkg) {
        RelativeLayout container = new RelativeLayout(activity);
        container.setTag(IMPORT_BUTTON_TAG);
        container.setContentDescription(getImportButtonText(activity));
        container.setClickable(true);
        container.setFocusable(true);

        int selectorId = activity.getResources().getIdentifier(
                "fonts_list_background_selector", "drawable", pkg);
        if (selectorId != 0) {
            container.setBackgroundResource(selectorId);
        }

        ImageView icon = new ImageView(activity);
        int iconPx = dp(activity, 25);
        icon.setImageBitmap(createImportIconBitmap(iconPx));
        icon.setScaleType(ImageView.ScaleType.FIT_CENTER);

        RelativeLayout.LayoutParams iconLp = new RelativeLayout.LayoutParams(iconPx, iconPx);
        iconLp.addRule(RelativeLayout.CENTER_IN_PARENT);
        container.addView(icon, iconLp);

        container.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                launchFontFilePicker(activity);
            }
        });
        return container;
    }

    /**
     * Draws a crisp pure-white import icon (downward arrow into tray) matching
     * the visual weight and 25dp sizing of fonts_activity_ico_search.
     */
    private static Bitmap createImportIconBitmap(int sizePx) {
        int s = Math.max(48, sizePx);
        Bitmap bmp = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(bmp);

        Paint stroke = new Paint(Paint.ANTI_ALIAS_FLAG);
        stroke.setColor(0xFFFFFFFF);
        stroke.setStyle(Paint.Style.STROKE);
        stroke.setStrokeWidth(s * 0.125f);
        stroke.setStrokeCap(Paint.Cap.ROUND);
        stroke.setStrokeJoin(Paint.Join.ROUND);

        // Downward arrow shaft
        float cx = s * 0.50f;
        canvas.drawLine(cx, s * 0.13f, cx, s * 0.62f, stroke);

        // Arrowhead
        Path head = new Path();
        head.moveTo(s * 0.28f, s * 0.43f);
        head.lineTo(cx, s * 0.65f);
        head.lineTo(s * 0.72f, s * 0.43f);
        canvas.drawPath(head, stroke);

        // Open tray at bottom
        Path tray = new Path();
        tray.moveTo(s * 0.14f, s * 0.64f);
        tray.lineTo(s * 0.14f, s * 0.85f);
        tray.lineTo(s * 0.86f, s * 0.85f);
        tray.lineTo(s * 0.86f, s * 0.64f);
        canvas.drawPath(tray, stroke);

        return bmp;
    }

    public static void showScanOptionsDialog(final FontsPickerActivity activity) {
        if (activity == null) {
            return;
        }
        String[] items = new String[]{
                getScanLocalOptionText(activity),
                getScanAppsOptionText(activity)
        };
        new AlertDialog.Builder(activity)
                .setTitle(getScanDialogTitleText(activity))
                .setItems(items, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        activity.startFontScan(which == 1);
                    }
                })
                .setNegativeButton(getCancelText(activity), null)
                .show();
    }

    public static void launchFontFilePicker(Activity activity) {
        if (activity == null) {
            return;
        }
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        intent.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
        try {
            activity.startActivityForResult(intent, REQUEST_IMPORT_FONT);
            return;
        } catch (ActivityNotFoundException ignored) {
        } catch (Throwable ignored) {
        }

        try {
            Intent fallback = new Intent(Intent.ACTION_GET_CONTENT);
            fallback.addCategory(Intent.CATEGORY_OPENABLE);
            fallback.setType("*/*");
            fallback.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
            activity.startActivityForResult(fallback, REQUEST_IMPORT_FONT);
        } catch (Throwable ignored) {
            Toast.makeText(activity, getNoPickerText(activity), Toast.LENGTH_SHORT).show();
        }
    }

    public static boolean handleActivityResult(
            final Activity activity, int requestCode, int resultCode, Intent data) {
        if (requestCode != REQUEST_IMPORT_FONT) {
            return false;
        }
        if (activity == null || resultCode != Activity.RESULT_OK || data == null) {
            return true;
        }

        final List<Uri> uris = new ArrayList<Uri>();
        ClipData clip = data.getClipData();
        if (clip != null && clip.getItemCount() > 0) {
            for (int i = 0; i < clip.getItemCount(); i++) {
                ClipData.Item item = clip.getItemAt(i);
                if (item != null && item.getUri() != null) {
                    uris.add(item.getUri());
                }
            }
        } else if (data.getData() != null) {
            uris.add(data.getData());
        }

        if (uris.isEmpty()) {
            return true;
        }

        final Context appContext = activity.getApplicationContext();
        new Thread(new Runnable() {
            @Override
            public void run() {
                int imported = 0;
                int failed = 0;
                for (int i = 0; i < uris.size(); i++) {
                    if (importSingleUri(appContext, uris.get(i))) {
                        imported++;
                    } else {
                        failed++;
                    }
                }
                final int finalImported = imported;
                final int finalFailed = failed;
                activity.runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        if (activity.isFinishing()) {
                            return;
                        }
                        if (finalImported > 0) {
                            refreshFontList(activity, true);
                            Toast.makeText(activity,
                                    getImportedToastText(activity, finalImported, finalFailed),
                                    Toast.LENGTH_LONG).show();
                        } else {
                            Toast.makeText(activity,
                                    getInvalidFontText(activity),
                                    Toast.LENGTH_LONG).show();
                        }
                    }
                });
            }
        }, "FontImportWorker").start();

        return true;
    }

    public static Typeface getCachedPreviewTypeface(Object fontItem) {
        String key = buildFontCacheKey(fontItem);
        if (key == null) {
            return null;
        }
        return sPreviewTypefaceCache.get(key);
    }

    public static void putCachedPreviewTypeface(Object fontItem, Typeface typeface) {
        if (typeface == null) {
            return;
        }
        String key = buildFontCacheKey(fontItem);
        if (key != null) {
            sPreviewTypefaceCache.put(key, typeface);
        }
    }

    private static void evictExternalPreviewCache(String canonicalPath) {
        if (canonicalPath != null) {
            sPreviewTypefaceCache.remove("|external|" + canonicalPath);
        }
    }

    private static String buildFontCacheKey(Object fontItem) {
        if (fontItem == null) {
            return null;
        }
        try {
            if (sItemPkgField == null || sItemTypeField == null || sItemPathField == null) {
                Class<?> cls = fontItem.getClass();
                sItemPkgField = cls.getField("a");
                sItemTypeField = cls.getField("b");
                sItemPathField = cls.getField("c");
            }
            Object pkg = sItemPkgField.get(fontItem);
            Object type = sItemTypeField.get(fontItem);
            Object path = sItemPathField.get(fontItem);
            return (pkg instanceof String ? (String) pkg : "")
                    + "|" + (type instanceof String ? (String) type : "")
                    + "|" + (path instanceof String ? (String) path : "");
        } catch (Throwable ignored) {
            return null;
        }
    }

    /**
     * Replaces the legacy ASCII-only regex and case-sensitive "ttf" check.
     * Supports .ttf and .otf (case-insensitive) with Chinese, spaces, and Unicode names.
     */
    public static boolean isSupportedFontFile(String fileName) {
        if (fileName == null || fileName.length() < 5) {
            return false;
        }
        String lower = fileName.toLowerCase(Locale.US);
        return lower.endsWith(".ttf") || lower.endsWith(".otf");
    }

    /**
     * Moves user-imported ("external") fonts to the top of the adapter's backing list
     * while preserving the relative order of all other entries.
     */
    @SuppressWarnings("unchecked")
    public static void prioritizeExternalFonts(ArrayList list) {
        if (list == null || list.size() <= 1) {
            return;
        }
        ArrayList<Object> externals = new ArrayList<Object>();
        ArrayList<Object> others = new ArrayList<Object>(list.size());
        Field typeField = null;
        for (int i = 0; i < list.size(); i++) {
            Object obj = list.get(i);
            String type = null;
            if (obj != null) {
                try {
                    if (typeField == null) {
                        typeField = obj.getClass().getField("b");
                    }
                    Object val = typeField.get(obj);
                    if (val instanceof String) {
                        type = (String) val;
                    }
                } catch (Throwable ignored) {
                }
            }
            if ("external".equals(type)) {
                externals.add(obj);
            } else {
                others.add(obj);
            }
        }
        if (externals.isEmpty()) {
            return;
        }
        list.clear();
        list.addAll(externals);
        list.addAll(others);
    }

    private static boolean importSingleUri(Context context, Uri uri) {
        if (context == null || uri == null) {
            return false;
        }
        File fontsDir = resolveFontsDir(context);
        if (fontsDir == null) {
            return false;
        }

        String displayName = queryDisplayName(context, uri);
        File tempFile = new File(fontsDir, ".importing_" + System.currentTimeMillis() + ".tmp");
        InputStream in = null;
        FileOutputStream out = null;
        try {
            InputStream raw = context.getContentResolver().openInputStream(uri);
            if (raw == null) {
                return false;
            }
            in = new BufferedInputStream(raw);
            byte[] header = new byte[4];
            int headerRead = readFully(in, header, 4);
            if (headerRead < 4) {
                return false;
            }
            String detectedExt = detectSfntExtension(header);
            if (detectedExt == null) {
                return false;
            }

            out = new FileOutputStream(tempFile, false);
            out.write(header, 0, 4);
            byte[] buf = new byte[16384];
            long total = 4L;
            int n;
            while ((n = in.read(buf)) > 0) {
                total += n;
                if (total > MAX_FONT_BYTES) {
                    return false;
                }
                out.write(buf, 0, n);
            }
            out.flush();
            out.close();
            out = null;
            in.close();
            in = null;

            if (total < 16L) {
                return false;
            }

            Typeface tf = Typeface.createFromFile(tempFile);
            if (tf == null) {
                return false;
            }

            String finalName = sanitizeFontFileName(displayName, detectedExt);
            File target = new File(fontsDir, finalName);
            if (target.exists()) {
                target.delete();
            }
            if (!tempFile.renameTo(target)) {
                copyFile(tempFile, target);
                tempFile.delete();
            }
            if (!target.exists() || target.length() < 16L) {
                return false;
            }

            String canonicalPath;
            try {
                canonicalPath = target.getCanonicalPath();
            } catch (Throwable ignored) {
                canonicalPath = target.getAbsolutePath();
            }

            registerExternalFont(context, canonicalPath);
            evictExternalPreviewCache(canonicalPath);
            return true;
        } catch (Throwable ignored) {
            return false;
        } finally {
            closeQuietly(in);
            closeQuietly(out);
            if (tempFile.exists()) {
                tempFile.delete();
            }
        }
    }

    private static File resolveFontsDir(Context context) {
        File base = null;
        try {
            base = FontsPickerActivity.a(context);
        } catch (Throwable ignored) {
        }
        if (base == null) {
            try {
                base = context.getExternalFilesDir(null);
            } catch (Throwable ignored) {
            }
        }
        if (base == null) {
            base = context.getFilesDir();
        }
        if (base == null) {
            return null;
        }
        File fontsDir = new File(base, "fonts");
        if (!fontsDir.exists()) {
            fontsDir.mkdirs();
        }
        return fontsDir.isDirectory() ? fontsDir : null;
    }

    private static void registerExternalFont(Context context, String canonicalPath) {
        c db = c.a(context);
        if (db == null) {
            return;
        }
        String where = b.b + "=? AND " + b.a + "=?";
        String[] args = new String[]{canonicalPath, "external"};
        db.a(b.d, where, args);

        ContentValues values = new ContentValues();
        values.put(b.c, "");
        values.put(b.a, "external");
        values.put(b.b, canonicalPath);
        db.a(b.d, values);
    }

    private static boolean onFontItemLongClick(
            final Activity activity, final ListView listView, int position) {
        if (position <= 0) {
            return false;
        }
        ListAdapter adapter = listView.getAdapter();
        if (!(adapter instanceof a)) {
            return false;
        }
        final Object item;
        final String itemType;
        final String itemPath;
        try {
            Method getFontMethod = adapter.getClass().getMethod("a", int.class);
            item = getFontMethod.invoke(adapter, Integer.valueOf(position));
            if (item == null) {
                return false;
            }
            Object typeObj = item.getClass().getField("b").get(item);
            Object pathObj = item.getClass().getField("c").get(item);
            itemType = typeObj instanceof String ? (String) typeObj : null;
            itemPath = pathObj instanceof String ? (String) pathObj : null;
        } catch (Throwable ignored) {
            return false;
        }
        if (!"external".equals(itemType) || itemPath == null) {
            return false;
        }

        final File file = new File(itemPath);
        final String displayName = file.getName();
        new AlertDialog.Builder(activity)
                .setTitle(getDeleteTitleText(activity))
                .setMessage(displayName)
                .setPositiveButton(getDeleteConfirmText(activity), new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            if (file.exists()) {
                                file.delete();
                            }
                            c db = c.a(activity.getApplicationContext());
                            if (db != null) {
                                db.a(b.d, b.b + "=? AND " + b.a + "=?",
                                        new String[]{itemPath, "external"});
                            }
                            evictExternalPreviewCache(itemPath);
                        } catch (Throwable ignored) {
                        }
                        refreshFontList(activity, false);
                        Toast.makeText(activity, getDeletedToastText(activity), Toast.LENGTH_SHORT).show();
                    }
                })
                .setNegativeButton(getCancelText(activity), null)
                .show();
        return true;
    }

    private static void refreshFontList(Activity activity, boolean scrollTop) {
        try {
            int listId = activity.getResources().getIdentifier("listView1", "id", activity.getPackageName());
            if (listId == 0) {
                return;
            }
            View v = activity.findViewById(listId);
            if (!(v instanceof ListView)) {
                return;
            }
            ListView lv = (ListView) v;
            ListAdapter adapter = lv.getAdapter();
            if (adapter instanceof a) {
                a fontAdapter = (a) adapter;
                fontAdapter.a();
                fontAdapter.notifyDataSetChanged();
                if (scrollTop) {
                    lv.setSelection(0);
                }
            }
        } catch (Throwable ignored) {
        }
    }

    private static String detectSfntExtension(byte[] h) {
        if (h == null || h.length < 4) {
            return null;
        }
        int b0 = h[0] & 0xFF;
        int b1 = h[1] & 0xFF;
        int b2 = h[2] & 0xFF;
        int b3 = h[3] & 0xFF;
        // TrueType: 00 01 00 00 or 'true'
        if ((b0 == 0x00 && b1 == 0x01 && b2 == 0x00 && b3 == 0x00)
                || (b0 == 't' && b1 == 'r' && b2 == 'u' && b3 == 'e')) {
            return ".ttf";
        }
        // OpenType CFF: 'OTTO'
        if (b0 == 'O' && b1 == 'T' && b2 == 'T' && b3 == 'O') {
            return ".otf";
        }
        // TrueType Collection: 'ttcf'
        if (b0 == 't' && b1 == 't' && b2 == 'c' && b3 == 'f') {
            return ".ttf";
        }
        return null;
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
        return "custom_" + System.currentTimeMillis();
    }

    private static String sanitizeFontFileName(String rawName, String fallbackExt) {
        String name = rawName == null ? "" : rawName.trim();
        name = name.replace('/', '_').replace('\\', '_').replace('\0', '_');
        while (name.startsWith(".")) {
            name = name.substring(1);
        }
        if (name.length() == 0) {
            name = "custom_" + System.currentTimeMillis();
        }
        String lower = name.toLowerCase(Locale.US);
        if (!lower.endsWith(".ttf") && !lower.endsWith(".otf")) {
            int dot = name.lastIndexOf('.');
            if (dot > 0) {
                name = name.substring(0, dot);
            }
            name = name + fallbackExt;
        }
        return name;
    }

    private static int readFully(InputStream in, byte[] buf, int len) throws Exception {
        int offset = 0;
        while (offset < len) {
            int n = in.read(buf, offset, len - offset);
            if (n < 0) {
                break;
            }
            offset += n;
        }
        return offset;
    }

    private static void copyFile(File src, File dst) throws Exception {
        InputStream in = null;
        FileOutputStream out = null;
        try {
            in = new BufferedInputStream(new java.io.FileInputStream(src));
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

    private static void closeQuietly(java.io.Closeable c) {
        if (c != null) {
            try {
                c.close();
            } catch (Throwable ignored) {
            }
        }
    }

    private static int dp(Context context, int dp) {
        float density = context.getResources().getDisplayMetrics().density;
        return Math.round(dp * density);
    }

    private static Locale getLocale(Context context) {
        try {
            Configuration cfg = context.getResources().getConfiguration();
            if (Build.VERSION.SDK_INT >= 24 && !cfg.getLocales().isEmpty()) {
                return cfg.getLocales().get(0);
            }
            if (cfg.locale != null) {
                return cfg.locale;
            }
        } catch (Throwable ignored) {
        }
        return Locale.getDefault();
    }

    private static boolean isZh(Context context) {
        Locale locale = getLocale(context);
        return locale != null && "zh".equalsIgnoreCase(locale.getLanguage());
    }

    private static boolean isTradZh(Context context) {
        Locale locale = getLocale(context);
        if (locale == null) {
            return false;
        }
        String script = Build.VERSION.SDK_INT >= 21 ? locale.getScript() : "";
        if ("Hant".equalsIgnoreCase(script)) {
            return true;
        }
        String country = locale.getCountry();
        return "TW".equalsIgnoreCase(country)
                || "HK".equalsIgnoreCase(country)
                || "MO".equalsIgnoreCase(country);
    }

    private static String getImportButtonText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "匯入字體" : "导入字体";
        }
        return "Import font";
    }

    private static String getScanDialogTitleText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "掃描字體" : "扫描字体";
        }
        return "Scan fonts";
    }

    private static String getScanLocalOptionText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "掃描本機與系統字體（推薦）" : "扫描本地与系统字体（推荐）";
        }
        return "Scan local & system fonts (Recommended)";
    }

    private static String getScanAppsOptionText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "深度掃描已安裝應用內字體" : "深度扫描已安装应用内字体";
        }
        return "Deep scan installed app fonts";
    }

    private static String getImportedToastText(Context context, int imported, int failed) {
        if (isZh(context)) {
            if (isTradZh(context)) {
                return failed > 0
                        ? "已匯入 " + imported + " 個字體（" + failed + " 個無效已略過），長按可刪除"
                        : "已匯入 " + imported + " 個字體，長按可刪除";
            }
            return failed > 0
                    ? "已导入 " + imported + " 个字体（" + failed + " 个无效已跳过），长按可删除"
                    : "已导入 " + imported + " 个字体，长按可删除";
        }
        return failed > 0
                ? "Imported " + imported + " font(s) (" + failed + " skipped); long-press to delete"
                : "Imported " + imported + " font(s); long-press to delete";
    }

    private static String getInvalidFontText(Context context) {
        if (isZh(context)) {
            return isTradZh(context)
                    ? "無法識別為有效字體檔（僅支援 .ttf / .otf）"
                    : "无法识别为有效字体文件（仅支持 .ttf / .otf）";
        }
        return "Not a valid font file (.ttf / .otf only)";
    }

    private static String getNoPickerText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "無法開啟系統檔案選擇器" : "无法打开系统文件选择器";
        }
        return "Unable to open system file picker";
    }

    private static String getDeleteTitleText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "刪除已匯入字體" : "删除已导入字体";
        }
        return "Delete imported font";
    }

    private static String getDeleteConfirmText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "刪除" : "删除";
        }
        return "Delete";
    }

    private static String getDeletedToastText(Context context) {
        if (isZh(context)) {
            return isTradZh(context) ? "已刪除字體" : "已删除字体";
        }
        return "Font deleted";
    }

    private static String getCancelText(Context context) {
        if (isZh(context)) {
            return "取消";
        }
        return "Cancel";
    }
}
