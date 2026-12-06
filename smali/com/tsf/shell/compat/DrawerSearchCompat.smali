.class public final Lcom/tsf/shell/compat/DrawerSearchCompat;
.super Ljava/lang/Object;
.source "DrawerSearchCompat.java"


# static fields
.field private static final DRAWABLE_ALLAPPS_GOOGLE_ICON:I = 0x7f020064

.field public static final ENGINE_BAIDU:I = 0x1

.field public static final ENGINE_BING:I = 0x2

.field private static final ENGINE_COUNT:I = 0x6

.field public static final ENGINE_DUCKDUCKGO:I = 0x5

.field public static final ENGINE_GOOGLE:I = 0x3

.field public static final ENGINE_SOGOU:I = 0x4

.field public static final ENGINE_SYSTEM:I = 0x0

.field private static final PREF_KEY_ENGINE:Ljava/lang/String; = "preference_drawer_search_engine"

.field private static volatile sEngine:Ljava/lang/Integer;

.field private static sLoadedLogoEngine:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, -0x1

    sput v0, Lcom/tsf/shell/compat/DrawerSearchCompat;->sLoadedLogoEngine:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()[Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getAllEngineLabels()[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$100(Ljava/lang/Object;)V
    .locals 0

    invoke-static {p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->refreshSearchBarOnGl(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getCancelLabel()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$300(I)V
    .locals 0

    invoke-static {p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->launchSearchOnUi(I)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 0

    invoke-static {p0, p1}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryStart(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method

.method private static clampEngine(I)I
    .locals 1

    if-ltz p0, :cond_1

    const/4 v0, 0x6

    if-lt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method public static ensureLogoTexture(Lcom/censivn/C3DEngine/api/element/TextureElement;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngine()I

    move-result v0

    iget v1, p0, Lcom/censivn/C3DEngine/api/element/TextureElement;->id:I

    if-eqz v1, :cond_1

    sget v1, Lcom/tsf/shell/compat/DrawerSearchCompat;->sLoadedLogoEngine:I

    if-ne v1, v0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/censivn/C3DEngine/a;->g()Lcom/censivn/C3DEngine/b/c/f;

    move-result-object v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    iget v2, p0, Lcom/censivn/C3DEngine/api/element/TextureElement;->id:I

    if-eqz v2, :cond_3

    invoke-virtual {v1, p0}, Lcom/censivn/C3DEngine/b/c/f;->a(Lcom/censivn/C3DEngine/api/element/TextureElement;)V

    :cond_3
    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->loadAssetLogo(I)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_4

    :try_start_0
    invoke-virtual {v1, p0, v2}, Lcom/censivn/C3DEngine/b/c/f;->a(Lcom/censivn/C3DEngine/api/element/TextureElement;Landroid/graphics/Bitmap;)V

    sput v0, Lcom/tsf/shell/compat/DrawerSearchCompat;->sLoadedLogoEngine:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    throw p0

    :cond_4
    const v2, 0x7f020064

    invoke-virtual {v1, p0, v2}, Lcom/censivn/C3DEngine/b/c/f;->a(Lcom/censivn/C3DEngine/api/element/TextureElement;I)V

    sput v0, Lcom/tsf/shell/compat/DrawerSearchCompat;->sLoadedLogoEngine:I

    :goto_0
    return-void
.end method

.method private static getAllEngineLabels()[Ljava/lang/String;
    .locals 4

    const/4 v0, 0x6

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-static {v2}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngineLabel(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method private static getCancelLabel()Ljava/lang/String;
    .locals 2

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "zh"

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u53d6\u6d88"

    return-object v0

    :cond_0
    const-string v0, "Cancel"

    return-object v0
.end method

.method public static getCurrentEngineLabel()Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngine()I

    move-result v0

    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngineLabel(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getCurrentLocale()Ljava/util/Locale;
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/censivn/C3DEngine/a;->d()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    if-eqz v0, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v1, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    if-eqz v1, :cond_1

    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    return-object v0
.end method

.method public static getEngine()I
    .locals 3

    sget-object v0, Lcom/tsf/shell/compat/DrawerSearchCompat;->sEngine:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0

    :cond_0
    nop

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/tsf/shell/manager/b/e;->aD()Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "preference_drawer_search_engine"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Lcom/tsf/shell/compat/DrawerSearchCompat;->clampEngine(I)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_0

    :catchall_0
    move-exception v1

    :goto_0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sput-object v1, Lcom/tsf/shell/compat/DrawerSearchCompat;->sEngine:Ljava/lang/Integer;

    return v0
.end method

.method public static getEngineLabel(I)Ljava/lang/String;
    .locals 5

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const-string v3, "zh"

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->isTraditionalChinese(Ljava/util/Locale;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    invoke-static {p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->clampEngine(I)I

    move-result p0

    packed-switch p0, :pswitch_data_0

    if-eqz v3, :cond_7

    if-eqz v1, :cond_6

    const-string p0, "\u7cfb\u7d71\u9810\u8a2d"

    goto :goto_5

    :pswitch_0
    const-string p0, "DuckDuckGo"

    return-object p0

    :pswitch_1
    if-eqz v3, :cond_2

    const-string p0, "\u641c\u72d7"

    goto :goto_2

    :cond_2
    const-string p0, "Sogou"

    :goto_2
    return-object p0

    :pswitch_2
    const-string p0, "Google"

    return-object p0

    :pswitch_3
    if-eqz v3, :cond_4

    if-eqz v1, :cond_3

    const-string p0, "\u5fc5\u61c9"

    goto :goto_3

    :cond_3
    const-string p0, "\u5fc5\u5e94"

    goto :goto_3

    :cond_4
    const-string p0, "Bing"

    :goto_3
    return-object p0

    :pswitch_4
    if-eqz v3, :cond_5

    const-string p0, "\u767e\u5ea6"

    goto :goto_4

    :cond_5
    const-string p0, "Baidu"

    :goto_4
    return-object p0

    :cond_6
    const-string p0, "\u7cfb\u7edf\u9ed8\u8ba4"

    goto :goto_5

    :cond_7
    const-string p0, "System default"

    :goto_5
    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getLogoWidthUnit()F
    .locals 1

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngine()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const/high16 v0, 0x43700000    # 240.0f

    return v0

    :pswitch_0
    const v0, 0x43c08000    # 385.0f

    return v0

    :pswitch_1
    const/high16 v0, 0x436b0000    # 235.0f

    return v0

    :pswitch_2
    const/high16 v0, 0x437a0000    # 250.0f

    return v0

    :pswitch_3
    const/high16 v0, 0x43480000    # 200.0f

    return v0

    :pswitch_4
    const/high16 v0, 0x43610000    # 225.0f

    return v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getPreferenceTitle()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getCurrentLocale()Ljava/util/Locale;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v1, "zh"

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->isTraditionalChinese(Ljava/util/Locale;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u62bd\u5c5c\u641c\u5c0b\u5217"

    goto :goto_0

    :cond_0
    const-string v0, "\u62bd\u5c49\u641c\u7d22\u680f"

    :goto_0
    return-object v0

    :cond_1
    const-string v0, "Drawer search bar"

    return-object v0
.end method

.method private static isTraditionalChinese(Ljava/util/Locale;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    const-string v1, "zh"

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    const-string v2, "TW"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_3

    const-string v2, "HK"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "MO"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "Hant"

    invoke-virtual {p0}, Ljava/util/Locale;->getScript()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v3

    :cond_4
    :goto_1
    return v0
.end method

.method public static isVoiceVisible()Z
    .locals 2

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngine()I

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method public static launchSearch()V
    .locals 3

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngine()I

    move-result v0

    invoke-static {}, Lcom/censivn/C3DEngine/a;->a()Lcom/censivn/C3DEngine/b/c/c;

    move-result-object v1

    new-instance v2, Lcom/tsf/shell/compat/DrawerSearchCompat$2;

    invoke-direct {v2, v0}, Lcom/tsf/shell/compat/DrawerSearchCompat$2;-><init>(I)V

    if-eqz v1, :cond_0

    invoke-virtual {v1, v2}, Lcom/censivn/C3DEngine/b/c/c;->a(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_0
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method private static launchSearchOnUi(I)V
    .locals 2

    invoke-static {}, Lcom/censivn/C3DEngine/a;->d()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "android.search.action.GLOBAL_SEARCH"

    packed-switch p0, :pswitch_data_0

    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryStart(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    if-nez p0, :cond_7

    new-instance p0, Landroid/content/Intent;

    const-string v1, "android.intent.action.WEB_SEARCH"

    invoke-direct {p0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryStart(Landroid/content/Context;Landroid/content/Intent;)Z

    goto :goto_0

    :pswitch_0
    const-string p0, "com.duckduckgo.mobile.android"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryLaunchPackages(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "https://duckduckgo.com"

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    :cond_1
    return-void

    :pswitch_1
    const-string p0, "com.sogou.activity.src"

    const-string v1, "sogou.mobile.explorer"

    filled-new-array {p0, v1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryLaunchPackages(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    const-string p0, "https://www.sogou.com"

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    :cond_2
    return-void

    :pswitch_2
    new-instance p0, Landroid/content/Intent;

    invoke-direct {p0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.google.android.googlequicksearchbox"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryStart(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0

    if-eqz p0, :cond_3

    return-void

    :cond_3
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryLaunchPackages(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "https://www.google.com"

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    :cond_4
    return-void

    :pswitch_3
    const-string p0, "com.microsoft.bing"

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryLaunchPackages(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_5

    const-string p0, "https://www.bing.com"

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    :cond_5
    return-void

    :pswitch_4
    const-string p0, "com.baidu.searchbox"

    const-string v1, "com.baidu.searchbox.lite"

    filled-new-array {p0, v1}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryLaunchPackages(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "https://www.baidu.com"

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    :cond_6
    return-void

    :cond_7
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static launchVoiceSearch()V
    .locals 3

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->getEngine()I

    move-result v0

    invoke-static {}, Lcom/tsf/shell/compat/DrawerSearchCompat;->isVoiceVisible()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/censivn/C3DEngine/a;->a()Lcom/censivn/C3DEngine/b/c/c;

    move-result-object v1

    new-instance v2, Lcom/tsf/shell/compat/DrawerSearchCompat$3;

    invoke-direct {v2, v0}, Lcom/tsf/shell/compat/DrawerSearchCompat$3;-><init>(I)V

    if-eqz v1, :cond_1

    invoke-virtual {v1, v2}, Lcom/censivn/C3DEngine/b/c/c;->a(Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method private static loadAssetLogo(I)Landroid/graphics/Bitmap;
    .locals 3

    packed-switch p0, :pswitch_data_0

    const-string p0, "search_logos/search.png"

    goto :goto_0

    :pswitch_0
    nop

    const-string p0, "search_logos/duckduckgo.png"

    goto :goto_0

    :pswitch_1
    nop

    const-string p0, "search_logos/sogou.png"

    goto :goto_0

    :pswitch_2
    nop

    const-string p0, "search_logos/google.png"

    goto :goto_0

    :pswitch_3
    nop

    const-string p0, "search_logos/bing.png"

    goto :goto_0

    :pswitch_4
    nop

    const-string p0, "search_logos/baidu.png"

    :goto_0
    nop

    const/4 v0, 0x0

    :try_start_0
    invoke-static {}, Lcom/censivn/C3DEngine/a;->d()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v2, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, v0, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_1

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :cond_1
    :goto_1
    return-object v0

    :catchall_1
    move-exception v1

    goto :goto_3

    :cond_2
    :goto_2
    nop

    nop

    return-object v0

    :catchall_2
    move-exception p0

    move-object p0, v0

    :goto_3
    nop

    if-eqz p0, :cond_3

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    :cond_3
    :goto_4
    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static openUrl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string p1, "android.intent.category.BROWSABLE"

    invoke-virtual {v0, p1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0, v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryStart(Landroid/content/Context;Landroid/content/Intent;)Z

    return-void
.end method

.method private static refreshSearchBarOnGl(Ljava/lang/Object;)V
    .locals 4

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "g"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method public static setEngine(I)V
    .locals 2

    invoke-static {p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->clampEngine(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sput-object v0, Lcom/tsf/shell/compat/DrawerSearchCompat;->sEngine:Ljava/lang/Integer;

    :try_start_0
    invoke-static {}, Lcom/tsf/shell/manager/b/e;->aC()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "preference_drawer_search_engine"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return-void
.end method

.method public static showPicker(Lcom/censivn/C3DEngine/b/e/j;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->showPickerInternal(Lcom/censivn/C3DEngine/b/e/j;Ljava/lang/Object;)V

    return-void
.end method

.method public static showPickerForBar(Ljava/lang/Object;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0, p0}, Lcom/tsf/shell/compat/DrawerSearchCompat;->showPickerInternal(Lcom/censivn/C3DEngine/b/e/j;Ljava/lang/Object;)V

    return-void
.end method

.method private static showPickerInternal(Lcom/censivn/C3DEngine/b/e/j;Ljava/lang/Object;)V
    .locals 2

    invoke-static {}, Lcom/censivn/C3DEngine/a;->a()Lcom/censivn/C3DEngine/b/c/c;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Lcom/tsf/shell/compat/DrawerSearchCompat$1;

    invoke-direct {v1, p0, p1}, Lcom/tsf/shell/compat/DrawerSearchCompat$1;-><init>(Lcom/censivn/C3DEngine/b/e/j;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Lcom/censivn/C3DEngine/b/c/c;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static varargs tryLaunchPackages(Landroid/content/Context;[Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_2

    :try_start_0
    aget-object v3, p1, v2

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {p0, v3}, Lcom/tsf/shell/compat/DrawerSearchCompat;->tryStart(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    goto :goto_1

    :catchall_0
    move-exception v3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method private static tryStart(Landroid/content/Context;Landroid/content/Intent;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v1, 0x10000000

    :try_start_0
    invoke-virtual {p1, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p1, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    return v0

    :cond_2
    :goto_0
    return v0
.end method
