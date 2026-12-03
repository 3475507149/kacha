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


# instance fields
.field private banner:Landroid/widget/TextView;

.field private ctrl:Landroid/widget/MediaController;

.field private fallback:Z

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

    .line 29
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 46
    const-string v0, ""

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    .line 47
    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    .line 54
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$1;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$1;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    .line 61
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$2;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$2;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/ui/PlayerActivity;)Z
    .registers 1

    .line 29
    iget-boolean p0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    return p0
.end method

.method static synthetic access$002(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 29
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    return p1
.end method

.method static synthetic access$100(Lcom/novagrab/ui/PlayerActivity;)Z
    .registers 1

    .line 29
    iget-boolean p0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/novagrab/ui/PlayerActivity;J)J
    .registers 3

    .line 29
    iput-wide p1, p0, Lcom/novagrab/ui/PlayerActivity;->preparedAt:J

    return-wide p1
.end method

.method static synthetic access$1100(Lcom/novagrab/ui/PlayerActivity;II)V
    .registers 3

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    return-void
.end method

.method static synthetic access$200(Lcom/novagrab/ui/PlayerActivity;)Landroid/media/MediaPlayer;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$300(Lcom/novagrab/ui/PlayerActivity;II)V
    .registers 3

    .line 29
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->handleError(II)V

    return-void
.end method

.method static synthetic access$400(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 29
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->refreshBanner()V

    return-void
.end method

.method static synthetic access$500(Lcom/novagrab/ui/PlayerActivity;)Landroid/os/Handler;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$600(Lcom/novagrab/ui/PlayerActivity;)Landroid/widget/MediaController;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    return-object p0
.end method

.method static synthetic access$702(Lcom/novagrab/ui/PlayerActivity;Z)Z
    .registers 2

    .line 29
    iput-boolean p1, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    return p1
.end method

.method static synthetic access$800(Lcom/novagrab/ui/PlayerActivity;)V
    .registers 1

    .line 29
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startPlayback()V

    return-void
.end method

.method static synthetic access$900(Lcom/novagrab/ui/PlayerActivity;)Ljava/lang/Runnable;
    .registers 1

    .line 29
    iget-object p0, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    return-object p0
.end method

.method private handleError(II)V
    .registers 4

    .line 180
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    .line 181
    :goto_7
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 182
    if-eqz v0, :cond_10

    .line 183
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->startFallback()V

    goto :goto_13

    .line 185
    :cond_10
    invoke-direct {p0, p1, p2}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 187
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

    .line 130
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 131
    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 132
    const-string v1, "Referer"

    const-string v2, "https://www.bilibili.com/"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    return-object v0
.end method

.method private static mb(J)Ljava/lang/String;
    .registers 5

    .line 272
    const-wide/32 v0, 0x100000

    cmp-long v0, p0, v0

    if-gez v0, :cond_1e

    .line 273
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

    .line 275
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

    .line 244
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    if-nez v0, :cond_5

    .line 245
    return-void

    .line 248
    :cond_5
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_13

    .line 249
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_10

    const-string v0, "\u8fb9\u4e0b\u8fb9\u64ad"

    goto :goto_65

    :cond_10
    const-string v0, "\u7f13\u51b2\u4e2d\u2026"

    goto :goto_65

    .line 250
    :cond_13
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_63

    .line 251
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    .line 252
    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v2}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    .line 253
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    const-string v5, "\u8fb9\u4e0b\u8fb9\u64ad \u00b7 \u5df2\u53d6 "

    if-lez v4, :cond_4d

    .line 254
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

    .line 256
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

    .line 258
    :goto_62
    goto :goto_65

    .line 259
    :cond_63
    const-string v0, "\u6b63\u5728\u8fde\u63a5\u2026"

    .line 261
    :goto_65
    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_81

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_81

    .line 262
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

    .line 263
    :goto_82
    if-eqz v1, :cond_8c

    .line 264
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 265
    return-void

    .line 267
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

    .line 268
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 269
    return-void
.end method

.method private showError(II)V
    .registers 6

    .line 279
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 280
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

    .line 281
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const/4 p2, 0x0

    move-object v0, p2

    check-cast v0, Landroid/content/DialogInterface$OnClickListener;

    .line 284
    const-string v0, "\u77e5\u9053\u4e86"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 285
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 286
    return-void
.end method

.method private startFallback()V
    .registers 4

    .line 191
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    .line 192
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 193
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$9;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$9;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 200
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$10;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$10;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 207
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$11;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$11;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 214
    :try_start_28
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/VideoView;->setVideoURI(Landroid/net/Uri;Ljava/util/Map;)V

    .line 215
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->requestFocus()Z
    :try_end_3c
    .catchall {:try_start_28 .. :try_end_3c} :catchall_3d

    .line 218
    goto :goto_42

    .line 216
    :catchall_3d
    move-exception v0

    .line 217
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/novagrab/ui/PlayerActivity;->showError(II)V

    .line 219
    :goto_42
    return-void
.end method

.method private startPlayback()V
    .registers 5

    .line 137
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->surfaceOk:Z

    if-eqz v0, :cond_9c

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-nez v0, :cond_9c

    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_e

    goto/16 :goto_9c

    .line 140
    :cond_e
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 142
    :try_start_15
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_96

    const-string v1, "file:"

    if-nez v0, :cond_3d

    :try_start_21
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    goto :goto_3d

    .line 145
    :cond_2a
    new-instance v0, Lcom/novagrab/dl/HttpSource;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->headers()Ljava/util/Map;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/dl/HttpSource;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 146
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v1, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/media/MediaDataSource;)V

    goto :goto_57

    .line 143
    :cond_3d
    :goto_3d
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    iget-object v2, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_52

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v1

    goto :goto_54

    :cond_52
    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    :goto_54
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 148
    :goto_57
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v1}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setDisplay(Landroid/view/SurfaceHolder;)V

    .line 149
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$6;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$6;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 158
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$7;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$7;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 165
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    new-instance v1, Lcom/novagrab/ui/PlayerActivity$8;

    invoke-direct {v1, p0}, Lcom/novagrab/ui/PlayerActivity$8;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 171
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 172
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 173
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    const-wide/16 v2, 0x4e20

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_95
    .catchall {:try_start_21 .. :try_end_95} :catchall_96

    .line 176
    goto :goto_9b

    .line 174
    :catchall_96
    move-exception v0

    .line 175
    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Lcom/novagrab/ui/PlayerActivity;->handleError(II)V

    .line 177
    :goto_9b
    return-void

    .line 138
    :cond_9c
    :goto_9c
    return-void
.end method

.method private teardown()V
    .registers 3

    .line 222
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 224
    :try_start_5
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 226
    goto :goto_a

    .line 225
    :catchall_9
    move-exception v0

    .line 228
    :goto_a
    :try_start_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_10

    .line 230
    goto :goto_11

    .line 229
    :catchall_10
    move-exception v0

    .line 231
    :goto_11
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    .line 233
    :cond_13
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_1e

    .line 235
    :try_start_17
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->close()V
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_1b

    .line 237
    goto :goto_1c

    .line 236
    :catchall_1b
    move-exception v0

    .line 238
    :goto_1c
    iput-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    .line 240
    :cond_1e
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    .line 241
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    .line 290
    const/4 v0, 0x0

    :try_start_1
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_9

    .line 292
    goto :goto_a

    .line 291
    :catchall_9
    move-exception p1

    .line 293
    :goto_a
    return-void
.end method


# virtual methods
.method public canPause()Z
    .registers 2

    .line 399
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekBackward()Z
    .registers 2

    .line 403
    const/4 v0, 0x1

    return v0
.end method

.method public canSeekForward()Z
    .registers 2

    .line 407
    const/4 v0, 0x1

    return v0
.end method

.method public getAudioSessionId()I
    .registers 2

    .line 411
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 413
    :try_start_4
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return v0

    .line 414
    :catchall_9
    move-exception v0

    .line 417
    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public getBufferPercentage()I
    .registers 7

    .line 383
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 384
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getBufferPercentage()I

    move-result v1

    :cond_f
    return v1

    .line 386
    :cond_10
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    if-eqz v0, :cond_35

    iget-boolean v2, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-nez v2, :cond_19

    goto :goto_35

    .line 389
    :cond_19
    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->knownSize()J

    move-result-wide v2

    .line 390
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gtz v0, :cond_24

    .line 391
    return v1

    .line 393
    :cond_24
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->src:Lcom/novagrab/dl/HttpSource;

    invoke-virtual {v0}, Lcom/novagrab/dl/HttpSource;->loaded()J

    move-result-wide v0

    .line 394
    const-wide/16 v4, 0x64

    mul-long/2addr v0, v4

    div-long/2addr v0, v2

    long-to-int v0, v0

    .line 395
    const/16 v1, 0x64

    if-le v0, v1, :cond_34

    move v0, v1

    :cond_34
    return v0

    .line 387
    :cond_35
    :goto_35
    return v1
.end method

.method public getCurrentPosition()I
    .registers 4

    .line 353
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 354
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getCurrentPosition()I

    move-result v1

    :cond_f
    return v1

    .line 356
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

    .line 346
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 347
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->getDuration()I

    move-result v1

    :cond_f
    return v1

    .line 349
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

    .line 372
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_15

    .line 373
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

    .line 376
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

    .line 377
    :catchall_26
    move-exception v0

    .line 378
    return v2
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 70
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 71
    const p1, 0x7f040005

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->setContentView(I)V

    .line 72
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 74
    const p1, 0x7f030050

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/VideoView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    .line 75
    const p1, 0x7f030005

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->banner:Landroid/widget/TextView;

    .line 76
    const p1, 0x7f03000e

    invoke-virtual {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 77
    if-eqz p1, :cond_39

    .line 78
    new-instance v0, Lcom/novagrab/ui/PlayerActivity$3;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$3;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    :cond_39
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "url"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->url:Ljava/lang/String;

    .line 86
    if-eqz p1, :cond_95

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_4e

    goto :goto_95

    .line 91
    :cond_4e
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "banner"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 92
    if-eqz p1, :cond_60

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_62

    :cond_60
    const-string p1, ""

    :cond_62
    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->warn:Ljava/lang/String;

    .line 94
    new-instance p1, Landroid/widget/MediaController;

    invoke-direct {p1, p0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    .line 95
    invoke-virtual {p1, p0}, Landroid/widget/MediaController;->setMediaPlayer(Landroid/widget/MediaController$MediaPlayerControl;)V

    .line 96
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ctrl:Landroid/widget/MediaController;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1, v0}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    .line 98
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$4;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$4;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/VideoView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 111
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {p1}, Landroid/widget/VideoView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    new-instance v0, Lcom/novagrab/ui/PlayerActivity$5;

    invoke-direct {v0, p0}, Lcom/novagrab/ui/PlayerActivity$5;-><init>(Lcom/novagrab/ui/PlayerActivity;)V

    invoke-interface {p1, v0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 126
    iget-object p1, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 127
    return-void

    .line 87
    :cond_95
    :goto_95
    const-string p1, "\u6ca1\u6709\u64ad\u653e\u5730\u5740"

    invoke-direct {p0, p1}, Lcom/novagrab/ui/PlayerActivity;->toast(Ljava/lang/String;)V

    .line 88
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->finish()V

    .line 89
    return-void
.end method

.method protected onDestroy()V
    .registers 3

    .line 303
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->ticker:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 304
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lcom/novagrab/ui/PlayerActivity;->watchdog:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 305
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_19

    .line 307
    :try_start_12
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->stopPlayback()V
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_18

    .line 309
    goto :goto_19

    .line 308
    :catchall_18
    move-exception v0

    .line 311
    :cond_19
    :goto_19
    invoke-direct {p0}, Lcom/novagrab/ui/PlayerActivity;->teardown()V

    .line 312
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 313
    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 297
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 298
    invoke-virtual {p0}, Lcom/novagrab/ui/PlayerActivity;->pause()V

    .line 299
    return-void
.end method

.method public pause()V
    .registers 3

    .line 328
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_14

    .line 330
    :try_start_4
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 331
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->pause()V
    :try_end_11
    .catchall {:try_start_4 .. :try_end_11} :catchall_12

    .line 334
    :cond_11
    goto :goto_13

    .line 333
    :catchall_12
    move-exception v0

    .line 335
    :goto_13
    return-void

    .line 338
    :cond_14
    :try_start_14
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_27

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_27

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 339
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V
    :try_end_27
    .catchall {:try_start_14 .. :try_end_27} :catchall_28

    .line 342
    :cond_27
    goto :goto_29

    .line 341
    :catchall_28
    move-exception v0

    .line 343
    :goto_29
    return-void
.end method

.method public seekTo(I)V
    .registers 4

    .line 360
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_e

    .line 361
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v0, :cond_d

    .line 362
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    .line 364
    :cond_d
    return-void

    .line 366
    :cond_e
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_19

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_19

    .line 367
    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 369
    :cond_19
    return-void
.end method

.method public start()V
    .registers 3

    .line 318
    iget-boolean v0, p0, Lcom/novagrab/ui/PlayerActivity;->fallback:Z

    if-eqz v0, :cond_a

    .line 319
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->video:Landroid/widget/VideoView;

    invoke-virtual {v0}, Landroid/widget/VideoView;->start()V

    .line 320
    return-void

    .line 322
    :cond_a
    iget-object v0, p0, Lcom/novagrab/ui/PlayerActivity;->mp:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_15

    iget-boolean v1, p0, Lcom/novagrab/ui/PlayerActivity;->prepared:Z

    if-eqz v1, :cond_15

    .line 323
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 325
    :cond_15
    return-void
.end method
