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

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

.field private static final WATCHDOG_MS:I = 0x1f40


# instance fields
.field private banner:Landroid/widget/TextView;

.field private ctrl:Landroid/widget/MediaController;

.field private fallback:Z

.field private firstFrame:Z

.field private mp:Landroid/media/MediaPlayer;

.field private prepared:Z

.field private preparedAt:J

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

    .line 60
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    .line 61
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$1;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    .line 71
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$2;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    return-void
.end method

.method private static E(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 7

    .line 392
    const-string v0, "[P] "

    if-nez p1, :cond_1f

    .line 393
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

    .line 394
    return-void

    .line 396
    :cond_1f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 397
    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 398
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    .line 399
    const/4 v2, 0x0

    :goto_3e
    array-length v3, p1

    if-ge v2, v3, :cond_56

    const/4 v3, 0x4

    if-ge v2, v3, :cond_56

    .line 400
    const-string v3, " | "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, p1, v2

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 399
    add-int/lit8 v2, v2, 0x1

    goto :goto_3e

    .line 402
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

    .line 404
    goto :goto_76

    .line 403
    :catchall_75
    move-exception p0

    .line 405
    :goto_76
    return-void
.end method

.method private static L(Ljava/lang/String;)V
    .registers 3

    .line 385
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

    .line 387
    goto :goto_18

    .line 386
    :catchall_17
    move-exception p0

    .line 388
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

.method static synthetic access$1000(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startPlayback()V

    return-void
.end method

.method static synthetic access$1100(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1202(Lcom/novagrab/ui/PlayerActivity;J)J
    .registers 3

    .line 32
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->preparedAt:J

    return-wide p1
.end method

.method static synthetic access$1300(Lcom/novagrab/ui/PlayerActivity;Landroid/media/MediaPlayer;)Ljava/lang/String;
    .registers 2

    .line 32
    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .line 32
    invoke-static {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$1502(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 32
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->firstFrame:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/novagrab/ui/PlayerActivity;II)V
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

.method static synthetic access$400(Ljava/lang/String;)V
    .registers 1

    .line 32
    invoke-static {p0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/novagrab/ui/PlayerActivity;II)V
    .registers 3

    .line 32
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->handleError(II)V

    return-void
.end method

.method static synthetic access$600(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 32
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->refreshBanner()V

    return-void
.end method

.method static synthetic access$700(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$800(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    return-object p0
.end method

.method static synthetic access$902(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 32
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    return p1
.end method

.method private handleError(II)V
    .registers 4

    .line 232
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 233
    :goto_7
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 234
    if-eqz v0, :cond_10

    .line 235
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startFallback()V

    goto :goto_13

    .line 237
    :cond_10
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 239
    :goto_13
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

    .line 157
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 158
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 159
    const-string v1, "Referer"

    const-string v2, "https://www.bilibili.com/"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    return-object v0
.end method

.method private static host(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 375
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 376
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

    .line 377
    if-gez v0, :cond_16

    goto :goto_1a

    :cond_16
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    :goto_1a
    return-object p0

    .line 378
    :catchall_1b
    move-exception p0

    .line 379
    const-string p0, "?"

    return-object p0
.end method

.method private static mb(J)Ljava/lang/String;
    .registers 5

    .line 341
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_1e

    .line 342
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

    .line 344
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

.method private refreshBanner()V
    .registers 8

    .line 313
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 314
    return-void

    .line 317
    :cond_5
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_13

    .line 318
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_10

    const-string v0, "\u8fb9\u4e0b\u8fb9\u64ad"

    goto :goto_65

    :cond_10
    const-string v0, "\u7f13\u51b2\u4e2d\u2026"

    goto :goto_65

    .line 319
    :cond_13
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_63

    .line 320
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    .line 321
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v2}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    .line 322
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    const-string v5, "\u8fb9\u4e0b\u8fb9\u64ad \u00b7 \u5df2\u53d6 "

    if-lez v4, :cond_4d

    .line 323
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2, v3}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_62

    .line 325
    :cond_4d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 327
    :goto_62
    goto :goto_65

    .line 328
    :cond_63
    const-string v0, "\u6b63\u5728\u8fde\u63a5\u2026"

    .line 330
    :goto_65
    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_81

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_81

    .line 331
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/novagrab/ui/PlayerActivity;->preparedAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1388

    cmp-long v1, v3, v5

    if-lez v1, :cond_81

    const/4 v1, 0x1

    goto :goto_82

    :cond_81
    move v1, v2

    .line 332
    :goto_82
    if-eqz v1, :cond_8c

    .line 333
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 334
    return-void

    .line 336
    :cond_8c
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_97

    goto :goto_b0

    :cond_97
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_b0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 337
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 338
    return-void
.end method

.method private safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;
    .registers 2

    .line 349
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p1

    .line 350
    :catchall_9
    move-exception p1

    .line 351
    const-string p1, "?"

    return-object p1
.end method

.method private showError(II)V
    .registers 6

    .line 356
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

    .line 357
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 358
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

    .line 359
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    move-object v0, p2

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 362
    const-string v0, "\u77e5\u9053\u4e86"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 363
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 364
    return-void
.end method

.method private startFallback()V
    .registers 4

    .line 243
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    .line 244
    const-string v0, "fallback: setVideoURI"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 245
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 246
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$10;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$10;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 258
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$11;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$11;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 267
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$12;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$12;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 274
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$13;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$13;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 282
    :try_start_37
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;Ljava/util/Map;)V

    .line 283
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->requestFocus()Z
    :try_end_4b
    .catchall {:try_start_37 .. :try_end_4b} :catchall_4c

    .line 287
    goto :goto_56

    .line 284
    :catchall_4c
    move-exception v0

    .line 285
    const-string v1, "setVideoURI \u5931\u8d25"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 286
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 288
    :goto_56
    return-void
.end method

.method private startPlayback()V
    .registers 5

    .line 164
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    if-eqz v0, :cond_bf

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_bf

    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_e

    goto/16 :goto_bf

    .line 167
    :cond_e
    const-string v0, "startPlayback"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 168
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 170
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

    .line 174
    :cond_2f
    new-instance v0, Lcom/novagrab/dl/HttpSource;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/dl/HttpSource;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 175
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/media/MediaDataSource;)V

    .line 176
    const-string v0, "setDataSource(HttpSource) ok"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    goto :goto_66

    .line 171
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

    .line 172
    const-string v0, "local file"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 178
    :goto_66
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 179
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$6;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$6;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 196
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$7;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$7;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 205
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$8;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$8;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 212
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$9;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$9;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 221
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 222
    const-string v0, "prepareAsync"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 223
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 224
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_b3
    .catchall {:try_start_26 .. :try_end_b3} :catchall_b4

    .line 228
    goto :goto_be

    .line 225
    :catchall_b4
    move-exception v0

    .line 226
    const-string v1, "startPlayback \u5931\u8d25"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 227
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/novagrab/ui/PlayerActivity;->handleError(II)V

    .line 229
    :goto_be
    return-void

    .line 165
    :cond_bf
    :goto_bf
    return-void
.end method

.method private teardown()V
    .registers 3

    .line 291
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 293
    :try_start_5
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 295
    goto :goto_a

    .line 294
    :catchall_9
    move-exception v0

    .line 297
    :goto_a
    :try_start_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    .line 299
    goto :goto_11

    .line 298
    :catchall_10
    move-exception v0

    .line 300
    :goto_11
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 302
    :cond_13
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_1e

    .line 304
    :try_start_17
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    .line 306
    goto :goto_1c

    .line 305
    :catchall_1b
    move-exception v0

    .line 307
    :goto_1c
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 309
    :cond_1e
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    .line 310
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    .line 368
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 370
    goto :goto_a

    .line 369
    :catchall_9
    move-exception p1

    .line 371
    :goto_a
    return-void
.end method


# virtual methods
.method public canPause()Z
    .registers 2

    .line 517
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekBackward()Z
    .registers 2

    .line 521
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekForward()Z
    .registers 2

    .line 525
    const/4 v0, 0x1

    return v0
.end method

.method public getAudioSessionId()I
    .registers 2

    .line 529
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 531
    :try_start_4
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return v0

    .line 532
    :catchall_9
    move-exception v0

    .line 535
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public getBufferPercentage()I
    .registers 7

    .line 501
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 502
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getBufferPercentage()I

    move-result v1

    :cond_f
    return v1

    .line 504
    :cond_10
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_35

    iget-boolean v2, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-nez v2, :cond_19

    goto :goto_35

    .line 507
    :cond_19
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    .line 508
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_24

    .line 509
    return v1

    .line 511
    :cond_24
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    .line 512
    const-wide/16 v4, 0x64

    mul-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 513
    const/16 v1, 0x64

    if-le v0, v1, :cond_34

    move v0, v1

    :cond_34
    return v0

    .line 505
    :cond_35
    :goto_35
    return v1
.end method

.method public getCurrentPosition()I
    .registers 4

    .line 468
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 469
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v1

    :cond_f
    return v1

    .line 471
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

    .line 461
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 462
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    :cond_f
    return v1

    .line 464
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

    .line 490
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_15

    .line 491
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

    .line 494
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

    .line 495
    :catchall_26
    move-exception v0

    .line 496
    return v2
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 80
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 81
    const-string p1, "onCreate"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 83
    const p1, 0x7f040005

    :try_start_b
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->setContentView(I)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_12f

    .line 88
    nop

    .line 89
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 91
    const p1, 0x7f030050

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    .line 92
    const p1, 0x7f030005

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    .line 93
    const p1, 0x7f03000e

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 94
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

    .line 95
    if-eqz p1, :cond_7d

    .line 96
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$3;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    :cond_7d
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez p1, :cond_8a

    .line 103
    const-string p1, "\u6ca1\u6709\u753b\u9762\u63a7\u4ef6"

    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->toast(Ljava/lang/String;)V

    .line 104
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 105
    return-void

    .line 108
    :cond_8a
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    .line 109
    if-eqz p1, :cond_123

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_a0

    goto/16 :goto_123

    .line 115
    :cond_a0
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "banner"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 116
    if-eqz p1, :cond_b2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b4

    :cond_b2
    const-string p1, ""

    :cond_b4
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    .line 117
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "url="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " len="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    .line 119
    new-instance p1, Landroid/widget/MediaController;

    invoke-direct {p1, p0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    .line 120
    invoke-virtual {p1, p0}, Landroid/widget/MediaController;->setMediaPlayer(Landroid/widget/MediaController$MediaPlayerControl;)V

    .line 121
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    .line 123
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$4;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$5;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$5;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 153
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 154
    return-void

    .line 110
    :cond_123
    :goto_123
    const-string p1, "\u6ca1\u6709\u64ad\u653e\u5730\u5740"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 111
    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->toast(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 113
    return-void

    .line 84
    :catchall_12f
    move-exception p1

    .line 85
    const-string v0, "setContentView \u5931\u8d25"

    invoke-static {v0, p1}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 86
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 87
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 417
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

    .line 418
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 419
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 420
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_3d

    .line 422
    :try_start_36
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_3b
    .catchall {:try_start_36 .. :try_end_3b} :catchall_3c

    .line 424
    goto :goto_3d

    .line 423
    :catchall_3c
    move-exception v0

    .line 426
    :cond_3d
    :goto_3d
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 427
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 428
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 409
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 410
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

    .line 411
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 410
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 412
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->pause()V

    .line 413
    return-void
.end method

.method public pause()V
    .registers 3

    .line 443
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_14

    .line 445
    :try_start_4
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 446
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    .line 449
    :cond_11
    goto :goto_13

    .line 448
    :catchall_12
    move-exception v0

    .line 450
    :goto_13
    return-void

    .line 453
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_27

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 454
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_28

    .line 457
    :cond_27
    goto :goto_29

    .line 456
    :catchall_28
    move-exception v0

    .line 458
    :goto_29
    return-void
.end method

.method public seekTo(I)V
    .registers 4

    .line 475
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_e

    .line 476
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_d

    .line 477
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    .line 479
    :cond_d
    return-void

    .line 481
    :cond_e
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_53

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_53

    .line 482
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 483
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_53

    .line 484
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

    .line 487
    :cond_53
    return-void
.end method

.method public start()V
    .registers 3

    .line 433
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_a

    .line 434
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 435
    return-void

    .line 437
    :cond_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_15

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_15

    .line 438
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 440
    :cond_15
    return-void
.end method
