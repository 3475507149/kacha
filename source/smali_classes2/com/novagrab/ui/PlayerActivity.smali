.class public Lcom/novagrab/ui/PlayerActivity;
.super Landroid/app/Activity;
.source "PlayerActivity.java"

# interfaces
.implements Landroid/widget/MediaController$MediaPlayerControl;


# static fields
.field private static final ID_BANNER:I = 0x7f030005

.field private static final ID_CLOSE:I = 0x7f03000e

.field private static final ID_LAYOUT:I = 0x7f040005

.field private static final ID_VIDEO:I = 0x7f030050

.field private static final REFERER:Ljava/lang/String; = "https://www.bilibili.com/"

.field private static final START_TARGET:J = 0x200000L

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

.field private static final WATCHDOG_MS:I = 0x1f40


# instance fields
.field private banner:Landroid/widget/TextView;

.field private ctrl:Landroid/widget/MediaController;

.field private fallback:Z

.field private fallbackAt:J

.field private firstFrame:Z

.field private mdTries:I

.field private mp:Landroid/media/MediaPlayer;

.field private prepared:Z

.field private preparedAt:J

.field private spAt:J

.field private spLoaded:J

.field private speed:D

.field private src:Lcom/novagrab/dl/HttpSource;

.field private surfaceOk:Z

.field private final ticker:Ljava/lang/Runnable;

.field private final ui:Landroid/os/Handler;

.field private url:Ljava/lang/String;

.field private video:Landroid/widget/VideoView;

.field private warn:Ljava/lang/String;

.field private final watchdog:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 32
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 52
    const-string v0, ""

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    .line 53
    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    .line 63
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    .line 67
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    .line 68
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$1;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    .line 78
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$2;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    return-void
.end method

.method private static E(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 7

    .line 475
    const-string v0, "[P] "

    if-nez p1, :cond_1f

    .line 476
    :try_start_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 477
    return-void

    .line 479
    :cond_1f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 480
    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 481
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    .line 482
    const/4 v2, 0x0

    :goto_3e
    array-length v3, p1

    if-ge v2, v3, :cond_56

    const/4 v3, 0x4

    if-ge v2, v3, :cond_56

    .line 483
    const-string v3, " | "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, p1, v2

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 482
    add-int/lit8 v2, v2, 0x1

    goto :goto_3e

    .line 485
    :cond_56
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V
    :try_end_74
    .catchall {:try_start_4 .. :try_end_74} :catchall_75

    .line 487
    goto :goto_76

    .line 486
    :catchall_75
    move-exception p0

    .line 488
    :goto_76
    return-void
.end method

.method private static L(Ljava/lang/String;)V
    .registers 3

    .line 468
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[P] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V
    :try_end_16
    .catchall {:try_start_0 .. :try_end_16} :catchall_17

    .line 470
    goto :goto_18

    .line 469
    :catchall_17
    move-exception p0

    .line 471
    :goto_18
    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/PlayerActivity;)Z
    .registers 1

    .line 32
    iget-boolean p0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    return p0
.end method

.method static synthetic access$002(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 32
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    return p1
.end method

.method static synthetic access$100(Lcom/novagrab/ui/PlayerActivity;)Z
    .registers 1

    .line 32
    iget-boolean p0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 32
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startPlayback()V

    return-void
.end method

.method static synthetic access$1200(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1302(Lcom/novagrab/ui/PlayerActivity;J)J
    .registers 3

    .line 32
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->preparedAt:J

    return-wide p1
.end method

.method static synthetic access$1400(Lcom/novagrab/ui/PlayerActivity;Landroid/media/MediaPlayer;)Ljava/lang/String;
    .registers 2

    .line 32
    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .line 32
    invoke-static {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$1602(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 32
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->firstFrame:Z

    return p1
.end method

.method static synthetic access$1700(Lcom/novagrab/ui/PlayerActivity;II)V
    .registers 3

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    return-void
.end method

.method static synthetic access$200(Lcom/novagrab/ui/PlayerActivity;)Landroid/media/MediaPlayer;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    return-object p0
.end method

.method static synthetic access$400(Lcom/novagrab/ui/PlayerActivity;)I
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->reads()I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .registers 1

    .line 32
    invoke-static {p0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/novagrab/ui/PlayerActivity;ZII)V
    .registers 4

    .line 32
    invoke-direct {p0, p1, p2, p3}, Lcom/novagrab/ui/PlayerActivity;->fail(ZII)V

    return-void
.end method

.method static synthetic access$700(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->refreshBanner()V

    return-void
.end method

.method static synthetic access$800(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    return-object p0
.end method

.method private fail(ZII)V
    .registers 6

    .line 239
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    move v0, v1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 240
    :goto_8
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 241
    if-nez v0, :cond_11

    .line 242
    invoke-direct {p0, p2, p3}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 243
    return-void

    .line 245
    :cond_11
    if-eqz p1, :cond_37

    iget p1, p0, Lcom/novagrab/ui/PlayerActivity;->mdTries:I

    const/4 p2, 0x2

    if-ge p1, p2, :cond_37

    .line 247
    add-int/2addr p1, v1

    iput p1, p0, Lcom/novagrab/ui/PlayerActivity;->mdTries:I

    .line 248
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "retry md #"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/novagrab/ui/PlayerActivity;->mdTries:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 249
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startPlayback()V

    .line 250
    return-void

    .line 252
    :cond_37
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startFallback()V

    .line 253
    return-void
.end method

.method private headers()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 164
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 165
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 166
    const-string v1, "Referer"

    const-string v2, "https://www.bilibili.com/"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    return-object v0
.end method

.method private static host(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 458
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 459
    const/4 v1, 0x0

    if-gez v0, :cond_b

    move v0, v1

    goto :goto_d

    :cond_b
    add-int/lit8 v0, v0, 0x3

    :goto_d
    const/16 v2, 0x2f

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v0

    .line 460
    if-gez v0, :cond_16

    goto :goto_1a

    :cond_16
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    :goto_1a
    return-object p0

    .line 461
    :catchall_1b
    move-exception p0

    .line 462
    const-string p0, "?"

    return-object p0
.end method

.method private static mb(J)Ljava/lang/String;
    .registers 5

    .line 424
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_1e

    .line 425
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v1, 0x400

    div-long/2addr p0, v1

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 427
    :cond_1e
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide/high16 v1, 0x4130000000000000L    # 1048576.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static rate(D)Ljava/lang/String;
    .registers 5

    .line 417
    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    cmpl-double v2, p0, v0

    if-ltz v2, :cond_18

    .line 418
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    div-double/2addr p0, v0

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f MB/s"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 420
    :cond_18
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/high16 v1, 0x4090000000000000L    # 1024.0

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " KB/s"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private reads()I
    .registers 2

    .line 256
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_a

    :cond_6
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->reads()I

    move-result v0

    :goto_a
    return v0
.end method

.method private refreshBanner()V
    .registers 12

    .line 332
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const-wide/16 v1, 0x3e8

    const-wide/16 v3, 0x0

    if-eqz v0, :cond_46

    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-nez v0, :cond_46

    .line 333
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/novagrab/ui/PlayerActivity;->fallbackAt:J

    sub-long/2addr v5, v7

    div-long/2addr v5, v1

    .line 334
    cmp-long v0, v5, v3

    if-lez v0, :cond_46

    const-wide/16 v7, 0x3

    rem-long v7, v5, v7

    cmp-long v0, v7, v3

    if-nez v0, :cond_46

    .line 335
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "fallback \u672a\u5c31\u7eea "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "s playing="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v5, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v5}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 338
    :cond_46
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    if-nez v0, :cond_4b

    .line 339
    return-void

    .line 341
    :cond_4b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    .line 343
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    const-string v7, "\n"

    const-string v8, " / "

    if-eqz v0, :cond_95

    .line 344
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-nez v0, :cond_91

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-nez v0, :cond_60

    goto :goto_91

    .line 347
    :cond_60
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u8fb9\u4e0b\u8fb9\u64ad \u00b7 \u5df2\u53d6 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_148

    .line 345
    :cond_91
    :goto_91
    const-string v0, "\u8fb9\u4e0b\u8fb9\u64ad"

    goto/16 :goto_148

    .line 349
    :cond_95
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_bd

    .line 350
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u7f13\u51b2\u4e2d\u2026 \u5df2\u7b49 "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v3, p0, Lcom/novagrab/ui/PlayerActivity;->fallbackAt:J

    sub-long v3, v5, v3

    div-long/2addr v3, v1

    invoke-static {v3, v4}, Lcom/novagrab/ui/PlayerActivity;->secs(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\u7cfb\u7edf\u64ad\u653e\u5668\u6b63\u5728\u53d6\u6d41"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_148

    .line 352
    :cond_bd
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-nez v0, :cond_c5

    .line 353
    const-string v0, "\u6b63\u5728\u8fde\u63a5\u2026\n\u5148\u8fde\u4e0a B \u7ad9 CDN"

    goto/16 :goto_148

    .line 355
    :cond_c5
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    .line 356
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v2}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v9

    .line 357
    invoke-direct {p0, v0, v1, v5, v6}, Lcom/novagrab/ui/PlayerActivity;->sampleSpeed(JJ)V

    .line 358
    cmp-long v2, v9, v3

    const-string v3, "\u5df2\u53d6 "

    if-lez v2, :cond_f2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v9, v10}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_ff

    :cond_f2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    :goto_ff
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 359
    iget-wide v3, p0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    const-wide v8, 0x40dd4c0000000000L    # 30000.0

    cmpl-double v3, v3, v8

    if-ltz v3, :cond_12f

    .line 360
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-wide v3, p0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    invoke-static {v3, v4}, Lcom/novagrab/ui/PlayerActivity;->rate(D)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 362
    :cond_12f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-direct {p0, v0, v1}, Lcom/novagrab/ui/PlayerActivity;->startEta(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 364
    :goto_148
    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_160

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_160

    iget-wide v3, p0, Lcom/novagrab/ui/PlayerActivity;->preparedAt:J

    sub-long/2addr v5, v3

    const-wide/16 v3, 0x1388

    cmp-long v1, v5, v3

    if-lez v1, :cond_160

    const/4 v1, 0x1

    goto :goto_161

    :cond_160
    move v1, v2

    .line 366
    :goto_161
    if-eqz v1, :cond_16b

    .line 367
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 368
    return-void

    .line 370
    :cond_16b
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_176

    goto :goto_18d

    :cond_176
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_18d
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 372
    return-void
.end method

.method private safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;
    .registers 2

    .line 432
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p1

    .line 433
    :catchall_9
    move-exception p1

    .line 434
    const-string p1, "?"

    return-object p1
.end method

.method private sampleSpeed(JJ)V
    .registers 11

    .line 375
    iget-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_d

    .line 376
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    .line 377
    iput-wide p3, p0, Lcom/novagrab/ui/PlayerActivity;->spAt:J

    .line 378
    return-void

    .line 380
    :cond_d
    iget-wide v2, p0, Lcom/novagrab/ui/PlayerActivity;->spAt:J

    sub-long v2, p3, v2

    .line 381
    const-wide/16 v4, 0x190

    cmp-long v4, v2, v4

    if-gez v4, :cond_18

    .line 382
    return-void

    .line 384
    :cond_18
    sub-long v0, p1, v0

    long-to-double v0, v0

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v4

    long-to-double v2, v2

    div-double/2addr v0, v2

    .line 385
    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_2a

    .line 386
    move-wide v0, v2

    .line 388
    :cond_2a
    iget-wide v4, p0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    cmpg-double v2, v4, v2

    if-gtz v2, :cond_31

    goto :goto_3e

    :cond_31
    const-wide v2, 0x3fe3333333333333L    # 0.6

    mul-double/2addr v4, v2

    const-wide v2, 0x3fd999999999999aL    # 0.4

    mul-double/2addr v0, v2

    add-double/2addr v0, v4

    :goto_3e
    iput-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    .line 389
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    .line 390
    iput-wide p3, p0, Lcom/novagrab/ui/PlayerActivity;->spAt:J

    .line 391
    return-void
.end method

.method private static secs(J)Ljava/lang/String;
    .registers 8

    .line 410
    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    const-string v3, " \u79d2"

    if-ltz v2, :cond_27

    .line 411
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    div-long v4, p0, v0

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, " \u5206 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    rem-long/2addr p0, v0

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 413
    :cond_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private showError(II)V
    .registers 6

    .line 439
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "showError what="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " extra="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 440
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 441
    const-string v1, "\u64ad\u4e0d\u4e86\u8fd9\u4e00\u6863"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u89e3\u7801\u5668\u62d2\u7edd\u4e86\u8fd9\u6761\u6d41\uff08what="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ", extra="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\uff09\u3002\n\u5e38\u89c1\u539f\u56e0\uff1a\u8bbe\u5907\u4e0d\u652f\u6301\u8be5\u7f16\u7801\uff08\u5982 AV1\uff09\uff0c\u6216\u8fd9\u6761\u662f\u7eaf\u89c6\u9891\u8f68/\u7eaf\u97f3\u9891\u8f68\u3002\n\u53ef\u4ee5\u56de\u5230\u4e0a\u4e00\u9875\u6362 AVC \u6863\u4f4d\uff0c\u6216\u5148\u4e0b\u8f7d\u518d\u64ad\u5408\u5e76\u540e\u7684\u6587\u4ef6\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 442
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    move-object v0, p2

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 445
    const-string v0, "\u77e5\u9053\u4e86"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 446
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 447
    return-void
.end method

.method private startEta(J)Ljava/lang/String;
    .registers 9

    .line 395
    const-wide/32 v0, 0x200000

    cmp-long v2, p1, v0

    if-ltz v2, :cond_a

    .line 396
    const-string p1, "\u6570\u636e\u591f\u4e86\uff0c\u6b63\u5728\u89e3\u7801\u2026"

    return-object p1

    .line 398
    :cond_a
    iget-wide v2, p0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    const-wide v4, 0x40dd4c0000000000L    # 30000.0

    cmpg-double v4, v2, v4

    if-gez v4, :cond_18

    .line 399
    const-string p1, "\u6b63\u5728\u7f13\u51b2\u2026"

    return-object p1

    .line 401
    :cond_18
    sub-long/2addr v0, p1

    .line 402
    long-to-double p1, v0

    div-double/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-long p1, p1

    .line 403
    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-gez v2, :cond_27

    .line 404
    move-wide p1, v0

    .line 406
    :cond_27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9884\u8ba1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1, p2}, Lcom/novagrab/ui/PlayerActivity;->secs(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u540e\u5f00\u64ad"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private startFallback()V
    .registers 4

    .line 261
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    .line 262
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallbackAt:J

    .line 263
    const-string v0, "fallback: setVideoURI"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 264
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 265
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$10;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$10;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 277
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$11;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$11;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 286
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$12;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$12;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 293
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$13;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$13;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 301
    :try_start_3d
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;Ljava/util/Map;)V

    .line 302
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->requestFocus()Z
    :try_end_51
    .catchall {:try_start_3d .. :try_end_51} :catchall_52

    .line 306
    goto :goto_5c

    .line 303
    :catchall_52
    move-exception v0

    .line 304
    const-string v1, "setVideoURI \u5931\u8d25"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 305
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 307
    :goto_5c
    return-void
.end method

.method private startPlayback()V
    .registers 5

    .line 171
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    if-eqz v0, :cond_c0

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_c0

    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_e

    goto/16 :goto_c0

    .line 174
    :cond_e
    const-string v0, "startPlayback"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 175
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 177
    :try_start_1a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_22
    .catchall {:try_start_1a .. :try_end_22} :catchall_b4

    const-string v1, "file:"

    if-nez v0, :cond_47

    :try_start_26
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto :goto_47

    .line 181
    :cond_2f
    new-instance v0, Lcom/novagrab/dl/HttpSource;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/dl/HttpSource;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 182
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/media/MediaDataSource;)V

    .line 183
    const-string v0, "setDataSource(HttpSource) ok"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    goto :goto_66

    .line 178
    :cond_47
    :goto_47
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5c

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_5e

    :cond_5c
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    :goto_5e
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 179
    const-string v0, "local file"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 185
    :goto_66
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 186
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$6;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$6;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 203
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$7;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$7;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 212
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$8;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$8;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 219
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$9;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$9;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 228
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 229
    const-string v0, "prepareAsync"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 230
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 231
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_b3
    .catchall {:try_start_26 .. :try_end_b3} :catchall_b4

    .line 235
    goto :goto_bf

    .line 232
    :catchall_b4
    move-exception v0

    .line 233
    const-string v1, "startPlayback \u5931\u8d25"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 234
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v1}, Lcom/novagrab/ui/PlayerActivity;->fail(ZII)V

    .line 236
    :goto_bf
    return-void

    .line 172
    :cond_c0
    :goto_c0
    return-void
.end method

.method private teardown()V
    .registers 3

    .line 310
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 312
    :try_start_5
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 314
    goto :goto_a

    .line 313
    :catchall_9
    move-exception v0

    .line 316
    :goto_a
    :try_start_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    .line 318
    goto :goto_11

    .line 317
    :catchall_10
    move-exception v0

    .line 319
    :goto_11
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 321
    :cond_13
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_1e

    .line 323
    :try_start_17
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    .line 325
    goto :goto_1c

    .line 324
    :catchall_1b
    move-exception v0

    .line 326
    :goto_1c
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 328
    :cond_1e
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    .line 329
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    .line 451
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 453
    goto :goto_a

    .line 452
    :catchall_9
    move-exception p1

    .line 454
    :goto_a
    return-void
.end method


# virtual methods
.method public canPause()Z
    .registers 2

    .line 600
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekBackward()Z
    .registers 2

    .line 604
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekForward()Z
    .registers 2

    .line 608
    const/4 v0, 0x1

    return v0
.end method

.method public getAudioSessionId()I
    .registers 2

    .line 612
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 614
    :try_start_4
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return v0

    .line 615
    :catchall_9
    move-exception v0

    .line 618
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public getBufferPercentage()I
    .registers 7

    .line 584
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 585
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getBufferPercentage()I

    move-result v1

    :cond_f
    return v1

    .line 587
    :cond_10
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_35

    iget-boolean v2, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-nez v2, :cond_19

    goto :goto_35

    .line 590
    :cond_19
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    .line 591
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_24

    .line 592
    return v1

    .line 594
    :cond_24
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    .line 595
    const-wide/16 v4, 0x64

    mul-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 596
    const/16 v1, 0x64

    if-le v0, v1, :cond_34

    move v0, v1

    :cond_34
    return v0

    .line 588
    :cond_35
    :goto_35
    return v1
.end method

.method public getCurrentPosition()I
    .registers 4

    .line 551
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 552
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v1

    :cond_f
    return v1

    .line 554
    :cond_10
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1c

    iget-boolean v2, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v2, :cond_1c

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v1

    :cond_1c
    return v1
.end method

.method public getDuration()I
    .registers 4

    .line 544
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 545
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    :cond_f
    return v1

    .line 547
    :cond_10
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1c

    iget-boolean v2, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v2, :cond_1c

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    :cond_1c
    return v1
.end method

.method public isPlaying()Z
    .registers 5

    .line 573
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_15

    .line 574
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_13

    goto :goto_14

    :cond_13
    move v1, v2

    :goto_14
    return v1

    .line 577
    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_24

    iget-boolean v3, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v3, :cond_24

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0
    :try_end_21
    .catchall {:try_start_15 .. :try_end_21} :catchall_26

    if-eqz v0, :cond_24

    goto :goto_25

    :cond_24
    move v1, v2

    :goto_25
    return v1

    .line 578
    :catchall_26
    move-exception v0

    .line 579
    return v2
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 87
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 88
    const-string p1, "onCreate"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 90
    const p1, 0x7f040005

    :try_start_b
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->setContentView(I)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_11a

    .line 95
    nop

    .line 96
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 98
    const p1, 0x7f030050

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    .line 99
    const p1, 0x7f030005

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    .line 100
    const p1, 0x7f03000e

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 101
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "views video="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_48

    move v1, v2

    goto :goto_49

    :cond_48
    move v1, v3

    :goto_49
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " banner="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    if-eqz v1, :cond_59

    move v1, v2

    goto :goto_5a

    :cond_59
    move v1, v3

    :goto_5a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " close="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_67

    goto :goto_68

    :cond_67
    move v2, v3

    :goto_68
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 102
    if-eqz p1, :cond_7d

    .line 103
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$3;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 109
    :cond_7d
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez p1, :cond_8a

    .line 110
    const-string p1, "\u6ca1\u6709\u753b\u9762\u63a7\u4ef6"

    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->toast(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 112
    return-void

    .line 115
    :cond_8a
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    .line 116
    if-eqz p1, :cond_10e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_9f

    goto :goto_10e

    .line 122
    :cond_9f
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "banner"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 123
    if-eqz p1, :cond_b1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b3

    :cond_b1
    const-string p1, ""

    :cond_b3
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    .line 124
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "url="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " warn="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 126
    new-instance p1, Landroid/widget/MediaController;

    invoke-direct {p1, p0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    .line 127
    invoke-virtual {p1, p0}, Landroid/widget/MediaController;->setMediaPlayer(Landroid/widget/MediaController$MediaPlayerControl;)V

    .line 128
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    .line 130
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$4;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 143
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$5;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$5;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 160
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 161
    return-void

    .line 117
    :cond_10e
    :goto_10e
    const-string p1, "\u6ca1\u6709\u64ad\u653e\u5730\u5740"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 118
    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->toast(Ljava/lang/String;)V

    .line 119
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 120
    return-void

    .line 91
    :catchall_11a
    move-exception p1

    .line 92
    const-string v0, "setContentView \u5931\u8d25"

    invoke-static {v0, p1}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 93
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 94
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 500
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDestroy prepared="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " firstFrame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->firstFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 501
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 502
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 503
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_3d

    .line 505
    :try_start_36
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_3b
    .catchall {:try_start_36 .. :try_end_3b} :catchall_3c

    .line 507
    goto :goto_3d

    .line 506
    :catchall_3c
    move-exception v0

    .line 509
    :cond_3d
    :goto_3d
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 510
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 511
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 492
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 493
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPause prepared="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " firstFrame="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->firstFrame:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " pos="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 494
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 493
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 495
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->pause()V

    .line 496
    return-void
.end method

.method public pause()V
    .registers 3

    .line 526
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_14

    .line 528
    :try_start_4
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 529
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    .line 532
    :cond_11
    goto :goto_13

    .line 531
    :catchall_12
    move-exception v0

    .line 533
    :goto_13
    return-void

    .line 536
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_27

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 537
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_28

    .line 540
    :cond_27
    goto :goto_29

    .line 539
    :catchall_28
    move-exception v0

    .line 541
    :goto_29
    return-void
.end method

.method public seekTo(I)V
    .registers 4

    .line 558
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_e

    .line 559
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_d

    .line 560
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    .line 562
    :cond_d
    return-void

    .line 564
    :cond_e
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_53

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_53

    .line 565
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 566
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_53

    .line 567
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "seek "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "ms code="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->code()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " got="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 570
    :cond_53
    return-void
.end method

.method public start()V
    .registers 3

    .line 516
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_a

    .line 517
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 518
    return-void

    .line 520
    :cond_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_15

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_15

    .line 521
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 523
    :cond_15
    return-void
.end method
