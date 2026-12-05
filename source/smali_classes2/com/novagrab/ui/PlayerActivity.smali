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

.field private static final SMALL_FILE:J = 0xa00000L

.field private static final START_TARGET:J = 0x200000L

.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

.field private static final WATCHDOG_MS:I = 0x1f40


# instance fields
.field private banner:Landroid/widget/TextView;

.field private busy:Z

.field private ctrl:Landroid/widget/MediaController;

.field private dlGot:J

.field private dlTotal:J

.field private downloading:Z

.field private fallback:Z

.field private fallbackAt:J

.field private firstFrame:Z

.field private localFile:Ljava/io/File;

.field private mdTries:I

.field private mp:Landroid/media/MediaPlayer;

.field private prepared:Z

.field private preparedAt:J

.field private sizeChecked:Z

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

    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 55
    const-string v0, ""

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    .line 56
    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    .line 74
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    .line 78
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    .line 79
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$1;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    .line 89
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$2;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    return-void
.end method

.method private static E(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 7

    .line 589
    const-string v0, "[P] "

    if-nez p1, :cond_1f

    .line 590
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

    .line 591
    return-void

    .line 593
    :cond_1f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 594
    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 595
    invoke-virtual {p1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    .line 596
    const/4 v2, 0x0

    :goto_3e
    array-length v3, p1

    if-ge v2, v3, :cond_56

    const/4 v3, 0x4

    if-ge v2, v3, :cond_56

    .line 597
    const-string v3, " | "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, p1, v2

    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 596
    add-int/lit8 v2, v2, 0x1

    goto :goto_3e

    .line 599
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

    .line 601
    goto :goto_76

    .line 600
    :catchall_75
    move-exception p0

    .line 602
    :goto_76
    return-void
.end method

.method private static L(Ljava/lang/String;)V
    .registers 3

    .line 582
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

    .line 584
    goto :goto_18

    .line 583
    :catchall_17
    move-exception p0

    .line 585
    :goto_18
    return-void
.end method

# 按视频原始宽高比摆放画面，避免宽屏视频在竖屏窗口里被上下拉伸
.method public kachaFit(II)V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-static {v0, p1, p2}, Lcom/novagrab/ui/VideoFit;->fit(Landroid/widget/VideoView;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/PlayerActivity;)Z
    .registers 1

    .line 35
    iget-boolean p0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    return p0
.end method

.method static synthetic access$002(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 35
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    return p1
.end method

.method static synthetic access$100(Lcom/novagrab/ui/PlayerActivity;)Z
    .registers 1

    .line 35
    iget-boolean p0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 35
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 35
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startPlayback()V

    return-void
.end method

.method static synthetic access$1200(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/String;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/novagrab/ui/PlayerActivity;)Ljava/util/Map;
    .registers 1

    .line 35
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Lcom/novagrab/ui/PlayerActivity;J)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->downloadAll(J)V

    return-void
.end method

.method static synthetic access$1502(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 35
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->busy:Z

    return p1
.end method

.method static synthetic access$1600(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/novagrab/ui/PlayerActivity;J)J
    .registers 3

    .line 35
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->preparedAt:J

    return-wide p1
.end method

.method static synthetic access$1800(Lcom/novagrab/ui/PlayerActivity;Landroid/media/MediaPlayer;)Ljava/lang/String;
    .registers 2

    .line 35
    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1900(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 2

    .line 35
    invoke-static {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method static synthetic access$200(Lcom/novagrab/ui/PlayerActivity;)Landroid/media/MediaPlayer;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$2002(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 35
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->firstFrame:Z

    return p1
.end method

.method static synthetic access$2100(Lcom/novagrab/ui/PlayerActivity;II)V
    .registers 3

    .line 35
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    return-void
.end method

.method static synthetic access$300(Lcom/novagrab/ui/PlayerActivity;)Lcom/novagrab/dl/HttpSource;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    return-object p0
.end method

.method static synthetic access$302(Lcom/novagrab/ui/PlayerActivity;Lcom/novagrab/dl/HttpSource;)Lcom/novagrab/dl/HttpSource;
    .registers 2

    .line 35
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    return-object p1
.end method

.method static synthetic access$400(Lcom/novagrab/ui/PlayerActivity;)I
    .registers 1

    .line 35
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->reads()I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ljava/lang/String;)V
    .registers 1

    .line 35
    invoke-static {p0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600(Lcom/novagrab/ui/PlayerActivity;ZII)V
    .registers 4

    .line 35
    invoke-direct {p0, p1, p2, p3}, Lcom/novagrab/ui/PlayerActivity;->fail(ZII)V

    return-void
.end method

.method static synthetic access$700(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 35
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->refreshBanner()V

    return-void
.end method

.method static synthetic access$800(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;
    .registers 1

    .line 35
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    return-object p0
.end method

.method private beginPlay(Ljava/lang/String;)V
    .registers 5

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "beginPlay "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-nez p1, :cond_10

    const-string v1, "remote"

    goto :goto_12

    :cond_10
    const-string v1, "local"

    :goto_12
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 277
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 279
    if-eqz p1, :cond_40

    .line 280
    :try_start_26
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "local file "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    goto :goto_5d

    .line 283
    :cond_40
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-nez p1, :cond_51

    .line 284
    new-instance p1, Lcom/novagrab/dl/HttpSource;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/novagrab/dl/HttpSource;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 286
    :cond_51
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/media/MediaDataSource;)V

    .line 287
    const-string p1, "setDataSource(HttpSource) ok"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 289
    :goto_5d
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 290
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$7;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$7;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 307
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$8;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$8;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 316
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$9;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$9;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 323
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$10;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$10;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 332
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 333
    const-string p1, "prepareAsync"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 334
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 335
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1f40

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_aa
    .catchall {:try_start_26 .. :try_end_aa} :catchall_ab

    .line 339
    goto :goto_b6

    .line 336
    :catchall_ab
    move-exception p1

    .line 337
    const-string v0, "startPlayback \u5931\u8d25"

    invoke-static {v0, p1}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 338
    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, v0}, Lcom/novagrab/ui/PlayerActivity;->fail(ZII)V

    .line 340
    :goto_b6
    return-void
.end method

.method private downloadAll(J)V
    .registers 23

    .line 231
    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/novagrab/ui/PlayerActivity;->downloading:Z

    .line 232
    iput-wide v2, v1, Lcom/novagrab/ui/PlayerActivity;->dlTotal:J

    .line 233
    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lcom/novagrab/ui/PlayerActivity;->dlGot:J

    .line 234
    new-instance v6, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Lcom/novagrab/ui/PlayerActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "kacha-small-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ".mp4"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v0, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 235
    nop

    .line 237
    const/4 v7, 0x0

    const/4 v8, 0x0

    :try_start_36
    new-instance v9, Ljava/io/FileOutputStream;

    invoke-direct {v9, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3b
    .catchall {:try_start_36 .. :try_end_3b} :catchall_79

    .line 238
    const/high16 v0, 0x10000

    :try_start_3d
    new-array v15, v0, [B

    .line 239
    move-wide/from16 v16, v4

    .line 240
    :goto_41
    cmp-long v10, v16, v2

    if-gez v10, :cond_70

    .line 241
    int-to-long v10, v0

    sub-long v12, v2, v16

    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v10

    long-to-int v14, v10

    .line 242
    iget-object v10, v1, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    const/16 v18, 0x0

    move-wide/from16 v11, v16

    move-object v13, v15

    move/from16 v19, v14

    move/from16 v14, v18

    move-object v0, v15

    move/from16 v15, v19

    invoke-virtual/range {v10 .. v15}, Lcom/novagrab/dl/HttpSource;->readAt(J[BII)I

    move-result v10

    .line 243
    if-gtz v10, :cond_62

    .line 244
    goto :goto_70

    .line 246
    :cond_62
    invoke-virtual {v9, v0, v7, v10}, Ljava/io/FileOutputStream;->write([BII)V

    .line 247
    int-to-long v10, v10

    add-long v10, v16, v10

    .line 248
    iput-wide v10, v1, Lcom/novagrab/ui/PlayerActivity;->dlGot:J
    :try_end_6a
    .catchall {:try_start_3d .. :try_end_6a} :catchall_77

    .line 249
    move-object v15, v0

    move-wide/from16 v16, v10

    const/high16 v0, 0x10000

    goto :goto_41

    .line 253
    :cond_70
    :goto_70
    nop

    .line 255
    :try_start_71
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_74
    .catchall {:try_start_71 .. :try_end_74} :catchall_75

    .line 257
    :goto_74
    goto :goto_97

    .line 256
    :catchall_75
    move-exception v0

    goto :goto_74

    .line 250
    :catchall_77
    move-exception v0

    goto :goto_7b

    :catchall_79
    move-exception v0

    move-object v9, v8

    .line 251
    :goto_7b
    :try_start_7b
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u4e0b\u8f7d\u5931\u8d25 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V
    :try_end_91
    .catchall {:try_start_7b .. :try_end_91} :catchall_d8

    .line 253
    if-eqz v9, :cond_97

    .line 255
    :try_start_93
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_96
    .catchall {:try_start_93 .. :try_end_96} :catchall_75

    goto :goto_74

    .line 260
    :cond_97
    :goto_97
    iput-boolean v7, v1, Lcom/novagrab/ui/PlayerActivity;->downloading:Z

    .line 261
    cmp-long v0, v2, v4

    if-lez v0, :cond_cf

    iget-wide v4, v1, Lcom/novagrab/ui/PlayerActivity;->dlGot:J

    cmp-long v0, v4, v2

    if-ltz v0, :cond_cf

    .line 262
    iput-object v6, v1, Lcom/novagrab/ui/PlayerActivity;->localFile:Ljava/io/File;

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u4e0b\u5b8c\u4e86 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5b57\u8282"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 265
    :try_start_c5
    iget-object v0, v1, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->close()V
    :try_end_ca
    .catchall {:try_start_c5 .. :try_end_ca} :catchall_cb

    .line 267
    goto :goto_cc

    .line 266
    :catchall_cb
    move-exception v0

    .line 268
    :goto_cc
    iput-object v8, v1, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    goto :goto_d7

    .line 270
    :cond_cf
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 271
    const-string v0, "\u4e0b\u8f7d\u4e0d\u5b8c\u6574\uff0c\u6539\u56de\u8fb9\u4e0b\u8fb9\u64ad"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 273
    :goto_d7
    return-void

    .line 253
    :catchall_d8
    move-exception v0

    move-object v1, v0

    if-eqz v9, :cond_e1

    .line 255
    :try_start_dc
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_df
    .catchall {:try_start_dc .. :try_end_df} :catchall_e0

    .line 257
    goto :goto_e1

    .line 256
    :catchall_e0
    move-exception v0

    .line 259
    :cond_e1
    :goto_e1
    throw v1
.end method

.method private fail(ZII)V
    .registers 6

    .line 343
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    const/4 v1, 0x1

    if-eqz v0, :cond_7

    move v0, v1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 344
    :goto_8
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 345
    if-nez v0, :cond_11

    .line 346
    invoke-direct {p0, p2, p3}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 347
    return-void

    .line 349
    :cond_11
    if-eqz p1, :cond_37

    iget p1, p0, Lcom/novagrab/ui/PlayerActivity;->mdTries:I

    const/4 p2, 0x2

    if-ge p1, p2, :cond_37

    .line 351
    add-int/2addr p1, v1

    iput p1, p0, Lcom/novagrab/ui/PlayerActivity;->mdTries:I

    .line 352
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

    .line 353
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startPlayback()V

    .line 354
    return-void

    .line 356
    :cond_37
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startFallback()V

    .line 357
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

    .line 175
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 176
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    const-string v1, "Referer"

    const-string v2, "https://www.bilibili.com/"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    return-object v0
.end method

.method private static host(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 572
    :try_start_0
    const-string v0, "://"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 573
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

    .line 574
    if-gez v0, :cond_16

    goto :goto_1a

    :cond_16
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catchall {:try_start_0 .. :try_end_1a} :catchall_1b

    :goto_1a
    return-object p0

    .line 575
    :catchall_1b
    move-exception p0

    .line 576
    const-string p0, "?"

    return-object p0
.end method

.method private static mb(J)Ljava/lang/String;
    .registers 5

    .line 538
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_1e

    .line 539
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

    .line 541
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

.method private probeSize()V
    .registers 4

    .line 203
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->busy:Z

    .line 204
    const-string v0, "probe size"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 205
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$6;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$6;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    const-string v2, "kacha-probe"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 227
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 228
    return-void
.end method

.method private static rate(D)Ljava/lang/String;
    .registers 5

    .line 531
    const-wide/high16 v0, 0x4130000000000000L    # 1048576.0

    cmpl-double v2, p0, v0

    if-ltz v2, :cond_18

    .line 532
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

    .line 534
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

    .line 360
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
    .registers 18

    .line 436
    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const-wide/16 v2, 0x3e8

    const-wide/16 v4, 0x0

    if-eqz v1, :cond_48

    iget-boolean v1, v0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-nez v1, :cond_48

    .line 437
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, v0, Lcom/novagrab/ui/PlayerActivity;->fallbackAt:J

    sub-long/2addr v6, v8

    div-long/2addr v6, v2

    .line 438
    cmp-long v1, v6, v4

    if-lez v1, :cond_48

    const-wide/16 v8, 0x3

    rem-long v8, v6, v8

    cmp-long v1, v8, v4

    if-nez v1, :cond_48

    .line 439
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "fallback \u672a\u5c31\u7eea "

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v6, "s playing="

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v6, v0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v6}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 442
    :cond_48
    iget-object v1, v0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    if-nez v1, :cond_4d

    .line 443
    return-void

    .line 445
    :cond_4d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 447
    iget-boolean v1, v0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    const-string v8, " / "

    const-string v9, "\n"

    const/4 v10, 0x0

    if-eqz v1, :cond_98

    .line 448
    iget-boolean v1, v0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-nez v1, :cond_94

    iget-object v1, v0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-nez v1, :cond_63

    goto :goto_94

    .line 451
    :cond_63
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u8fb9\u4e0b\u8fb9\u64ad \u00b7 \u5df2\u53d6 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v2}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v2}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1c9

    .line 449
    :cond_94
    :goto_94
    const-string v1, "\u8fb9\u4e0b\u8fb9\u64ad"

    goto/16 :goto_1c9

    .line 453
    :cond_98
    iget-boolean v1, v0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v1, :cond_c0

    .line 454
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u7f13\u51b2\u4e2d\u2026 \u5df2\u7b49 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v4, v0, Lcom/novagrab/ui/PlayerActivity;->fallbackAt:J

    sub-long v4, v6, v4

    div-long/2addr v4, v2

    invoke-static {v4, v5}, Lcom/novagrab/ui/PlayerActivity;->secs(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n\u9884\u8ba1 20 \u79d2\u540e\u5f00\u59cb\u64ad\u653e\uff0c\u8bf7\u8010\u5fc3\u7b49\u5f85"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_1c9

    .line 456
    :cond_c0
    iget-boolean v1, v0, Lcom/novagrab/ui/PlayerActivity;->downloading:Z

    const-string v2, " \u00b7 "

    const-wide v11, 0x40dd4c0000000000L    # 30000.0

    if-eqz v1, :cond_139

    .line 457
    iget-wide v13, v0, Lcom/novagrab/ui/PlayerActivity;->dlGot:J

    invoke-direct {v0, v13, v14, v6, v7}, Lcom/novagrab/ui/PlayerActivity;->sampleSpeed(JJ)V

    .line 458
    iget-wide v13, v0, Lcom/novagrab/ui/PlayerActivity;->dlTotal:J

    cmp-long v1, v13, v4

    if-lez v1, :cond_de

    iget-wide v3, v0, Lcom/novagrab/ui/PlayerActivity;->dlGot:J

    const-wide/16 v15, 0x64

    mul-long/2addr v3, v15

    div-long/2addr v3, v13

    long-to-int v1, v3

    goto :goto_df

    :cond_de
    move v1, v10

    .line 459
    :goto_df
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5c0f\u89c6\u9891\u5148\u4e0b\u5b8c\u518d\u64ad \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "%"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 460
    iget-wide v3, v0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    cmpl-double v3, v3, v11

    if-ltz v3, :cond_119

    .line 461
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    invoke-static {v2, v3}, Lcom/novagrab/ui/PlayerActivity;->rate(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 463
    :cond_119
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/novagrab/ui/PlayerActivity;->dlTotal:J

    iget-wide v4, v0, Lcom/novagrab/ui/PlayerActivity;->dlGot:J

    sub-long/2addr v2, v4

    invoke-direct {v0, v2, v3}, Lcom/novagrab/ui/PlayerActivity;->waitLine(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 464
    goto/16 :goto_1c9

    :cond_139
    iget-object v1, v0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-nez v1, :cond_141

    .line 465
    const-string v1, "\u6b63\u5728\u8fde\u63a5\u2026\n\u9884\u8ba1 20 \u79d2\u540e\u5f00\u59cb\u64ad\u653e\uff0c\u8bf7\u8010\u5fc3\u7b49\u5f85"

    goto/16 :goto_1c9

    .line 467
    :cond_141
    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v13

    .line 468
    iget-object v1, v0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v1}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v15

    .line 469
    invoke-direct {v0, v13, v14, v6, v7}, Lcom/novagrab/ui/PlayerActivity;->sampleSpeed(JJ)V

    .line 470
    cmp-long v1, v15, v4

    const-string v3, "\u5df2\u53d6 "

    if-lez v1, :cond_16e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v13, v14}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static/range {v15 .. v16}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    goto :goto_17b

    :cond_16e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v13, v14}, Lcom/novagrab/ui/PlayerActivity;->mb(J)Ljava/lang/String;

    move-result-object v3

    :goto_17b
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 471
    iget-wide v4, v0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    cmpl-double v3, v4, v11

    if-ltz v3, :cond_1a4

    .line 472
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-wide v2, v0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    invoke-static {v2, v3}, Lcom/novagrab/ui/PlayerActivity;->rate(D)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 474
    :cond_1a4
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-wide/32 v2, 0x200000

    cmp-long v4, v13, v2

    if-ltz v4, :cond_1bb

    const-wide/16 v4, 0x0

    goto :goto_1bd

    :cond_1bb
    sub-long v4, v2, v13

    :goto_1bd
    invoke-direct {v0, v4, v5}, Lcom/novagrab/ui/PlayerActivity;->waitLine(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 476
    :goto_1c9
    iget-boolean v2, v0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v2, :cond_1e0

    iget-object v2, v0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_1e0

    iget-wide v2, v0, Lcom/novagrab/ui/PlayerActivity;->preparedAt:J

    sub-long/2addr v6, v2

    const-wide/16 v2, 0x1388

    cmp-long v2, v6, v2

    if-lez v2, :cond_1e0

    const/4 v2, 0x1

    goto :goto_1e1

    :cond_1e0
    move v2, v10

    .line 478
    :goto_1e1
    if-eqz v2, :cond_1eb

    .line 479
    iget-object v0, v0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 480
    return-void

    .line 482
    :cond_1eb
    iget-object v2, v0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_1f6

    goto :goto_20d

    :cond_1f6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_20d
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 483
    iget-object v0, v0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 484
    return-void
.end method

.method private safeDur(Landroid/media/MediaPlayer;)Ljava/lang/String;
    .registers 2

    .line 546
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return-object p1

    .line 547
    :catchall_9
    move-exception p1

    .line 548
    const-string p1, "?"

    return-object p1
.end method

.method private sampleSpeed(JJ)V
    .registers 11

    .line 487
    iget-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_d

    .line 488
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    .line 489
    iput-wide p3, p0, Lcom/novagrab/ui/PlayerActivity;->spAt:J

    .line 490
    return-void

    .line 492
    :cond_d
    iget-wide v2, p0, Lcom/novagrab/ui/PlayerActivity;->spAt:J

    sub-long v2, p3, v2

    .line 493
    const-wide/16 v4, 0x190

    cmp-long v4, v2, v4

    if-gez v4, :cond_18

    .line 494
    return-void

    .line 496
    :cond_18
    sub-long v0, p1, v0

    long-to-double v0, v0

    const-wide v4, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v4

    long-to-double v2, v2

    div-double/2addr v0, v2

    .line 497
    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gez v4, :cond_2a

    .line 498
    move-wide v0, v2

    .line 500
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

    .line 501
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->spLoaded:J

    .line 502
    iput-wide p3, p0, Lcom/novagrab/ui/PlayerActivity;->spAt:J

    .line 503
    return-void
.end method

.method private static secs(J)Ljava/lang/String;
    .registers 8

    .line 524
    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    const-string v3, " \u79d2"

    if-ltz v2, :cond_27

    .line 525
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

    .line 527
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

    .line 553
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

    .line 554
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 555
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

    .line 556
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    move-object v0, p2

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 559
    const-string v0, "\u77e5\u9053\u4e86"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 560
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 561
    return-void
.end method

.method private startFallback()V
    .registers 4

    .line 365
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    .line 366
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallbackAt:J

    .line 367
    const-string v0, "fallback: setVideoURI"

    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 368
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 369
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$11;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$11;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 381
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$12;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$12;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnInfoListener(Landroid/media/MediaPlayer$OnInfoListener;)V

    .line 390
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$13;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$13;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 397
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$14;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$14;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 405
    :try_start_3d
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;Ljava/util/Map;)V

    .line 406
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->requestFocus()Z
    :try_end_51
    .catchall {:try_start_3d .. :try_end_51} :catchall_52

    .line 410
    goto :goto_5c

    .line 407
    :catchall_52
    move-exception v0

    .line 408
    const-string v1, "setVideoURI \u5931\u8d25"

    invoke-static {v1, v0}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 409
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 411
    :goto_5c
    return-void
.end method

.method private startPlayback()V
    .registers 3

    .line 182
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    if-eqz v0, :cond_5b

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_5b

    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-nez v0, :cond_5b

    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->busy:Z

    if-eqz v0, :cond_11

    goto :goto_5b

    .line 185
    :cond_11
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "file:"

    if-nez v0, :cond_42

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    goto :goto_42

    .line 189
    :cond_26
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->localFile:Ljava/io/File;

    if-eqz v0, :cond_32

    .line 190
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/novagrab/ui/PlayerActivity;->beginPlay(Ljava/lang/String;)V

    .line 191
    return-void

    .line 193
    :cond_32
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->sizeChecked:Z

    if-nez v0, :cond_3d

    .line 194
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->sizeChecked:Z

    .line 195
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->probeSize()V

    .line 196
    return-void

    .line 198
    :cond_3d
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/novagrab/ui/PlayerActivity;->beginPlay(Ljava/lang/String;)V

    .line 199
    return-void

    .line 186
    :cond_42
    :goto_42
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_55

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    goto :goto_57

    :cond_55
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    :goto_57
    invoke-direct {p0, v0}, Lcom/novagrab/ui/PlayerActivity;->beginPlay(Ljava/lang/String;)V

    .line 187
    return-void

    .line 183
    :cond_5b
    :goto_5b
    return-void
.end method

.method private teardown()V
    .registers 3

    .line 414
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 416
    :try_start_5
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 418
    goto :goto_a

    .line 417
    :catchall_9
    move-exception v0

    .line 420
    :goto_a
    :try_start_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    .line 422
    goto :goto_11

    .line 421
    :catchall_10
    move-exception v0

    .line 423
    :goto_11
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 425
    :cond_13
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_1e

    .line 427
    :try_start_17
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    .line 429
    goto :goto_1c

    .line 428
    :catchall_1b
    move-exception v0

    .line 430
    :goto_1c
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 432
    :cond_1e
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    .line 433
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    .line 565
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 567
    goto :goto_a

    .line 566
    :catchall_9
    move-exception p1

    .line 568
    :goto_a
    return-void
.end method

.method private waitLine(J)Ljava/lang/String;
    .registers 7

    .line 507
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_9

    .line 508
    const-string p1, "\u6570\u636e\u591f\u4e86\uff0c\u6b63\u5728\u89e3\u7801\u2026"

    return-object p1

    .line 510
    :cond_9
    iget-wide v0, p0, Lcom/novagrab/ui/PlayerActivity;->speed:D

    const-wide v2, 0x40dd4c0000000000L    # 30000.0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_17

    .line 511
    const-string p1, "\u9884\u8ba1 20 \u79d2\u540e\u5f00\u59cb\u64ad\u653e\uff0c\u8bf7\u8010\u5fc3\u7b49\u5f85"

    return-object p1

    .line 513
    :cond_17
    long-to-double p1, p1

    div-double/2addr p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-long p1, p1

    .line 514
    const-wide/16 v0, 0x1

    cmp-long v2, p1, v0

    if-gez v2, :cond_25

    .line 515
    move-wide p1, v0

    .line 517
    :cond_25
    const-wide/16 v0, 0x258

    cmp-long v2, p1, v0

    if-lez v2, :cond_2c

    .line 518
    move-wide p1, v0

    .line 520
    :cond_2c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u9884\u8ba1 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-wide/16 v1, 0x3c

    cmp-long v1, p1, v1

    if-ltz v1, :cond_42

    invoke-static {p1, p2}, Lcom/novagrab/ui/PlayerActivity;->secs(J)Ljava/lang/String;

    move-result-object p1

    goto :goto_55

    :cond_42
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u79d2"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_55
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\u540e\u5f00\u59cb\u64ad\u653e\uff0c\u8bf7\u8010\u5fc3\u7b49\u5f85"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public canPause()Z
    .registers 2

    .line 721
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekBackward()Z
    .registers 2

    .line 725
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekForward()Z
    .registers 2

    .line 729
    const/4 v0, 0x1

    return v0
.end method

.method public getAudioSessionId()I
    .registers 2

    .line 733
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 735
    :try_start_4
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return v0

    .line 736
    :catchall_9
    move-exception v0

    .line 739
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public getBufferPercentage()I
    .registers 7

    .line 705
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 706
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getBufferPercentage()I

    move-result v1

    :cond_f
    return v1

    .line 708
    :cond_10
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_35

    iget-boolean v2, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-nez v2, :cond_19

    goto :goto_35

    .line 711
    :cond_19
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    .line 712
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_24

    .line 713
    return v1

    .line 715
    :cond_24
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    .line 716
    const-wide/16 v4, 0x64

    mul-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 717
    const/16 v1, 0x64

    if-le v0, v1, :cond_34

    move v0, v1

    :cond_34
    return v0

    .line 709
    :cond_35
    :goto_35
    return v1
.end method

.method public getCurrentPosition()I
    .registers 4

    .line 672
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 673
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v1

    :cond_f
    return v1

    .line 675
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

    .line 665
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 666
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    :cond_f
    return v1

    .line 668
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

    .line 694
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_15

    .line 695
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

    .line 698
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

    .line 699
    :catchall_26
    move-exception v0

    .line 700
    return v2
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 98
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 99
    const-string p1, "onCreate"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 101
    const p1, 0x7f040005

    :try_start_b
    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->setContentView(I)V
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_11a

    .line 106
    nop

    .line 107
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 109
    const p1, 0x7f030050

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    .line 110
    const p1, 0x7f030005

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    .line 111
    const p1, 0x7f03000e

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 112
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

    .line 113
    if-eqz p1, :cond_7d

    .line 114
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$3;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    :cond_7d
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    if-nez p1, :cond_8a

    .line 121
    const-string p1, "\u6ca1\u6709\u753b\u9762\u63a7\u4ef6"

    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->toast(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 123
    return-void

    .line 126
    :cond_8a
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    .line 127
    if-eqz p1, :cond_10e

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_9f

    goto :goto_10e

    .line 133
    :cond_9f
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "banner"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 134
    if-eqz p1, :cond_b1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_b3

    :cond_b1
    const-string p1, ""

    :cond_b3
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    .line 135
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

    .line 137
    new-instance p1, Landroid/widget/MediaController;

    invoke-direct {p1, p0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    .line 138
    invoke-virtual {p1, p0}, Landroid/widget/MediaController;->setMediaPlayer(Landroid/widget/MediaController$MediaPlayerControl;)V

    .line 139
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    .line 141
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$4;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$5;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$5;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 171
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 172
    return-void

    .line 128
    :cond_10e
    :goto_10e
    const-string p1, "\u6ca1\u6709\u64ad\u653e\u5730\u5740"

    invoke-static {p1}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 129
    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->toast(Ljava/lang/String;)V

    .line 130
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 131
    return-void

    .line 102
    :catchall_11a
    move-exception p1

    .line 103
    const-string v0, "setContentView \u5931\u8d25"

    invoke-static {v0, p1}, Lcom/novagrab/ui/PlayerActivity;->E(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 104
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 105
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 614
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

    .line 615
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 616
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 617
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_3d

    .line 619
    :try_start_36
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_3b
    .catchall {:try_start_36 .. :try_end_3b} :catchall_3c

    .line 621
    goto :goto_3d

    .line 620
    :catchall_3c
    move-exception v0

    .line 623
    :cond_3d
    :goto_3d
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 624
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->localFile:Ljava/io/File;

    if-eqz v0, :cond_4c

    .line 626
    :try_start_44
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    .line 628
    goto :goto_49

    .line 627
    :catchall_48
    move-exception v0

    .line 629
    :goto_49
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->localFile:Ljava/io/File;

    .line 631
    :cond_4c
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 632
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 606
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 607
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

    .line 608
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getCurrentPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 607
    invoke-static {v0}, Lcom/novagrab/ui/PlayerActivity;->L(Ljava/lang/String;)V

    .line 609
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->pause()V

    .line 610
    return-void
.end method

.method public pause()V
    .registers 3

    .line 647
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_14

    .line 649
    :try_start_4
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 650
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    .line 653
    :cond_11
    goto :goto_13

    .line 652
    :catchall_12
    move-exception v0

    .line 654
    :goto_13
    return-void

    .line 657
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_27

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 658
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_28

    .line 661
    :cond_27
    goto :goto_29

    .line 660
    :catchall_28
    move-exception v0

    .line 662
    :goto_29
    return-void
.end method

.method public seekTo(I)V
    .registers 4

    .line 679
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_e

    .line 680
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_d

    .line 681
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    .line 683
    :cond_d
    return-void

    .line 685
    :cond_e
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_53

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_53

    .line 686
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 687
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_53

    .line 688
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

    .line 691
    :cond_53
    return-void
.end method

.method public start()V
    .registers 3

    .line 637
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_a

    .line 638
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 639
    return-void

    .line 641
    :cond_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_15

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_15

    .line 642
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 644
    :cond_15
    return-void
.end method
