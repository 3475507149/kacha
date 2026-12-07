.class public final Lcom/novagrab/dl/Downloader;
.super Ljava/lang/Object;
.source "Downloader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/dl/Downloader$Callback;
    }
.end annotation


# static fields
.field public static final PHASE_AUDIO:Ljava/lang/String; = "\u97f3\u9891"

.field public static final PHASE_MUX:Ljava/lang/String; = "\u5408\u5e76"

.field public static final PHASE_SAVE:Ljava/lang/String; = "\u5199\u5165\u76f8\u518c/\u4e0b\u8f7d\u76ee\u5f55"

.field public static final PHASE_VIDEO:Ljava/lang/String; = "\u89c6\u9891"

# 当前正在跑的任务，给 AudioFmt/AudioFast 报阶段进度用（转换时界面不会一直停在 100%）
.field public static volatile current:Lcom/novagrab/dl/Downloader;


# instance fields
.field private final audio:Lcom/novagrab/core/Quality;

.field private volatile audioDone:J

.field private final audioOnly:Z

.field private volatile audioTotal:J

.field private final baseName:Ljava/lang/String;

.field private final cb:Lcom/novagrab/dl/Downloader$Callback;

.field private final cookie:Ljava/lang/String;

.field private final ctx:Landroid/content/Context;

.field private final gate:Lcom/novagrab/core/RunGate;

.field private final overall:Lcom/novagrab/core/Progress;

.field private final partProgress:Lcom/novagrab/core/Progress;

.field private volatile phase:Ljava/lang/String;

# -1 = 没有分阶段进度（正常下载/合并），0..100 = 转换或写入阶段自己的百分比
.field private volatile stagePct:I

# 自己算的下载速度（字节/秒），不依赖 Progress 的 EMA：
# spdBytes/spdMs 是上一次采样点，spdEma 是平滑后的速度，0 表示没有速度
.field private volatile spdBytes:J

.field private volatile spdEma:J

.field private volatile spdMs:J

.field private final referer:Ljava/lang/String;

.field private resultNote:Ljava/lang/String;

.field private volatile running:Z

.field private final ua:Ljava/lang/String;

.field private final video:Lcom/novagrab/core/Quality;

.field private volatile videoDone:J

.field private volatile videoTotal:J


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/novagrab/core/Quality;Lcom/novagrab/core/Quality;Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/novagrab/dl/Downloader$Callback;)V
    .locals 3

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/novagrab/dl/Downloader;->stagePct:I

    .line 50
    new-instance v0, Lcom/novagrab/core/RunGate;

    invoke-direct {v0}, Lcom/novagrab/core/RunGate;-><init>()V

    iput-object v0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    .line 51
    new-instance v0, Lcom/novagrab/core/Progress;

    invoke-direct {v0}, Lcom/novagrab/core/Progress;-><init>()V

    iput-object v0, p0, Lcom/novagrab/dl/Downloader;->overall:Lcom/novagrab/core/Progress;

    .line 52
    new-instance v0, Lcom/novagrab/core/Progress;

    invoke-direct {v0}, Lcom/novagrab/core/Progress;-><init>()V

    iput-object v0, p0, Lcom/novagrab/dl/Downloader;->partProgress:Lcom/novagrab/core/Progress;

    const-string v0, ""

    .line 54
    iput-object v0, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 55
    iput-wide v1, p0, Lcom/novagrab/dl/Downloader;->videoTotal:J

    .line 56
    iput-wide v1, p0, Lcom/novagrab/dl/Downloader;->audioTotal:J

    .line 59
    iput-object v0, p0, Lcom/novagrab/dl/Downloader;->resultNote:Ljava/lang/String;

    .line 63
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    .line 64
    iput-object p2, p0, Lcom/novagrab/dl/Downloader;->video:Lcom/novagrab/core/Quality;

    .line 65
    iput-object p3, p0, Lcom/novagrab/dl/Downloader;->audio:Lcom/novagrab/core/Quality;

    .line 66
    invoke-static {p4}, Lcom/novagrab/core/Naming;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/novagrab/dl/Downloader;->baseName:Ljava/lang/String;

    .line 67
    iput-boolean p5, p0, Lcom/novagrab/dl/Downloader;->audioOnly:Z

    .line 68
    iput-object p6, p0, Lcom/novagrab/dl/Downloader;->ua:Ljava/lang/String;

    .line 69
    iput-object p7, p0, Lcom/novagrab/dl/Downloader;->referer:Ljava/lang/String;

    if-nez p8, :cond_0

    move-object p8, v0

    .line 70
    :cond_0
    iput-object p8, p0, Lcom/novagrab/dl/Downloader;->cookie:Ljava/lang/String;

    .line 71
    iput-object p9, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    sput-object p0, Lcom/novagrab/dl/Downloader;->current:Lcom/novagrab/dl/Downloader;

    const-string v0, "ctor"

    invoke-static {v0}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$000(Lcom/novagrab/dl/Downloader;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Lcom/novagrab/dl/Downloader;->execute()V

    return-void
.end method

.method private checkAbort()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 100
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {p0}, Lcom/novagrab/core/RunGate;->checkpoint()V

    return-void
.end method

.method private varargs cleanup([Ljava/io/File;)V
    .locals 3

    .line 214
    array-length p0, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p0, :cond_1

    aget-object v1, p1, v0

    if-eqz v1, :cond_0

    .line 215
    :try_start_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static deleteWorkFiles(Landroid/content/Context;)V
    .locals 3

    .line 296
    sget-object v0, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    .line 298
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "work"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 299
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 300
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private dlPart(Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/novagrab/dl/Downloader;->download(Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v1

    const-string v2, "dl break"

    invoke-static {v2, v1}, Lcom/novagrab/Diag;->t(Ljava/lang/String;Ljava/lang/Throwable;)V

    instance-of v2, v1, Lcom/novagrab/core/GrabException;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/novagrab/core/GrabException;

    iget-object v2, v2, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    sget-object v3, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    if-eq v2, v3, :cond_0

    throw v1

    :cond_0
    const/4 v2, 0x2

    if-ge v0, v2, :cond_1

    add-int/lit8 v0, v0, 0x1

    const-wide/16 v2, 0x2bc

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    goto :goto_0

    :cond_1
    throw v1
.end method

.method private download(Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 221
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    move-result v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v4

    goto :goto_0

    :cond_0
    move-wide v4, v2

    .line 222
    :goto_0
    move-object/from16 v1, p4

    invoke-static {v1, v4, v5}, Lcom/novagrab/Diag;->dl(Ljava/lang/String;J)V

    new-instance v1, Ljava/net/URL;

    move-object/from16 v6, p2

    invoke-direct {v1, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v1

    check-cast v1, Ljava/net/HttpURLConnection;

    const/16 v6, 0x3a98

    .line 223
    invoke-virtual {v1, v6}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v6, 0x7530

    .line 224
    invoke-virtual {v1, v6}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const-string v6, "User-Agent"

    .line 225
    iget-object v7, v0, Lcom/novagrab/dl/Downloader;->ua:Ljava/lang/String;

    invoke-virtual {v1, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v6, "Referer"

    .line 226
    iget-object v7, v0, Lcom/novagrab/dl/Downloader;->referer:Ljava/lang/String;

    invoke-virtual {v1, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object v6, v0, Lcom/novagrab/dl/Downloader;->cookie:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "Cookie"

    iget-object v7, v0, Lcom/novagrab/dl/Downloader;->cookie:Ljava/lang/String;

    invoke-virtual {v1, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v6, "Accept"

    const-string v7, "*/*"

    .line 228
    invoke-virtual {v1, v6, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    cmp-long v6, v4, v2

    if-lez v6, :cond_2

    .line 229
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "bytes="

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, "-"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "Range"

    invoke-virtual {v1, v8, v7}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 230
    :cond_2
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v7

    const/16 v8, 0x193

    if-eq v7, v8, :cond_12

    const/16 v8, 0x1a0

    if-ne v7, v8, :cond_3

    return-void

    :cond_3
    const/16 v8, 0xc8

    const/16 v9, 0xce

    if-eq v7, v8, :cond_5

    if-ne v7, v9, :cond_4

    goto :goto_1

    .line 239
    :cond_4
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u4e0b\u8f7d\u8fd4\u56de HTTP "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 241
    :cond_5
    :goto_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v10

    if-ne v7, v9, :cond_6

    add-long v12, v4, v10

    goto :goto_2

    :cond_6
    move-wide v12, v10

    :goto_2
    if-ne v7, v9, :cond_7

    if-lez v6, :cond_7

    cmp-long v8, v12, v4

    if-gtz v8, :cond_7

    goto :goto_3

    :cond_7
    move-wide v10, v12

    :goto_3
    const/4 v8, 0x0

    if-ne v7, v9, :cond_8

    if-lez v6, :cond_8

    const/4 v6, 0x1

    goto :goto_4

    :cond_8
    move v6, v8

    :goto_4
    if-nez v6, :cond_9

    move-wide v4, v2

    :cond_9
    if-eqz p3, :cond_a

    .line 247
    iput-wide v10, v0, Lcom/novagrab/dl/Downloader;->audioTotal:J

    .line 248
    iget-object v7, v0, Lcom/novagrab/dl/Downloader;->partProgress:Lcom/novagrab/core/Progress;

    invoke-virtual {v7, v10, v11}, Lcom/novagrab/core/Progress;->reset(J)V

    invoke-direct {v0}, Lcom/novagrab/dl/Downloader;->spdReset()V

    goto :goto_5

    .line 250
    :cond_a
    iput-wide v10, v0, Lcom/novagrab/dl/Downloader;->videoTotal:J

    .line 251
    iget-object v7, v0, Lcom/novagrab/dl/Downloader;->partProgress:Lcom/novagrab/core/Progress;

    invoke-virtual {v7, v10, v11}, Lcom/novagrab/core/Progress;->reset(J)V

    invoke-direct {v0}, Lcom/novagrab/dl/Downloader;->spdReset()V

    .line 253
    :goto_5
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v7

    .line 254
    new-instance v9, Ljava/io/FileOutputStream;

    move-object/from16 v12, p1

    invoke-direct {v9, v12, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    const/high16 v6, 0x10000

    new-array v6, v6, [B

    move-wide v12, v2

    .line 260
    :goto_6
    :try_start_0
    invoke-direct/range {p0 .. p0}, Lcom/novagrab/dl/Downloader;->waitIfPaused()V

    .line 261
    invoke-virtual {v7, v6}, Ljava/io/InputStream;->read([B)I

    move-result v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-gez v14, :cond_e

    .line 276
    :try_start_1
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 277
    :catch_0
    :try_start_2
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 278
    :catch_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz p3, :cond_b

    .line 280
    iput-wide v4, v0, Lcom/novagrab/dl/Downloader;->audioDone:J

    goto :goto_7

    :cond_b
    iput-wide v4, v0, Lcom/novagrab/dl/Downloader;->videoDone:J

    :goto_7
    cmp-long v1, v10, v2

    if-lez v1, :cond_d

    cmp-long v1, v4, v10

    if-ltz v1, :cond_c

    goto :goto_8

    .line 282
    :cond_c
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u53ea\u4e0b\u5230 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " \u5b57\u8282\uff0c\u8fde\u63a5\u88ab\u4e2d\u65ad\uff08\u53ef\u70b9\u7ee7\u7eed\u7eed\u4f20\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 284
    :cond_d
    :goto_8
    move-object/from16 v1, p4

    invoke-static {v1, v4, v5}, Lcom/novagrab/Diag;->dl(Ljava/lang/String;J)V

    invoke-direct/range {p0 .. p0}, Lcom/novagrab/dl/Downloader;->recomputeOverall()V

    .line 285
    iget-object v1, v0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {v1, v0}, Lcom/novagrab/dl/Downloader$Callback;->onProgress(Lcom/novagrab/dl/Downloader;)V

    return-void

    .line 263
    :cond_e
    :try_start_3
    invoke-virtual {v9, v6, v8, v14}, Ljava/io/FileOutputStream;->write([BII)V

    int-to-long v14, v14

    add-long/2addr v4, v14

    .line 265
    iget-object v14, v0, Lcom/novagrab/dl/Downloader;->partProgress:Lcom/novagrab/core/Progress;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    move-wide v15, v4

    move-wide/from16 v17, v10

    invoke-virtual/range {v14 .. v20}, Lcom/novagrab/core/Progress;->update(JJJ)V

    .line 266
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    sub-long v16, v14, v12

    const-wide/16 v18, 0xdc

    cmp-long v16, v16, v18

    if-lez v16, :cond_10

    if-eqz p3, :cond_f

    .line 269
    iput-wide v4, v0, Lcom/novagrab/dl/Downloader;->audioDone:J

    goto :goto_9

    :cond_f
    iput-wide v4, v0, Lcom/novagrab/dl/Downloader;->videoDone:J

    .line 270
    :goto_9
    invoke-direct/range {p0 .. p0}, Lcom/novagrab/dl/Downloader;->recomputeOverall()V

    .line 271
    iget-object v12, v0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {v12, v0}, Lcom/novagrab/dl/Downloader$Callback;->onProgress(Lcom/novagrab/dl/Downloader;)V

    move-wide v12, v14

    .line 273
    :cond_10
    iget-object v14, v0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {v14}, Lcom/novagrab/core/RunGate;->isCancelled()Z

    move-result v14

    if-nez v14, :cond_11

    goto/16 :goto_6

    :cond_11
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->CANCELLED:Lcom/novagrab/core/ErrorKind;

    const-string v3, ""

    invoke-direct {v0, v2, v3}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    .line 276
    :try_start_4
    invoke-virtual {v7}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 277
    :catch_2
    :try_start_5
    invoke-virtual {v9}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 278
    :catch_3
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 279
    throw v0

    .line 232
    :cond_12
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    const-string v2, "CDN \u62d2\u7edd\uff08403\uff09\uff1a\u9700\u8981\u684c\u9762 UA \u4e0e Referer"

    invoke-direct {v0, v1, v2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0
.end method

.method private execute()V
    .locals 13

    sput-object p0, Lcom/novagrab/dl/Downloader;->current:Lcom/novagrab/dl/Downloader;

    const-string v0, "exec start"

    invoke-static {v0}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    const-string v0, " "

    const-string v1, "\u5df2\u5408\u5e76 "

    const-string v2, "\u4ec5\u97f3\u9891 \u00b7 "

    const-string v3, "\u5355\u6587\u4ef6 \u00b7 "

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    .line 117
    new-instance v5, Ljava/io/File;

    invoke-direct {p0}, Lcom/novagrab/dl/Downloader;->workDir()Ljava/io/File;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "v_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ".m4s"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 118
    new-instance v6, Ljava/io/File;

    invoke-direct {p0}, Lcom/novagrab/dl/Downloader;->workDir()Ljava/io/File;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "a_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 119
    new-instance v7, Ljava/io/File;

    invoke-direct {p0}, Lcom/novagrab/dl/Downloader;->workDir()Ljava/io/File;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "out_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".mp4"

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v8, 0x0

    .line 121
    :try_start_0
    iget-boolean v9, p0, Lcom/novagrab/dl/Downloader;->audioOnly:Z
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v10, "\u5199\u5165\u76f8\u518c/\u4e0b\u8f7d\u76ee\u5f55"

    const-string v11, "\u97f3\u9891"

    if-eqz v9, :cond_1

    .line 122
    :try_start_1
    iget-object v1, p0, Lcom/novagrab/dl/Downloader;->audio:Lcom/novagrab/core/Quality;

    if-eqz v1, :cond_0

    .line 123
    iput-object v11, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    .line 124
    iget-object v1, p0, Lcom/novagrab/dl/Downloader;->audio:Lcom/novagrab/core/Quality;

    iget-object v1, v1, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-direct {p0, v6, v1, v3, v11}, Lcom/novagrab/dl/Downloader;->dlPart(Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;)V

    const-wide/16 v11, 0x0

    .line 125
    iput-wide v11, p0, Lcom/novagrab/dl/Downloader;->videoTotal:J

    .line 126
    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v11

    .line 127
    iput-wide v11, p0, Lcom/novagrab/dl/Downloader;->audioTotal:J

    .line 128
    iput-wide v11, p0, Lcom/novagrab/dl/Downloader;->audioDone:J

    .line 129
    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->phaseText()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/dl/Downloader;->push(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    const-string v1, "conv begin"

    invoke-static {v1}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/novagrab/dl/Downloader;->pushFmtPct(I)V

    .line 130
    iget-object v1, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/novagrab/dl/Downloader;->baseName:Ljava/lang/String;

    invoke-static {}, Lcom/novagrab/dl/AudioFmt;->key()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v6, v4, v9}, Lcom/novagrab/dl/AudioFmt;->publishAudio(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v1, "conv done"

    invoke-static {v1}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-static {v9, v3}, Lcom/novagrab/dl/AudioFmt;->pick(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    const/4 v3, 0x1

    invoke-static {v9, v3}, Lcom/novagrab/dl/AudioFmt;->pick(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const/4 v3, 0x2

    invoke-static {v9, v3}, Lcom/novagrab/dl/AudioFmt;->pick(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    const/4 v3, 0x3

    invoke-static {v9, v3}, Lcom/novagrab/dl/AudioFmt;->pick(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 132
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v1, v4, v2}, Lcom/novagrab/dl/Downloader;->finish(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array {v5, v6, v7}, [Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/novagrab/dl/Downloader;->cleanup([Ljava/io/File;)V
    :try_end_1
    .catch Lcom/novagrab/core/GrabException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 181
    iput-boolean v8, p0, Lcom/novagrab/dl/Downloader;->running:Z

    return-void

    .line 122
    :cond_0
    :try_start_2
    new-instance v1, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->NO_PLAYABLE:Lcom/novagrab/core/ErrorKind;

    const-string v3, "\u8be5\u89c6\u9891\u6ca1\u6709\u97f3\u9891\u8f68"

    invoke-direct {v1, v2, v3}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v1

    .line 136
    :cond_1
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->video:Lcom/novagrab/core/Quality;

    iget-boolean v2, v2, Lcom/novagrab/core/Quality;->dash:Z
    :try_end_2
    .catch Lcom/novagrab/core/GrabException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v9, "video/mp4"

    const-string v12, "\u89c6\u9891"

    if-eqz v2, :cond_3

    .line 137
    :try_start_3
    iput-object v12, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    .line 138
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->video:Lcom/novagrab/core/Quality;

    iget-object v2, v2, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    invoke-direct {p0, v5, v2, v8, v12}, Lcom/novagrab/dl/Downloader;->dlPart(Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;)V

    .line 139
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->audio:Lcom/novagrab/core/Quality;

    if-eqz v2, :cond_2

    .line 140
    iput-object v11, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    .line 141
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->audio:Lcom/novagrab/core/Quality;

    iget-object v2, v2, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    invoke-direct {p0, v6, v2, v8, v11}, Lcom/novagrab/dl/Downloader;->dlPart(Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;)V

    :cond_2
    const-string v2, "\u5408\u5e76"

    .line 143
    iput-object v2, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    .line 144
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {v2, p0}, Lcom/novagrab/dl/Downloader$Callback;->onProgress(Lcom/novagrab/dl/Downloader;)V
    :try_end_3
    .catch Lcom/novagrab/core/GrabException; {:try_start_3 .. :try_end_3} :catch_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_2
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    new-instance v2, Lcom/novagrab/dl/MergeSink;

    invoke-direct {v2, p0}, Lcom/novagrab/dl/MergeSink;-><init>(Lcom/novagrab/dl/Downloader;)V

    .line 147
    :try_start_4
    invoke-static {v5, v6, v7, v2}, Lcom/novagrab/dl/Remux;->mux(Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/Mp4Mux$Progress;)Lcom/novagrab/core/Mp4Mux$Result;

    move-result-object v2
    :try_end_4
    .catch Lcom/novagrab/core/GrabException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 153
    :try_start_5
    iput-object v10, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    .line 154
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, p0, Lcom/novagrab/dl/Downloader;->baseName:Ljava/lang/String;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v8}, Lcom/novagrab/dl/Downloader;->uniqueName(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    .line 155
    iget-object v4, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    invoke-static {v4, v7, v3, v9}, Lcom/novagrab/dl/MediaStoreSink;->publishDownload(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 156
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v2, Lcom/novagrab/core/Mp4Mux$Result;->videoFragments:I

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u89c6\u9891\u5e27 + "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v2, Lcom/novagrab/core/Mp4Mux$Result;->audioFragments:I

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u97f3\u9891\u5e27 \u00b7 "

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 156
    invoke-direct {p0, v4, v3, v1}, Lcom/novagrab/dl/Downloader;->finish(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array {v5, v6, v7}, [Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/novagrab/dl/Downloader;->cleanup([Ljava/io/File;)V

    goto/16 :goto_0

    :catch_0
    move-exception v1

    .line 150
    invoke-direct {p0, v5, v6, v1}, Lcom/novagrab/dl/Downloader;->saveStreamsSeparately(Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/GrabException;)V
    :try_end_5
    .catch Lcom/novagrab/core/GrabException; {:try_start_5 .. :try_end_5} :catch_3
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 181
    iput-boolean v8, p0, Lcom/novagrab/dl/Downloader;->running:Z

    return-void

    .line 159
    :cond_3
    :try_start_6
    iput-object v12, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    .line 160
    iget-object v1, p0, Lcom/novagrab/dl/Downloader;->video:Lcom/novagrab/core/Quality;

    iget-object v1, v1, Lcom/novagrab/core/Quality;->url:Ljava/lang/String;

    invoke-direct {p0, v5, v1, v8, v12}, Lcom/novagrab/dl/Downloader;->dlPart(Ljava/io/File;Ljava/lang/String;ZLjava/lang/String;)V

    .line 161
    iput-object v10, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    .line 162
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->baseName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v8}, Lcom/novagrab/dl/Downloader;->uniqueName(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 163
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    invoke-static {v2, v5, v1, v9}, Lcom/novagrab/dl/MediaStoreSink;->publishDownload(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 164
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v1, v3}, Lcom/novagrab/dl/Downloader;->finish(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    filled-new-array {v5, v6, v7}, [Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/novagrab/dl/Downloader;->cleanup([Ljava/io/File;)V
    :try_end_6
    .catch Lcom/novagrab/core/GrabException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_1

    :catch_1
    move-exception v1

    const-string v2, "dl err"

    invoke-static {v2, v1}, Lcom/novagrab/Diag;->t(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 178
    :try_start_7
    filled-new-array {v5, v6, v7}, [Ljava/io/File;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/novagrab/dl/Downloader;->cleanup([Ljava/io/File;)V

    .line 179
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    new-instance v3, Lcom/novagrab/core/GrabException;

    sget-object v4, Lcom/novagrab/core/ErrorKind;->UNKNOWN:Lcom/novagrab/core/ErrorKind;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Lcom/novagrab/dl/Downloader$Callback;->onError(Lcom/novagrab/core/GrabException;)V

    goto :goto_0

    :catch_2
    move-exception v1

    const-string v2, "dl ioerr"

    invoke-static {v2, v1}, Lcom/novagrab/Diag;->t(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 175
    filled-new-array {v5, v6, v7}, [Ljava/io/File;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/novagrab/dl/Downloader;->cleanup([Ljava/io/File;)V

    .line 176
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    new-instance v3, Lcom/novagrab/core/GrabException;

    invoke-static {v1}, Lcom/novagrab/dl/Downloader;->kindOf(Ljava/io/IOException;)Lcom/novagrab/core/ErrorKind;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Lcom/novagrab/dl/Downloader$Callback;->onError(Lcom/novagrab/core/GrabException;)V

    goto :goto_0

    :catch_3
    move-exception v0

    .line 167
    iget-object v1, v0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->CANCELLED:Lcom/novagrab/core/ErrorKind;

    if-ne v1, v2, :cond_4

    .line 168
    filled-new-array {v5, v6, v7}, [Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/novagrab/dl/Downloader;->cleanup([Ljava/io/File;)V

    .line 169
    iget-object v1, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {v1, v0}, Lcom/novagrab/dl/Downloader$Callback;->onError(Lcom/novagrab/core/GrabException;)V

    goto :goto_0

    .line 171
    :cond_4
    filled-new-array {v5, v6, v7}, [Ljava/io/File;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/novagrab/dl/Downloader;->cleanup([Ljava/io/File;)V

    .line 172
    iget-object v1, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {v1, v0}, Lcom/novagrab/dl/Downloader$Callback;->onError(Lcom/novagrab/core/GrabException;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 181
    :goto_0
    iput-boolean v8, p0, Lcom/novagrab/dl/Downloader;->running:Z

    return-void

    :goto_1
    iput-boolean v8, p0, Lcom/novagrab/dl/Downloader;->running:Z

    const-string v1, "dl abort"

    invoke-static {v1, v0}, Lcom/novagrab/Diag;->t(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 182
    throw v0
.end method

.method private finish(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "finish"

    invoke-static {v0}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    # 收尾后不再需要推进度，顺手放掉静态引用，别把 Activity 一直挂着
    const/4 v0, 0x0

    sput-object v0, Lcom/novagrab/dl/Downloader;->current:Lcom/novagrab/dl/Downloader;

    .line 200
    iput-object p3, p0, Lcom/novagrab/dl/Downloader;->resultNote:Ljava/lang/String;

    .line 201
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {p0, p1, p2, p3}, Lcom/novagrab/dl/Downloader$Callback;->onDone(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static kindOf(Ljava/io/IOException;)Lcom/novagrab/core/ErrorKind;
    .locals 4

    sget-object v0, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    instance-of v1, p0, Ljava/io/FileNotFoundException;

    if-eqz v1, :cond_0

    sget-object v0, Lcom/novagrab/core/ErrorKind;->STORAGE:Lcom/novagrab/core/ErrorKind;

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    const-string v2, "ENOSPC"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v0, Lcom/novagrab/core/ErrorKind;->STORAGE:Lcom/novagrab/core/ErrorKind;

    goto :goto_0

    :cond_1
    const-string v2, "EACCES"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v0, Lcom/novagrab/core/ErrorKind;->STORAGE:Lcom/novagrab/core/ErrorKind;

    goto :goto_0

    :cond_2
    const-string v2, "Permission denied"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v0, Lcom/novagrab/core/ErrorKind;->STORAGE:Lcom/novagrab/core/ErrorKind;

    goto :goto_0

    :cond_3
    const-string v2, "No space"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v0, Lcom/novagrab/core/ErrorKind;->STORAGE:Lcom/novagrab/core/ErrorKind;

    :cond_4
    :goto_0
    return-object v0
.end method

.method private spdReset()V
    .locals 4

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/novagrab/dl/Downloader;->spdEma:J

    iput-wide v0, p0, Lcom/novagrab/dl/Downloader;->spdBytes:J

    iput-wide v0, p0, Lcom/novagrab/dl/Downloader;->spdMs:J

    return-void
.end method


.method private spdSample(J)V
    .locals 10

    # 用「这一段时间里多了多少字节」直接算速度，>=200ms 采一次，再按 3/4 平滑。
    # 全部用 long 加减乘除，不用移位（移位要 int 寄存器，上一版就是这里被校验器拒了）
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0

    iget-wide v2, p0, Lcom/novagrab/dl/Downloader;->spdMs:J
    const-wide/16 v4, 0x0
    cmp-long v6, v2, v4
    if-nez v6, :smpl_have      # if-nez = 不等于 0 才跳：已有基准点就去算速度

    # 第一次采样：只记基准点，不算速度
    iput-wide p1, p0, Lcom/novagrab/dl/Downloader;->spdBytes:J
    iput-wide v0, p0, Lcom/novagrab/dl/Downloader;->spdMs:J
    return-void

    :smpl_have
    sub-long v4, v0, v2
    const-wide/16 v6, 0xc8
    cmp-long v8, v4, v6
    if-ltz v8, :smpl_skip       # if-ltz = 小于 0 才跳：不到 200ms 先不算

    iget-wide v2, p0, Lcom/novagrab/dl/Downloader;->spdBytes:J
    sub-long v2, p1, v2
    const-wide/16 v6, 0x3e8
    mul-long/2addr v2, v6
    div-long/2addr v2, v4      # v2 = 字节/秒

    const-string v8, "spd"
    invoke-static {v8, v2, v3}, Lcom/novagrab/Diag;->dl(Ljava/lang/String;J)V

    iget-wide v4, p0, Lcom/novagrab/dl/Downloader;->spdEma:J
    const-wide/16 v6, 0x0
    cmp-long v8, v4, v6
    if-gtz v8, :smpl_store     # if-gtz = 大于 0 才跳：还没有平滑值就直接用这次的

    const-wide/16 v6, 0x3
    mul-long/2addr v4, v6
    add-long/2addr v4, v2
    const-wide/16 v6, 0x4
    div-long/2addr v4, v6
    move-wide v2, v4

    :smpl_store
    iput-wide v2, p0, Lcom/novagrab/dl/Downloader;->spdEma:J
    iput-wide p1, p0, Lcom/novagrab/dl/Downloader;->spdBytes:J
    iput-wide v0, p0, Lcom/novagrab/dl/Downloader;->spdMs:J
    return-void

    :smpl_skip
    return-void
.end method


.method public speedBps()J
    .locals 2

    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->spdEma:J

    return-wide v0
.end method


.method public speedText()Ljava/lang/String;
    .locals 2

    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->spdEma:J

    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->speed(J)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


.method private recomputeOverall()V
    .locals 12

    .line 289
    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->videoTotal:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->videoTotal:J

    goto :goto_0

    :cond_0
    move-wide v0, v2

    :goto_0
    iget-wide v4, p0, Lcom/novagrab/dl/Downloader;->audioTotal:J

    cmp-long v4, v4, v2

    if-lez v4, :cond_1

    iget-wide v2, p0, Lcom/novagrab/dl/Downloader;->audioTotal:J

    :cond_1
    add-long v7, v0, v2

    .line 290
    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->videoDone:J

    iget-wide v2, p0, Lcom/novagrab/dl/Downloader;->audioDone:J

    add-long v5, v0, v2

    .line 291
    # 原来每次刷新都 reset，速度和剩余时间会被清零，界面上一直显示「—」
    # 只有总大小变了（换轨道/刚拿到 Content-Length）才重置，平时只喂进度
    iget-object v4, p0, Lcom/novagrab/dl/Downloader;->overall:Lcom/novagrab/core/Progress;

    invoke-virtual {v4}, Lcom/novagrab/core/Progress;->total()J

    move-result-wide v9

    cmp-long v11, v9, v7

    if-nez v11, :no_reset

    invoke-virtual {v4, v7, v8}, Lcom/novagrab/core/Progress;->reset(J)V

    :no_reset
    .line 292

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual/range {v4 .. v10}, Lcom/novagrab/core/Progress;->update(JJJ)V

    # 顺带用同一份 done 采样速度，界面读的是 speedText()
    invoke-direct {p0, v5, v6}, Lcom/novagrab/dl/Downloader;->spdSample(J)V

    return-void
.end method

.method private saveStreamsSeparately(Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/GrabException;)V
    .locals 5

    const-string v0, "\u5408\u5e76\u5931\u8d25\uff08"

    .line 187
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->baseName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " - \u89c6\u9891\u8f68(\u65e0\u58f0).mp4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2}, Lcom/novagrab/dl/Downloader;->uniqueName(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 188
    iget-object v2, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    const-string v3, "video/mp4"

    invoke-static {v2, p1, v1, v3}, Lcom/novagrab/dl/MediaStoreSink;->publishDownload(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 189
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/novagrab/dl/Downloader;->baseName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " - \u97f3\u9891\u8f68.m4a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-direct {p0, v2, v3}, Lcom/novagrab/dl/Downloader;->uniqueName(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    .line 190
    iget-object v3, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    const-string v4, "audio/mp4"

    invoke-static {v3, p2, v2, v4}, Lcom/novagrab/dl/MediaStoreSink;->publishDownload(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    .line 191
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p3, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object p3, p3, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\uff09\uff0c\u5df2\u5206\u522b\u4fdd\u5b58\u4e24\u6761\u6d41\uff1a\u89c6\u9891\u8f68\u65e0\u58f0\u97f3\u3001\u97f3\u9891\u8f68\u5355\u72ec\u53ef\u64ad"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/novagrab/dl/Downloader;->resultNote:Ljava/lang/String;

    .line 192
    iget-object p3, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {p3, p1, v1, p2}, Lcom/novagrab/dl/Downloader$Callback;->onDone(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 194
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    new-instance p2, Lcom/novagrab/core/GrabException;

    sget-object p3, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u5408\u5e76\u5931\u8d25\u4e14\u5206\u8f68\u4fdd\u5b58\u4e5f\u5931\u8d25\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 195
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p3, p1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    .line 194
    invoke-interface {p0, p2}, Lcom/novagrab/dl/Downloader$Callback;->onError(Lcom/novagrab/core/GrabException;)V

    :goto_0
    return-void
.end method

.method private uniqueName(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    .line 205
    invoke-static {p1}, Lcom/novagrab/core/Naming;->lastExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 206
    invoke-static {p1}, Lcom/novagrab/core/Naming;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 208
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    invoke-static {p0}, Lcom/novagrab/dl/MediaStoreSink;->existingDownloads(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    goto :goto_0

    .line 209
    :cond_0
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    invoke-static {p0}, Lcom/novagrab/dl/MediaStoreSink;->existingDownloads(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 210
    :goto_0
    invoke-static {p1, v0, p0}, Lcom/novagrab/core/Naming;->unique(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private waitIfPaused()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 104
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {p0}, Lcom/novagrab/core/RunGate;->checkpoint()V

    return-void
.end method

.method private workDir()Ljava/io/File;
    .locals 2

    .line 92
    iget-object v0, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    .line 93
    new-instance v0, Ljava/io/File;

    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->ctx:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "dl"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 94
    :cond_0
    new-instance p0, Ljava/io/File;

    const-string v1, "work"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 95
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    return-object p0
.end method


# virtual methods
.method public audioDone()J
    .locals 2

    .line 80
    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->audioDone:J

    return-wide v0
.end method

.method public audioTotal()J
    .locals 2

    .line 82
    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->audioTotal:J

    return-wide v0
.end method

.method public cancel()V
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {p0}, Lcom/novagrab/core/RunGate;->cancel()V

    return-void
.end method

.method public isCancelled()Z
    .locals 0

    .line 76
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {p0}, Lcom/novagrab/core/RunGate;->isCancelled()Z

    move-result p0

    return p0
.end method

.method public isPaused()Z
    .locals 0

    .line 75
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {p0}, Lcom/novagrab/core/RunGate;->isPaused()Z

    move-result p0

    return p0
.end method

.method public isRunning()Z
    .locals 0

    .line 77
    iget-boolean p0, p0, Lcom/novagrab/dl/Downloader;->running:Z

    return p0
.end method

.method public mergeProgress(JJ)V
    .locals 2

    iput-wide p1, p0, Lcom/novagrab/dl/Downloader;->videoDone:J

    iput-wide p3, p0, Lcom/novagrab/dl/Downloader;->videoTotal:J

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/novagrab/dl/Downloader;->audioDone:J

    iput-wide v0, p0, Lcom/novagrab/dl/Downloader;->audioTotal:J

    iget-object v0, p0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    invoke-interface {v0, p0}, Lcom/novagrab/dl/Downloader$Callback;->onProgress(Lcom/novagrab/dl/Downloader;)V

    return-void
.end method

.method public note()Ljava/lang/String;
    .locals 0

    .line 83
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->resultNote:Ljava/lang/String;

    return-object p0
.end method

.method public overall()Lcom/novagrab/core/Progress;
    .locals 0

    .line 78
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->overall:Lcom/novagrab/core/Progress;

    return-object p0
.end method

.method public pause()V
    .locals 0

    .line 85
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {p0}, Lcom/novagrab/core/RunGate;->pause()V

    return-void
.end method

.method public static push(Ljava/lang/String;)V
    .registers 5

    # 阶段切换先留个痕，卡住时能看出走到哪
    invoke-static {p0}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    # 转换/写入阶段没有下载回调，靠这个把当前阶段推给界面
    sget-object v0, Lcom/novagrab/dl/Downloader;->current:Lcom/novagrab/dl/Downloader;

    if-eqz v0, :push_have

    const-string v1, "push: current null"

    invoke-static {v1}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    return-void

    :push_have

    iput-object p0, v0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, v0, Lcom/novagrab/dl/Downloader;->stagePct:I

    # 进了新阶段，速度/剩余不再是从下载阶段带过来的旧数字
    iget-object v1, v0, Lcom/novagrab/dl/Downloader;->overall:Lcom/novagrab/core/Progress;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/novagrab/core/Progress;->reset(J)V

    invoke-direct {v0}, Lcom/novagrab/dl/Downloader;->spdReset()V

    iget-object v1, v0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    if-nez v1, :done

    invoke-interface {v1, v0}, Lcom/novagrab/dl/Downloader$Callback;->onProgress(Lcom/novagrab/dl/Downloader;)V

    :done
    return-void
.end method

.method public static pushPct(Ljava/lang/String;I)V
    .registers 6

    # 阶段文字 + 数字百分比，例如「转换音频格式 37%」
    sget-object v0, Lcom/novagrab/dl/Downloader;->current:Lcom/novagrab/dl/Downloader;

    if-nez v0, :done

    iput p1, v0, Lcom/novagrab/dl/Downloader;->stagePct:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    invoke-static {v1}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    iget-object v1, v0, Lcom/novagrab/dl/Downloader;->cb:Lcom/novagrab/dl/Downloader$Callback;

    if-nez v1, :done

    invoke-interface {v1, v0}, Lcom/novagrab/dl/Downloader$Callback;->onProgress(Lcom/novagrab/dl/Downloader;)V

    :done
    return-void
.end method

.method public static pushFmtPct(I)V
    .registers 2

    const-string v0, "\u8f6c\u6362\u683c\u5f0f "

    invoke-static {v0, p0}, Lcom/novagrab/dl/Downloader;->pushPct(Ljava/lang/String;I)V

    return-void
.end method

.method public static pushSavePct(I)V
    .registers 2

    const-string v0, "\u5199\u5165\u76f8\u518c/\u4e0b\u8f7d\u76ee\u5f55 "

    invoke-static {v0, p0}, Lcom/novagrab/dl/Downloader;->pushPct(Ljava/lang/String;I)V

    return-void
.end method

.method public stagePct()I
    .registers 2

    iget v0, p0, Lcom/novagrab/dl/Downloader;->stagePct:I

    return v0
.end method

.method public phaseTitle()Ljava/lang/String;
    .registers 4

    # 「正在」+阶段：下载是「正在下载音频」，转换是「正在转换音频格式 37%」
    invoke-virtual {p0}, Lcom/novagrab/dl/Downloader;->phase()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u89c6\u9891"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_v

    const-string v0, "\u6b63\u5728\u4e0b\u8f7d\u89c6\u9891"

    return-object v0

    :cond_v
    const-string v1, "\u97f3\u9891"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string v0, "\u6b63\u5728\u4e0b\u8f7d\u97f3\u9891"

    return-object v0

    :cond_a
    const-string v1, "\u5408\u5e76"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_m

    const-string v0, "\u6b63\u5728\u5408\u5e76\u97f3\u89c6\u9891"

    return-object v0

    :cond_m
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u6b63\u5728"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public phase()Ljava/lang/String;
    .locals 0

    .line 74
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->phase:Ljava/lang/String;

    return-object p0
.end method

.method public resume()V
    .locals 0

    .line 87
    iget-object p0, p0, Lcom/novagrab/dl/Downloader;->gate:Lcom/novagrab/core/RunGate;

    invoke-virtual {p0}, Lcom/novagrab/core/RunGate;->resume()V

    return-void
.end method

.method public start()V
    .locals 2

    .line 108
    iget-boolean v0, p0, Lcom/novagrab/dl/Downloader;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 109
    iput-boolean v0, p0, Lcom/novagrab/dl/Downloader;->running:Z

    .line 110
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/novagrab/dl/Downloader$1;

    invoke-direct {v1, p0}, Lcom/novagrab/dl/Downloader$1;-><init>(Lcom/novagrab/dl/Downloader;)V

    const-string p0, "novagrab-dl"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public videoDone()J
    .locals 2

    .line 79
    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->videoDone:J

    return-wide v0
.end method

.method public videoTotal()J
    .locals 2

    .line 81
    iget-wide v0, p0, Lcom/novagrab/dl/Downloader;->videoTotal:J

    return-wide v0
.end method
