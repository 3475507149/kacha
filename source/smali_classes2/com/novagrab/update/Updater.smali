.class public final Lcom/novagrab/update/Updater;
.super Ljava/lang/Object;
.source "Updater.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/update/Updater$Remote;,
        Lcom/novagrab/update/Updater$Bars;
    }
.end annotation


# static fields
.field private static final API:Ljava/lang/String; = "https://api.github.com/repos/3475507149/kacha/releases/latest"

.field private static final LATEST:Ljava/lang/String; = "https://github.com/3475507149/kacha/releases/latest"

.field private static final OWNER:Ljava/lang/String; = "3475507149"

.field private static final PKG:Ljava/lang/String; = "com.kacha.app"

.field private static final PREF:Ljava/lang/String; = "kacha_update"

.field private static final REPO:Ljava/lang/String; = "kacha"

.field private static final TAG:Ljava/lang/String; = "KachaUpdater"

.field private static final VJSON:Ljava/lang/String; = "https://gcore.jsdelivr.net/gh/3475507149/kacha@main/version.json"

.field private static volatile sCancel:Z = false

.field private static sChecked:Z = false

.field private static sChecking:Z = false

.field private static sDownloading:Z = false

.field private static sPending:Lcom/novagrab/update/Updater$Remote;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/novagrab/update/Updater$Remote;
    .locals 1

    .line 43
    invoke-static {}, Lcom/novagrab/update/Updater;->fetch()Lcom/novagrab/update/Updater$Remote;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$1002(Z)Z
    .locals 0

    .line 43
    sput-boolean p0, Lcom/novagrab/update/Updater;->sDownloading:Z

    return p0
.end method

.method static synthetic access$102(Z)Z
    .locals 0

    .line 43
    sput-boolean p0, Lcom/novagrab/update/Updater;->sChecking:Z

    return p0
.end method

.method static synthetic access$1100(Landroid/app/Activity;Ljava/io/File;)V
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->install(Landroid/app/Activity;Ljava/io/File;)V

    return-void
.end method

.method static synthetic access$1200(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-static {p0, p1, p2}, Lcom/novagrab/update/Updater;->failed(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Landroid/app/Activity;)Ljava/lang/String;
    .locals 0

    .line 43
    invoke-static {p0}, Lcom/novagrab/update/Updater;->versionName(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$400(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Ljava/lang/String;)V
    .locals 0

    .line 43
    invoke-static {p0, p1, p2}, Lcom/novagrab/update/Updater;->dialog(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V
    .locals 0

    .line 43
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->startUpdate(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V

    return-void
.end method

.method static synthetic access$602(Lcom/novagrab/update/Updater$Remote;)Lcom/novagrab/update/Updater$Remote;
    .locals 0

    .line 43
    sput-object p0, Lcom/novagrab/update/Updater;->sPending:Lcom/novagrab/update/Updater$Remote;

    return-object p0
.end method

.method static synthetic access$800()Z
    .locals 1

    .line 43
    sget-boolean v0, Lcom/novagrab/update/Updater;->sCancel:Z

    return v0
.end method

.method static synthetic access$802(Z)Z
    .locals 0

    .line 43
    sput-boolean p0, Lcom/novagrab/update/Updater;->sCancel:Z

    return p0
.end method

.method static synthetic access$900(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 43
    invoke-static {p0, p1, p2, p3}, Lcom/novagrab/update/Updater;->download(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method private static askPermission(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V
    .locals 9

    .line 408
    sput-object p1, Lcom/novagrab/update/Updater;->sPending:Lcom/novagrab/update/Updater$Remote;

    .line 409
    invoke-static {p0}, Lcom/novagrab/update/Ui;->cardBody(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 411
    invoke-static {p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 412
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    const/16 v3, -0x3ac3

    const/high16 v4, 0x42c80000    # 100.0f

    const/4 v5, 0x0

    .line 413
    invoke-static {v3, v4, v5, v2, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 414
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x8

    .line 415
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->hgap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u8fd8\u5dee\u4e00\u6b65"

    .line 416
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v0, 0xa

    .line 418
    invoke-static {p0, v0}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u5141\u8bb8\u5b89\u88c5\u5e94\u7528"

    const/high16 v2, 0x41a80000    # 21.0f

    const v3, -0x90c01

    const/4 v4, 0x1

    .line 420
    invoke-static {p0, v1, v2, v3, v4}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0xc

    .line 421
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v1, "\u7cfb\u7edf\u8981\u6c42\u300c\u5494\u5693\u300d\u5148\u83b7\u5f97\u5b89\u88c5\u5e94\u7528\u7684\u6743\u9650\uff0c\u624d\u80fd\u88c5\u4e0a\u65b0\u7248\u672c\u3002\u70b9\u300c\u53bb\u5f00\u542f\u300d\u6253\u5f00\u5f00\u5173\uff0c\u8fd4\u56de\u540e\u4f1a\u81ea\u52a8\u7ee7\u7eed\u4e0b\u8f7d\u3002"

    .line 422
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0x14

    .line 423
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 425
    invoke-static {p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    .line 426
    invoke-static {p0, v2}, Lcom/novagrab/update/Ui;->ghost(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const-string v3, "\u53bb\u5f00\u542f"

    .line 427
    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->primary(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v6, 0x42380000    # 46.0f

    .line 428
    invoke-static {p0, v6}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v5, v7, v8}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    invoke-static {p0, v0}, Lcom/novagrab/update/Ui;->hgap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    invoke-static {p0, v6}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v0

    const v6, 0x3fa66666    # 1.3f

    invoke-static {v5, v0, v6}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 433
    invoke-static {p0, p1, v4}, Lcom/novagrab/update/Ui;->card(Landroid/app/Activity;Landroid/view/View;Z)Landroid/app/Dialog;

    move-result-object p1

    .line 434
    new-instance v0, Lcom/novagrab/update/Updater$6;

    invoke-direct {v0, p1, p0}, Lcom/novagrab/update/Updater$6;-><init>(Landroid/app/Dialog;Landroid/app/Activity;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 449
    new-instance p0, Lcom/novagrab/update/Updater$7;

    invoke-direct {p0, p1}, Lcom/novagrab/update/Updater$7;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static canInstall(Landroid/app/Activity;)Z
    .locals 0

    .line 401
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    const/4 p0, 0x1

    return p0
.end method

.method public static check(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :cond_1

    .line 75
    sget-boolean v0, Lcom/novagrab/update/Updater;->sChecking:Z

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/novagrab/update/Updater;->sChecked:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 76
    sput-boolean v0, Lcom/novagrab/update/Updater;->sChecked:Z

    .line 77
    sput-boolean v0, Lcom/novagrab/update/Updater;->sChecking:Z

    .line 78
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 79
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/novagrab/update/Updater$1;

    invoke-direct {v2, v0, p0}, Lcom/novagrab/update/Updater$1;-><init>(Landroid/os/Handler;Landroid/app/Activity;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 101
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method static cmp(Ljava/lang/String;Ljava/lang/String;)I
    .locals 7

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-nez p1, :cond_1

    return v1

    :cond_1
    const-string v2, "\\."

    .line 255
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 256
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 257
    array-length v2, p0

    array-length v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_6

    .line 259
    array-length v5, p0

    if-ge v4, v5, :cond_2

    aget-object v5, p0, v4

    invoke-static {v5}, Lcom/novagrab/update/Updater;->num(Ljava/lang/String;)I

    move-result v5

    goto :goto_1

    :cond_2
    move v5, v3

    .line 260
    :goto_1
    array-length v6, p1

    if-ge v4, v6, :cond_3

    aget-object v6, p1, v4

    invoke-static {v6}, Lcom/novagrab/update/Updater;->num(Ljava/lang/String;)I

    move-result v6

    goto :goto_2

    :cond_3
    move v6, v3

    :goto_2
    if-eq v5, v6, :cond_5

    if-ge v5, v6, :cond_4

    goto :goto_3

    :cond_4
    move v0, v1

    :goto_3
    return v0

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_6
    return v3
.end method

.method private static cut(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 197
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 198
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x1f4

    if-le v0, v1, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u2026"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private static dialog(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 298
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Ui;->cardBody(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 300
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 301
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    const v6, -0x83a301

    const/high16 v7, 0x42c80000    # 100.0f

    const/4 v8, 0x0

    .line 302
    invoke-static {v6, v7, v8, v5, v0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 303
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-static {v0, v6}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v0, v6}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 304
    invoke-static {v0, v4}, Lcom/novagrab/update/Ui;->hgap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "\u53d1\u73b0\u65b0\u7248\u672c"

    .line 305
    invoke-static {v0, v5}, Lcom/novagrab/update/Ui;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v3, 0xa

    .line 307
    invoke-static {v0, v3}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 309
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v5

    .line 310
    iget-object v6, v1, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    const/high16 v9, 0x41d80000    # 27.0f

    const v10, -0x90c01

    const/4 v11, 0x1

    invoke-static {v0, v6, v9, v10, v11}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 311
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 312
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v8, v11, v10}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v5, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 313
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "\u5f53\u524d "

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v12, p2

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const/high16 v12, 0x41300000    # 11.0f

    const v13, -0x858b6c

    invoke-static {v0, v9, v12, v13, v8}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/high16 v14, 0x41200000    # 10.0f

    .line 314
    invoke-static {v0, v14}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {v0, v11}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-static {v0, v14}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v0, v11}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v9, v15, v12, v14, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    const v11, -0xedeee7

    const v12, -0xd3d6c0

    .line 315
    invoke-static {v11, v7, v12, v10, v0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 316
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 317
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 318
    new-instance v5, Lcom/novagrab/update/Updater$2;

    invoke-direct {v5, v6}, Lcom/novagrab/update/Updater$2;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    const/16 v5, 0xe

    .line 332
    invoke-static {v0, v5}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 333
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Ui;->divider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 334
    invoke-static {v0, v5}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "\u66f4\u65b0\u5185\u5bb9"

    .line 336
    invoke-static {v0, v6}, Lcom/novagrab/update/Ui;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const v7, -0x565c3c

    .line 337
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 338
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 339
    invoke-static {v0, v4}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 341
    iget-object v4, v1, Lcom/novagrab/update/Updater$Remote;->notes:Ljava/lang/String;

    if-nez v4, :cond_0

    const-string v4, ""

    goto :goto_0

    :cond_0
    iget-object v4, v1, Lcom/novagrab/update/Updater$Remote;->notes:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 342
    :goto_0
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1

    const-string v4, "\u4fee\u590d\u4e86\u4e00\u4e9b\u95ee\u9898\uff0c\u5efa\u8bae\u66f4\u65b0\u3002"

    :cond_1
    invoke-static {v0, v4}, Lcom/novagrab/update/Ui;->body(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 343
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 344
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 345
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v4, 0x14

    .line 346
    invoke-static {v0, v4}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 348
    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    const-string v5, "\u7a0d\u540e"

    .line 349
    invoke-static {v0, v5}, Lcom/novagrab/update/Ui;->ghost(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    const-string v6, "\u7acb\u5373\u66f4\u65b0"

    .line 350
    invoke-static {v0, v6}, Lcom/novagrab/update/Ui;->primary(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v7, 0x42380000    # 46.0f

    .line 351
    invoke-static {v0, v7}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v8, v9, v10}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 352
    invoke-static {v0, v3}, Lcom/novagrab/update/Ui;->hgap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    invoke-static {v0, v7}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v3

    const v7, 0x3fa66666    # 1.3f

    invoke-static {v8, v3, v7}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v4, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 354
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v3, "\u5ffd\u7565\u6b64\u7248\u672c"

    const/high16 v4, 0x41300000    # 11.0f

    .line 356
    invoke-static {v0, v3, v4, v13, v8}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    .line 357
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x41700000    # 15.0f

    .line 358
    invoke-static {v0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v3, v8, v4, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 359
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v4, 0x1

    .line 361
    invoke-static {v0, v2, v4}, Lcom/novagrab/update/Ui;->card(Landroid/app/Activity;Landroid/view/View;Z)Landroid/app/Dialog;

    move-result-object v2

    .line 363
    new-instance v4, Lcom/novagrab/update/Updater$3;

    invoke-direct {v4, v2, v0, v1}, Lcom/novagrab/update/Updater$3;-><init>(Landroid/app/Dialog;Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 369
    new-instance v4, Lcom/novagrab/update/Updater$4;

    invoke-direct {v4, v2}, Lcom/novagrab/update/Updater$4;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 375
    new-instance v4, Lcom/novagrab/update/Updater$5;

    invoke-direct {v4, v0, v1, v2}, Lcom/novagrab/update/Updater$5;-><init>(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Landroid/app/Dialog;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static download(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 551
    invoke-static {p1}, Lcom/novagrab/update/Updater;->urls(Lcom/novagrab/update/Updater$Remote;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 553
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_1

    .line 554
    sget-boolean v1, Lcom/novagrab/update/Updater;->sCancel:Z

    if-nez v1, :cond_0

    .line 556
    new-instance v1, Lcom/novagrab/update/Updater$10;

    invoke-direct {v1, p2, v2}, Lcom/novagrab/update/Updater$10;-><init>(Lcom/novagrab/update/Updater$Bars;I)V

    invoke-virtual {p3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 564
    :try_start_0
    aget-object v1, v0, v2

    invoke-static {p0, v1, p1, p2, p3}, Lcom/novagrab/update/Updater;->one(Landroid/app/Activity;Ljava/lang/String;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v1

    .line 567
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "line "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 554
    :cond_0
    new-instance p0, Ljava/lang/Exception;

    const-string p1, "\u5df2\u53d6\u6d88"

    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    if-nez v1, :cond_2

    .line 570
    new-instance v1, Ljava/lang/Exception;

    const-string p0, "\u6ca1\u6709\u53ef\u7528\u7684\u4e0b\u8f7d\u5730\u5740"

    invoke-direct {v1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    :cond_2
    throw v1
.end method

.method private static downloadAndInstall(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V
    .locals 10

    .line 466
    sget-boolean v0, Lcom/novagrab/update/Updater;->sDownloading:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 467
    sput-boolean v0, Lcom/novagrab/update/Updater;->sDownloading:Z

    const/4 v1, 0x0

    .line 468
    sput-boolean v1, Lcom/novagrab/update/Updater;->sCancel:Z

    .line 469
    new-instance v6, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v6, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 470
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "download "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p1, Lcom/novagrab/update/Updater$Remote;->tag:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 472
    invoke-static {p0}, Lcom/novagrab/update/Ui;->cardBody(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 474
    invoke-static {p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 475
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x42c80000    # 100.0f

    const/4 v7, 0x0

    const v8, -0x83a301

    .line 476
    invoke-static {v8, v5, v1, v7, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 477
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-static {p0, v7}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p0, v7}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v5, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 478
    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->hgap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v4, "\u6b63\u5728\u4e0b\u8f7d"

    .line 479
    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 480
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v3, 0xa

    .line 481
    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 483
    invoke-static {p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 484
    iget-object v5, p1, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    const/high16 v7, 0x41b00000    # 22.0f

    const v9, -0x90c01

    invoke-static {p0, v5, v7, v9, v0}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 485
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v1, v0, v7}, Lcom/novagrab/update/Ui;->lp(IIF)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v5, "0%"

    const/high16 v7, 0x41600000    # 14.0f

    .line 486
    invoke-static {p0, v5, v7, v8, v0}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const-string v5, "sans-serif-medium"

    .line 487
    invoke-static {v5, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 488
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 489
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v4, 0xe

    .line 491
    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 492
    invoke-static {p0}, Lcom/novagrab/update/Ui;->progress(Landroid/content/Context;)Landroid/widget/ProgressBar;

    move-result-object v4

    const/16 v5, 0x3e8

    .line 493
    invoke-virtual {v4, v5}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 494
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41000000    # 8.0f

    .line 495
    invoke-static {p0, v7}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v5, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 494
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    invoke-static {p0, v3}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v3, 0x41400000    # 12.0f

    const v5, -0x565c3c

    const-string v7, "\u6b63\u5728\u8fde\u63a5\u66f4\u65b0\u670d\u52a1\u5668 \u2026"

    .line 498
    invoke-static {p0, v7, v3, v5, v1}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 499
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v5, 0x14

    .line 500
    invoke-static {p0, v5}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v5, "\u53d6\u6d88"

    .line 502
    invoke-static {p0, v5}, Lcom/novagrab/update/Ui;->ghost(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    .line 503
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42300000    # 44.0f

    .line 504
    invoke-static {p0, v9}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 503
    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 506
    invoke-static {p0, v2, v1}, Lcom/novagrab/update/Ui;->card(Landroid/app/Activity;Landroid/view/View;Z)Landroid/app/Dialog;

    move-result-object v7

    .line 507
    new-instance v1, Lcom/novagrab/update/Updater$Bars;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/novagrab/update/Updater$Bars;-><init>(Lcom/novagrab/update/Updater$1;)V

    .line 508
    iput-object v4, v1, Lcom/novagrab/update/Updater$Bars;->bar:Landroid/widget/ProgressBar;

    .line 509
    iput-object v3, v1, Lcom/novagrab/update/Updater$Bars;->stat:Landroid/widget/TextView;

    .line 510
    iput-object v0, v1, Lcom/novagrab/update/Updater$Bars;->pct:Landroid/widget/TextView;

    .line 512
    new-instance v0, Lcom/novagrab/update/Updater$8;

    invoke-direct {v0, v7}, Lcom/novagrab/update/Updater$8;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 519
    new-instance v0, Ljava/lang/Thread;

    new-instance v8, Lcom/novagrab/update/Updater$9;

    move-object v2, v8

    move-object v3, p0

    move-object v4, p1

    move-object v5, v1

    invoke-direct/range {v2 .. v7}, Lcom/novagrab/update/Updater$9;-><init>(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;Landroid/app/Dialog;)V

    invoke-direct {v0, v8}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 546
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static failed(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 749
    invoke-static {p0}, Lcom/novagrab/update/Ui;->cardBody(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 751
    invoke-static {p0}, Lcom/novagrab/update/Ui;->row(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 752
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    const v4, -0xa392

    const/high16 v5, 0x42c80000    # 100.0f

    const/4 v6, 0x0

    .line 753
    invoke-static {v4, v5, v6, v3, p0}, Lcom/novagrab/update/Ui;->round(IFIFLandroid/content/Context;)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 754
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v4}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, 0x8

    .line 755
    invoke-static {p0, v2}, Lcom/novagrab/update/Ui;->hgap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v2, "\u66f4\u65b0\u4e2d\u65ad"

    .line 756
    invoke-static {p0, v2}, Lcom/novagrab/update/Ui;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 757
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0xa

    .line 758
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41a00000    # 20.0f

    const v2, -0x90c01

    const/4 v3, 0x1

    .line 760
    invoke-static {p0, p1, v1, v2, v3}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 p1, 0xc

    .line 761
    invoke-static {p0, p1}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 763
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x258

    .line 764
    invoke-static {p2, v1}, Lcom/novagrab/update/Ui;->ellipsize(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0x565c3c

    invoke-static {p0, p2, v1, v2, v6}, Lcom/novagrab/update/Ui;->tv(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const/high16 v1, 0x40800000    # 4.0f

    .line 765
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 766
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 767
    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 768
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {p2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 p1, 0x12

    .line 770
    invoke-static {p0, p1}, Lcom/novagrab/update/Ui;->gap(Landroid/content/Context;I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string p1, "\u77e5\u9053\u4e86"

    .line 772
    invoke-static {p0, p1}, Lcom/novagrab/update/Ui;->primary(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    .line 773
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42380000    # 46.0f

    .line 774
    invoke-static {p0, v1}, Lcom/novagrab/update/Ui;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {p2, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 773
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 776
    invoke-static {p0, v0, v3}, Lcom/novagrab/update/Ui;->card(Landroid/app/Activity;Landroid/view/View;Z)Landroid/app/Dialog;

    move-result-object p0

    .line 777
    new-instance p2, Lcom/novagrab/update/Updater$12;

    invoke-direct {p2, p0}, Lcom/novagrab/update/Updater$12;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private static fetch()Lcom/novagrab/update/Updater$Remote;
    .locals 5

    const-string v0, "KachaUpdater"

    .line 118
    :try_start_0
    invoke-static {}, Lcom/novagrab/update/Updater;->viaApi()Lcom/novagrab/update/Updater$Remote;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 120
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "api "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_0

    .line 124
    :try_start_1
    invoke-static {}, Lcom/novagrab/update/Updater;->viaJson()Lcom/novagrab/update/Updater$Remote;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v2

    .line 126
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "json "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_1
    if-nez v1, :cond_1

    .line 131
    :try_start_2
    invoke-static {}, Lcom/novagrab/update/Updater;->viaRedirect()Lcom/novagrab/update/Updater$Remote;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v2

    .line 133
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "redirect "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_2
    return-object v1
.end method

.method private static fromTag(Ljava/lang/String;)Lcom/novagrab/update/Updater$Remote;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 213
    :cond_0
    invoke-static {p0}, Lcom/novagrab/update/Updater;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 215
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 216
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_2

    return-object v0

    :cond_2
    const-string v0, "v"

    .line 217
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "V"

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 218
    :cond_3
    new-instance v0, Lcom/novagrab/update/Updater$Remote;

    invoke-direct {v0}, Lcom/novagrab/update/Updater$Remote;-><init>()V

    .line 219
    iput-object v1, v0, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    .line 220
    iput-object p0, v0, Lcom/novagrab/update/Updater$Remote;->tag:Ljava/lang/String;

    const-string p0, ""

    .line 221
    iput-object p0, v0, Lcom/novagrab/update/Updater$Remote;->notes:Ljava/lang/String;

    return-object v0
.end method

.method private static install(Landroid/app/Activity;Ljava/io/File;)V
    .locals 5

    .line 666
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "install begin canInstall="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/novagrab/update/Updater;->canInstall(Landroid/app/Activity;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    const-string v0, "android.intent.action.VIEW"

    .line 667
    invoke-static {p0, p1, v0}, Lcom/novagrab/update/Updater;->openInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p1, "install: ACTION_VIEW ok"

    .line 669
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 672
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "install: ACTION_VIEW failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, "android.intent.action.INSTALL_PACKAGE"

    .line 673
    invoke-static {p0, p1, v1}, Lcom/novagrab/update/Updater;->openInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    const-string p1, "install: ACTION_INSTALL_PACKAGE ok"

    .line 675
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 678
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "install: ACTION_INSTALL_PACKAGE failed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 679
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->viaSession(Landroid/app/Activity;Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_2

    const-string p1, "install: session ok"

    .line 681
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    .line 684
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "install: session failed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    .line 685
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n\u5b89\u88c5\u5305\u5df2\u4e0b\u8f7d\u5230\uff1a\n"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 686
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\u6ca1\u80fd\u8c03\u8d77\u5b89\u88c5"

    .line 685
    invoke-static {p0, v0, p1}, Lcom/novagrab/update/Updater;->failed(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static log(Landroid/content/Context;Ljava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    .line 788
    :try_start_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 790
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "update.log"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 791
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x10000

    cmp-long p0, v1, v3

    if-lez p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 792
    :cond_1
    new-instance p0, Ljava/io/FileOutputStream;

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    .line 793
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM-dd HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 794
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "utf-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 795
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static norm(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 237
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "v"

    .line 238
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, "V"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 239
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 240
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 241
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x30

    if-lt v4, v5, :cond_2

    const/16 v5, 0x39

    if-gt v4, v5, :cond_2

    .line 242
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const/16 v5, 0x2e

    if-ne v4, v5, :cond_3

    .line 243
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 246
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_2
    const-string v0, "."

    .line 247
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    .line 248
    :cond_4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_5

    const/4 p0, 0x0

    :cond_5
    return-object p0
.end method

.method private static num(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 268
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 269
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_2

    const/16 v3, 0x39

    if-le v2, v3, :cond_0

    goto :goto_1

    :cond_0
    mul-int/lit8 v1, v1, 0xa

    add-int/lit8 v2, v2, -0x30

    add-int/2addr v1, v2

    const v2, 0x186a0

    if-le v1, v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method public static onResume(Landroid/app/Activity;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    .line 106
    :cond_0
    sget-object v0, Lcom/novagrab/update/Updater;->sPending:Lcom/novagrab/update/Updater$Remote;

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/novagrab/update/Updater;->sDownloading:Z

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/novagrab/update/Updater;->canInstall(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 107
    sget-object v0, Lcom/novagrab/update/Updater;->sPending:Lcom/novagrab/update/Updater$Remote;

    const/4 v1, 0x0

    .line 108
    sput-object v1, Lcom/novagrab/update/Updater;->sPending:Lcom/novagrab/update/Updater$Remote;

    .line 109
    invoke-static {p0, v0}, Lcom/novagrab/update/Updater;->downloadAndInstall(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V

    :cond_1
    return-void
.end method

.method private static one(Landroid/app/Activity;Ljava/lang/String;Lcom/novagrab/update/Updater$Remote;Lcom/novagrab/update/Updater$Bars;Landroid/os/Handler;)Ljava/io/File;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 575
    new-instance v1, Ljava/net/URL;

    move-object/from16 v2, p1

    invoke-direct {v1, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v2, 0x1f40

    .line 576
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x61a8

    .line 577
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v2, 0x1

    .line 578
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const-string v3, "User-Agent"

    const-string v4, "Kacha-Android"

    .line 579
    invoke-virtual {v1, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 580
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    const/16 v4, 0xc8

    if-ne v3, v4, :cond_c

    .line 585
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v3

    int-to-long v11, v3

    const/4 v3, 0x0

    .line 586
    invoke-virtual {v0, v3}, Landroid/app/Activity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_0

    .line 587
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getCacheDir()Ljava/io/File;

    move-result-object v3

    :cond_0
    if-eqz v3, :cond_1

    .line 588
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 589
    :cond_1
    new-instance v13, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "update-"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v5, p2

    iget-object v5, v5, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".apk"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v13, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 590
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 591
    :cond_2
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 592
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v14

    const/high16 v4, 0x20000

    new-array v15, v4, [B

    const-wide/16 v16, 0x0

    move-wide/from16 v4, v16

    move-wide v6, v4

    .line 598
    :goto_0
    :try_start_0
    invoke-virtual {v14, v15}, Ljava/io/InputStream;->read([B)I

    move-result v8

    const/4 v9, 0x0

    if-lez v8, :cond_6

    .line 599
    sget-boolean v10, Lcom/novagrab/update/Updater;->sCancel:Z

    if-nez v10, :cond_5

    .line 600
    invoke-virtual {v3, v15, v9, v8}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v8, v8

    add-long v18, v4, v8

    .line 602
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v20

    sub-long v4, v20, v6

    const-wide/16 v8, 0xfa

    cmp-long v4, v4, v8

    if-lez v4, :cond_4

    cmp-long v4, v11, v16

    if-lez v4, :cond_3

    const-wide/16 v4, 0x3e8

    mul-long v4, v4, v18

    .line 605
    div-long/2addr v4, v11

    long-to-int v4, v4

    goto :goto_1

    :cond_3
    const/4 v4, -0x1

    :goto_1
    move v5, v4

    .line 608
    new-instance v9, Lcom/novagrab/update/Updater$11;

    move-object v4, v9

    move-object/from16 v6, p3

    move-wide/from16 v7, v18

    move-object v2, v9

    move-wide v9, v11

    invoke-direct/range {v4 .. v10}, Lcom/novagrab/update/Updater$11;-><init>(ILcom/novagrab/update/Updater$Bars;JJ)V

    move-object/from16 v4, p4

    invoke-virtual {v4, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-wide/from16 v6, v20

    goto :goto_2

    :cond_4
    move-object/from16 v4, p4

    :goto_2
    move-wide/from16 v4, v18

    const/4 v2, 0x1

    goto :goto_0

    .line 599
    :cond_5
    new-instance v0, Ljava/lang/Exception;

    const-string v2, "\u5df2\u53d6\u6d88"

    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 625
    :cond_6
    :try_start_1
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 626
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 630
    :catchall_0
    :try_start_2
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 633
    :catchall_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 635
    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x4e20

    cmp-long v1, v1, v3

    if-ltz v1, :cond_b

    .line 639
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, v13}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    :try_start_3
    const-string v2, "AndroidManifest.xml"

    .line 642
    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_7

    const-string v2, "classes.dex"

    invoke-virtual {v1, v2}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v2, :cond_7

    const/4 v2, 0x1

    goto :goto_3

    :cond_7
    move v2, v9

    .line 644
    :goto_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v2, :cond_a

    .line 650
    invoke-virtual/range {p0 .. p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v13}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v9}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    if-eqz v1, :cond_9

    const-string v2, "com.kacha.app"

    .line 651
    iget-object v3, v1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    .line 655
    iget v2, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static/range {p0 .. p0}, Lcom/novagrab/update/Updater;->versionCode(Landroid/app/Activity;)I

    move-result v3

    if-le v2, v3, :cond_8

    .line 659
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "downloaded "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "B vc="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v1, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/novagrab/update/Updater;->log(Landroid/content/Context;Ljava/lang/String;)V

    return-object v13

    .line 656
    :cond_8
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 657
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u7248\u672c\u6ca1\u6709\u53d8\u5316\uff0c\u7a0d\u540e\u518d\u8bd5"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 652
    :cond_9
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 653
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u5b89\u88c5\u5305\u4e0d\u6b63\u786e"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    .line 647
    :cond_a
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 648
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u4e0d\u662f\u6709\u6548\u7684\u5b89\u88c5\u5305"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_2
    move-exception v0

    .line 644
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    .line 645
    throw v0

    .line 636
    :cond_b
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 637
    new-instance v0, Ljava/lang/Exception;

    const-string v1, "\u6587\u4ef6\u4e0d\u5b8c\u6574"

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_3
    move-exception v0

    .line 625
    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V

    .line 626
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 630
    :catchall_4
    :try_start_5
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 633
    :catchall_5
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 634
    throw v0

    .line 582
    :cond_c
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 583
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "HTTP "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static openInstaller(Landroid/app/Activity;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 692
    :try_start_0
    invoke-static {p1}, Lcom/novagrab/update/UpdateProvider;->uriFor(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 693
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "application/vnd.android.package-archive"

    .line 694
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    const/4 p1, 0x1

    .line 695
    invoke-virtual {v0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "android.intent.action.INSTALL_PACKAGE"

    .line 696
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "android.intent.extra.NOT_UNKNOWN_SOURCE"

    .line 697
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "android.intent.extra.RETURN_RESULT"

    const/4 v1, 0x0

    .line 698
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 700
    :cond_0
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x0

    return-object p0

    :catchall_0
    move-exception p0

    .line 703
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u6253\u5f00\u5b89\u88c5\u5668\u5931\u8d25("

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")\uff1a"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 203
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 206
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 207
    :cond_0
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 208
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v1, "utf-8"

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    return-object p0
.end method

.method private static startUpdate(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V
    .locals 1

    .line 391
    invoke-static {p0}, Lcom/novagrab/update/Updater;->canInstall(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 392
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->askPermission(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V

    return-void

    .line 395
    :cond_0
    invoke-static {p0, p1}, Lcom/novagrab/update/Updater;->downloadAndInstall(Landroid/app/Activity;Lcom/novagrab/update/Updater$Remote;)V

    return-void
.end method

.method private static urls(Lcom/novagrab/update/Updater$Remote;)[Ljava/lang/String;
    .locals 6

    .line 226
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "/Kacha-"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/novagrab/update/Updater$Remote;->version:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".apk"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 227
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "@"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/novagrab/update/Updater$Remote;->tag:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 228
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://gcore.jsdelivr.net/gh/3475507149/kacha"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://gcore.jsdelivr.net/gh/3475507149/kacha@main"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "https://cdn.jsdelivr.net/gh/3475507149/kacha"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "https://github.com/3475507149/kacha/releases/download/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/novagrab/update/Updater$Remote;->tag:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, v3, v1, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static versionCode(Landroid/app/Activity;)I
    .locals 2

    const/4 v0, 0x0

    .line 288
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 289
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    return v0
.end method

.method private static versionName(Landroid/app/Activity;)Ljava/lang/String;
    .locals 2

    .line 279
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 280
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    const-string p0, "0"

    return-object p0
.end method

.method private static viaApi()Lcom/novagrab/update/Updater$Remote;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 140
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://api.github.com/repos/3475507149/kacha/releases/latest"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x1f40

    .line 141
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2ee0

    .line 142
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v1, "User-Agent"

    const-string v2, "Kacha-Android"

    .line 143
    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Accept"

    const-string v2, "application/vnd.github+json"

    .line 144
    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 145
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    .line 147
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v0, 0x0

    return-object v0

    .line 150
    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/update/Updater;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 151
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 152
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "tag_name"

    const-string v2, ""

    .line 153
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/update/Updater;->fromTag(Ljava/lang/String;)Lcom/novagrab/update/Updater$Remote;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v3, "body"

    .line 155
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/update/Updater;->cut(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/novagrab/update/Updater$Remote;->notes:Ljava/lang/String;

    :cond_1
    return-object v1
.end method

.method private static viaJson()Lcom/novagrab/update/Updater$Remote;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 161
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://gcore.jsdelivr.net/gh/3475507149/kacha@main/version.json"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/16 v1, 0x1f40

    .line 162
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2ee0

    .line 163
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v1, "User-Agent"

    const-string v2, "Kacha-Android"

    .line 164
    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_0

    .line 167
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 v0, 0x0

    return-object v0

    .line 170
    :cond_0
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/update/Updater;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    .line 171
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 172
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "version"

    const-string v2, ""

    .line 173
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "tag"

    invoke-virtual {v0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/update/Updater;->fromTag(Ljava/lang/String;)Lcom/novagrab/update/Updater$Remote;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v3, "notes"

    .line 175
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/update/Updater;->cut(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/novagrab/update/Updater$Remote;->notes:Ljava/lang/String;

    :cond_1
    return-object v1
.end method

.method private static viaRedirect()Lcom/novagrab/update/Updater$Remote;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 181
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://github.com/3475507149/kacha/releases/latest"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    const/4 v1, 0x0

    .line 182
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v1, 0x1f40

    .line 183
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2ee0

    .line 184
    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v1, "User-Agent"

    const-string v2, "Kacha-Android"

    .line 185
    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const-string v2, "Location"

    .line 187
    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 188
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    const/16 v0, 0x12c

    const/4 v3, 0x0

    if-lt v1, v0, :cond_2

    const/16 v0, 0x18f

    if-gt v1, v0, :cond_2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "/tag/"

    .line 190
    invoke-virtual {v2, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v0, v0, 0x5

    .line 192
    invoke-virtual {v2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/update/Updater;->fromTag(Ljava/lang/String;)Lcom/novagrab/update/Updater$Remote;

    move-result-object v0

    return-object v0

    :cond_2
    :goto_0
    return-object v3
.end method

.method private static viaSession(Landroid/app/Activity;Ljava/io/File;)Ljava/lang/String;
    .locals 8

    .line 710
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 711
    invoke-virtual {v0}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    move-result-object v0

    .line 712
    new-instance v1, Landroid/content/pm/PackageInstaller$SessionParams;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 714
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    .line 715
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    move-result v1

    .line 716
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    move-result-object v0

    const-string v3, "kacha.apk"

    const-wide/16 v4, 0x0

    .line 717
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v6

    move-object v2, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    move-result-object v2

    .line 718
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x20000

    new-array p1, p1, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 722
    :goto_0
    :try_start_1
    invoke-virtual {v3, p1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_0

    const/4 v5, 0x0

    invoke-virtual {v2, p1, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    .line 723
    :cond_0
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 726
    :try_start_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 730
    :catchall_0
    :try_start_3
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 734
    :catchall_1
    :try_start_4
    new-instance p1, Landroid/content/Intent;

    const-string v2, "com.novagrab.update.INSTALL_RESULT"

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 735
    invoke-virtual {p0}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0xa000000

    .line 736
    invoke-static {p0, v1, p1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    .line 738
    invoke-virtual {p0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V

    .line 739
    invoke-virtual {v0}, Landroid/content/pm/PackageInstaller$Session;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    const/4 p0, 0x0

    return-object p0

    :catchall_2
    move-exception p0

    .line 726
    :try_start_5
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 730
    :catchall_3
    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 733
    :catchall_4
    :try_start_7
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    :catchall_5
    move-exception p0

    .line 742
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u4f1a\u8bdd\u5b89\u88c5\u5931\u8d25\uff1a"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
