package com.tsf.shell.compat;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;

import com.censivn.C3DEngine.api.element.TextureElement;

import java.io.InputStream;
import java.lang.reflect.Method;
import java.util.Locale;

/**
 * Configurable search bar for the App Drawer search overlay.
 * Supports System default, Baidu, Bing, Google, Sogou, and DuckDuckGo,
 * with unified pure-white icon + English brand name PNG logos in assets/search_logos/,
 * long-press quick switching, and app-first / browser-fallback launch.
 */
public final class DrawerSearchCompat {
    private static final String PREF_KEY_ENGINE = "preference_drawer_search_engine";

    public static final int ENGINE_SYSTEM = 0;
    public static final int ENGINE_BAIDU = 1;
    public static final int ENGINE_BING = 2;
    public static final int ENGINE_GOOGLE = 3;
    public static final int ENGINE_SOGOU = 4;
    public static final int ENGINE_DUCKDUCKGO = 5;
    private static final int ENGINE_COUNT = 6;

    private static final int DRAWABLE_ALLAPPS_GOOGLE_ICON = 0x7f020064;

    private static volatile Integer sEngine;
    private static int sLoadedLogoEngine = -1;

    private DrawerSearchCompat() {
    }

    public static int getEngine() {
        Integer cached = sEngine;
        if (cached != null) {
            return cached.intValue();
        }
        int value = ENGINE_SYSTEM;
        try {
            SharedPreferences sp = com.tsf.shell.manager.b.e.aD();
            if (sp != null) {
                value = clampEngine(sp.getInt(PREF_KEY_ENGINE, ENGINE_SYSTEM));
            }
        } catch (Throwable ignored) {
        }
        sEngine = Integer.valueOf(value);
        return value;
    }

    public static void setEngine(int engine) {
        int clamped = clampEngine(engine);
        sEngine = Integer.valueOf(clamped);
        try {
            SharedPreferences.Editor editor = com.tsf.shell.manager.b.e.aC();
            if (editor != null) {
                editor.putInt(PREF_KEY_ENGINE, clamped).apply();
            }
        } catch (Throwable ignored) {
        }
    }

    private static int clampEngine(int engine) {
        if (engine < 0 || engine >= ENGINE_COUNT) {
            return ENGINE_SYSTEM;
        }
        return engine;
    }

    public static boolean isVoiceVisible() {
        int engine = getEngine();
        return engine == ENGINE_SYSTEM || engine == ENGINE_GOOGLE;
    }

    /** Logical width matching each 3x PNG's exact aspect ratio over 76 logical height. */
    public static float getLogoWidthUnit() {
        switch (getEngine()) {
            case ENGINE_BAIDU:
                return 225f;
            case ENGINE_BING:
                return 200f;
            case ENGINE_GOOGLE:
                return 250f;
            case ENGINE_SOGOU:
                return 235f;
            case ENGINE_DUCKDUCKGO:
                return 385f;
            case ENGINE_SYSTEM:
            default:
                return 240f;
        }
    }

    public static String getPreferenceTitle() {
        Locale locale = getCurrentLocale();
        if (locale != null && "zh".equalsIgnoreCase(locale.getLanguage())) {
            return isTraditionalChinese(locale) ? "抽屜搜尋列" : "抽屉搜索栏";
        }
        return "Drawer search bar";
    }

    public static String getCurrentEngineLabel() {
        return getEngineLabel(getEngine());
    }

    public static String getEngineLabel(int engine) {
        Locale locale = getCurrentLocale();
        boolean zh = locale != null && "zh".equalsIgnoreCase(locale.getLanguage());
        boolean trad = zh && isTraditionalChinese(locale);
        switch (clampEngine(engine)) {
            case ENGINE_BAIDU:
                return zh ? "百度" : "Baidu";
            case ENGINE_BING:
                return zh ? (trad ? "必應" : "必应") : "Bing";
            case ENGINE_GOOGLE:
                return "Google";
            case ENGINE_SOGOU:
                return zh ? "搜狗" : "Sogou";
            case ENGINE_DUCKDUCKGO:
                return "DuckDuckGo";
            case ENGINE_SYSTEM:
            default:
                return zh ? (trad ? "系統預設" : "系统默认") : "System default";
        }
    }

    private static String getCancelLabel() {
        Locale locale = getCurrentLocale();
        if (locale != null && "zh".equalsIgnoreCase(locale.getLanguage())) {
            return "取消";
        }
        return "Cancel";
    }

    private static String[] getAllEngineLabels() {
        String[] labels = new String[ENGINE_COUNT];
        for (int i = 0; i < ENGINE_COUNT; i++) {
            labels[i] = getEngineLabel(i);
        }
        return labels;
    }

    /** Opens the engine picker from App Drawer Preferences. */
    public static void showPicker(final com.censivn.C3DEngine.b.e.j prefItem) {
        showPickerInternal(prefItem, null);
    }

    /** Opens the engine picker when long-pressing the drawer search bar itself. */
    public static void showPickerForBar(final Object searchBar) {
        showPickerInternal(null, searchBar);
    }

    private static void showPickerInternal(
            final com.censivn.C3DEngine.b.e.j prefItem,
            final Object searchBar) {
        com.censivn.C3DEngine.b.c.c dispatcher = com.censivn.C3DEngine.a.a();
        if (dispatcher == null) {
            return;
        }
        dispatcher.a(new Runnable() {
            @Override
            public void run() {
                try {
                    Context context = com.censivn.C3DEngine.a.d();
                    if (context == null) {
                        return;
                    }
                    int current = getEngine();
                    AlertDialog.Builder builder = new AlertDialog.Builder(context);
                    builder.setTitle(getPreferenceTitle());
                    builder.setSingleChoiceItems(
                            getAllEngineLabels(),
                            current,
                            new DialogInterface.OnClickListener() {
                                @Override
                                public void onClick(DialogInterface dialog, int which) {
                                    setEngine(which);
                                    dialog.dismiss();
                                    final String label = getCurrentEngineLabel();
                                    com.censivn.C3DEngine.b.c.c d = com.censivn.C3DEngine.a.a();
                                    if (d != null) {
                                        d.c(new Runnable() {
                                            @Override
                                            public void run() {
                                                if (prefItem != null) {
                                                    prefItem.b(label);
                                                }
                                                if (searchBar != null) {
                                                    refreshSearchBarOnGl(searchBar);
                                                }
                                            }
                                        });
                                    }
                                }
                            });
                    builder.setNegativeButton(getCancelLabel(), null);
                    builder.create().show();
                } catch (Throwable ignored) {
                }
            }
        });
    }

    private static void refreshSearchBarOnGl(Object searchBar) {
        try {
            Method m = searchBar.getClass().getMethod("g");
            m.invoke(searchBar);
        } catch (Throwable ignored) {
        }
    }

    public static void launchSearch() {
        final int engine = getEngine();
        com.censivn.C3DEngine.b.c.c dispatcher = com.censivn.C3DEngine.a.a();
        Runnable task = new Runnable() {
            @Override
            public void run() {
                launchSearchOnUi(engine);
            }
        };
        if (dispatcher != null) {
            dispatcher.a(task);
        } else {
            task.run();
        }
    }

    public static void launchVoiceSearch() {
        final int engine = getEngine();
        if (!isVoiceVisible()) {
            return;
        }
        com.censivn.C3DEngine.b.c.c dispatcher = com.censivn.C3DEngine.a.a();
        Runnable task = new Runnable() {
            @Override
            public void run() {
                Context context = com.censivn.C3DEngine.a.d();
                if (context == null) {
                    return;
                }
                if (engine == ENGINE_GOOGLE) {
                    Intent scoped = new Intent("android.speech.action.WEB_SEARCH");
                    scoped.setPackage("com.google.android.googlequicksearchbox");
                    if (tryStart(context, scoped)) {
                        return;
                    }
                }
                tryStart(context, new Intent("android.speech.action.WEB_SEARCH"));
            }
        };
        if (dispatcher != null) {
            dispatcher.a(task);
        } else {
            task.run();
        }
    }

    private static void launchSearchOnUi(int engine) {
        Context context = com.censivn.C3DEngine.a.d();
        if (context == null) {
            return;
        }
        switch (engine) {
            case ENGINE_BAIDU:
                if (!tryLaunchPackages(context, "com.baidu.searchbox", "com.baidu.searchbox.lite")) {
                    openUrl(context, "https://www.baidu.com");
                }
                return;
            case ENGINE_BING:
                if (!tryLaunchPackages(context, "com.microsoft.bing")) {
                    openUrl(context, "https://www.bing.com");
                }
                return;
            case ENGINE_GOOGLE: {
                Intent googleGlobal = new Intent("android.search.action.GLOBAL_SEARCH");
                googleGlobal.setPackage("com.google.android.googlequicksearchbox");
                if (tryStart(context, googleGlobal)) {
                    return;
                }
                if (!tryLaunchPackages(context, "com.google.android.googlequicksearchbox")) {
                    openUrl(context, "https://www.google.com");
                }
                return;
            }
            case ENGINE_SOGOU:
                if (!tryLaunchPackages(context, "com.sogou.activity.src", "sogou.mobile.explorer")) {
                    openUrl(context, "https://www.sogou.com");
                }
                return;
            case ENGINE_DUCKDUCKGO:
                if (!tryLaunchPackages(context, "com.duckduckgo.mobile.android")) {
                    openUrl(context, "https://duckduckgo.com");
                }
                return;
            case ENGINE_SYSTEM:
            default:
                if (!tryStart(context, new Intent("android.search.action.GLOBAL_SEARCH"))) {
                    tryStart(context, new Intent(Intent.ACTION_WEB_SEARCH));
                }
        }
    }

    private static boolean tryLaunchPackages(Context context, String... packages) {
        PackageManager pm = context.getPackageManager();
        if (pm == null) {
            return false;
        }
        for (int i = 0; i < packages.length; i++) {
            try {
                Intent launch = pm.getLaunchIntentForPackage(packages[i]);
                if (launch != null && tryStart(context, launch)) {
                    return true;
                }
            } catch (Throwable ignored) {
            }
        }
        return false;
    }

    private static void openUrl(Context context, String url) {
        Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse(url));
        intent.addCategory(Intent.CATEGORY_BROWSABLE);
        tryStart(context, intent);
    }

    private static boolean tryStart(Context context, Intent intent) {
        if (context == null || intent == null) {
            return false;
        }
        try {
            intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
            PackageManager pm = context.getPackageManager();
            if (pm != null && intent.resolveActivity(pm) == null) {
                return false;
            }
            context.startActivity(intent);
            return true;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Ensures the search bar logo texture matches the currently selected engine.
     * Must be invoked on the GL thread (from onDrawStart or g()).
     */
    public static void ensureLogoTexture(TextureElement tex) {
        if (tex == null) {
            return;
        }
        int engine = getEngine();
        if (tex.id != 0 && sLoadedLogoEngine == engine) {
            return;
        }
        com.censivn.C3DEngine.b.c.f tm = com.censivn.C3DEngine.a.g();
        if (tm == null) {
            return;
        }
        if (tex.id != 0) {
            tm.a(tex);
        }
        Bitmap bitmap = loadAssetLogo(engine);
        if (bitmap != null) {
            try {
                tm.a(tex, bitmap);
                sLoadedLogoEngine = engine;
            } finally {
                bitmap.recycle();
            }
        } else {
            tm.a(tex, DRAWABLE_ALLAPPS_GOOGLE_ICON);
            sLoadedLogoEngine = engine;
        }
    }

    private static Bitmap loadAssetLogo(int engine) {
        String assetName;
        switch (engine) {
            case ENGINE_BAIDU:
                assetName = "search_logos/baidu.png";
                break;
            case ENGINE_BING:
                assetName = "search_logos/bing.png";
                break;
            case ENGINE_GOOGLE:
                assetName = "search_logos/google.png";
                break;
            case ENGINE_SOGOU:
                assetName = "search_logos/sogou.png";
                break;
            case ENGINE_DUCKDUCKGO:
                assetName = "search_logos/duckduckgo.png";
                break;
            case ENGINE_SYSTEM:
            default:
                assetName = "search_logos/search.png";
                break;
        }
        InputStream in = null;
        try {
            Context context = com.censivn.C3DEngine.a.d();
            if (context == null || context.getAssets() == null) {
                return null;
            }
            in = context.getAssets().open(assetName);
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inPreferredConfig = Bitmap.Config.ARGB_8888;
            return BitmapFactory.decodeStream(in, null, opts);
        } catch (Throwable ignored) {
            return null;
        } finally {
            if (in != null) {
                try {
                    in.close();
                } catch (Throwable ignored) {
                }
            }
        }
    }

    private static Locale getCurrentLocale() {
        try {
            Context context = com.censivn.C3DEngine.a.d();
            if (context != null && context.getResources() != null) {
                Configuration config = context.getResources().getConfiguration();
                if (config != null) {
                    if (Build.VERSION.SDK_INT >= 24 && !config.getLocales().isEmpty()) {
                        return config.getLocales().get(0);
                    }
                    if (config.locale != null) {
                        return config.locale;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return Locale.getDefault();
    }

    private static boolean isTraditionalChinese(Locale locale) {
        if (locale == null || !"zh".equalsIgnoreCase(locale.getLanguage())) {
            return false;
        }
        String country = locale.getCountry();
        if ("TW".equalsIgnoreCase(country) || "HK".equalsIgnoreCase(country) || "MO".equalsIgnoreCase(country)) {
            return true;
        }
        return Build.VERSION.SDK_INT >= 21 && "Hant".equalsIgnoreCase(locale.getScript());
    }
}
