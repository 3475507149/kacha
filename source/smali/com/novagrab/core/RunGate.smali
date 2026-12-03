.class public final Lcom/novagrab/core/RunGate;
.super Ljava/lang/Object;
.source "RunGate.java"


# instance fields
.field private volatile cancelled:Z

.field private volatile pauseCount:J

.field private volatile paused:Z

.field private sleepMs:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x3c

    .line 12
    iput-wide v0, p0, Lcom/novagrab/core/RunGate;->sleepMs:J

    return-void
.end method


# virtual methods
.method public cancel()V
    .locals 1

    const/4 v0, 0x1

    .line 22
    iput-boolean v0, p0, Lcom/novagrab/core/RunGate;->cancelled:Z

    const/4 v0, 0x0

    .line 23
    iput-boolean v0, p0, Lcom/novagrab/core/RunGate;->paused:Z

    .line 24
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public checkpoint()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 36
    iget-boolean v0, p0, Lcom/novagrab/core/RunGate;->paused:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/novagrab/core/RunGate;->cancelled:Z

    if-nez v0, :cond_0

    .line 37
    iget-wide v0, p0, Lcom/novagrab/core/RunGate;->pauseCount:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/novagrab/core/RunGate;->pauseCount:J

    .line 38
    :goto_0
    iget-boolean v0, p0, Lcom/novagrab/core/RunGate;->paused:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/novagrab/core/RunGate;->cancelled:Z

    if-nez v0, :cond_0

    .line 40
    :try_start_0
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-wide v0, p0, Lcom/novagrab/core/RunGate;->sleepMs:J

    invoke-virtual {p0, v0, v1}, Ljava/lang/Object;->wait(J)V

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 42
    :catch_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    goto :goto_0

    .line 46
    :cond_0
    iget-boolean p0, p0, Lcom/novagrab/core/RunGate;->cancelled:Z

    if-nez p0, :cond_1

    return-void

    :cond_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->CANCELLED:Lcom/novagrab/core/ErrorKind;

    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method public isCancelled()Z
    .locals 0

    .line 28
    iget-boolean p0, p0, Lcom/novagrab/core/RunGate;->cancelled:Z

    return p0
.end method

.method public isPaused()Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Lcom/novagrab/core/RunGate;->paused:Z

    return p0
.end method

.method public pause()V
    .locals 1

    const/4 v0, 0x1

    .line 14
    iput-boolean v0, p0, Lcom/novagrab/core/RunGate;->paused:Z

    return-void
.end method

.method public pauseCount()J
    .locals 2

    .line 29
    iget-wide v0, p0, Lcom/novagrab/core/RunGate;->pauseCount:J

    return-wide v0
.end method

.method public resume()V
    .locals 1

    const/4 v0, 0x0

    .line 17
    iput-boolean v0, p0, Lcom/novagrab/core/RunGate;->paused:Z

    .line 18
    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setSleepMs(J)V
    .locals 2

    const-wide/16 v0, 0x1

    .line 32
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/novagrab/core/RunGate;->sleepMs:J

    return-void
.end method
