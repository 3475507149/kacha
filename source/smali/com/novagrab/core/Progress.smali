.class public final Lcom/novagrab/core/Progress;
.super Ljava/lang/Object;
.source "Progress.java"


# instance fields
.field private done:J

.field private emaBps:D

.field private lastBytes:J

.field private lastMs:J

.field private startMs:J

.field private total:J


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lcom/novagrab/core/Progress;->startMs:J

    .line 7
    iput-wide v0, p0, Lcom/novagrab/core/Progress;->lastMs:J

    return-void
.end method


# virtual methods
.method public done()J
    .locals 2

    .line 35
    iget-wide v0, p0, Lcom/novagrab/core/Progress;->done:J

    return-wide v0
.end method

.method public doneText()Ljava/lang/String;
    .locals 5

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/novagrab/core/Progress;->done:J

    invoke-static {v1, v2}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/novagrab/core/Progress;->total:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " / "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/novagrab/core/Progress;->total:J

    invoke-static {v2, v3}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public etaMs()J
    .locals 8

    .line 47
    iget-wide v0, p0, Lcom/novagrab/core/Progress;->total:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    iget-wide v4, p0, Lcom/novagrab/core/Progress;->emaBps:D

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    cmpg-double v6, v4, v6

    if-gtz v6, :cond_0

    goto :goto_0

    .line 48
    :cond_0
    iget-wide v6, p0, Lcom/novagrab/core/Progress;->done:J

    sub-long/2addr v0, v6

    cmp-long p0, v0, v2

    if-gtz p0, :cond_1

    return-wide v2

    :cond_1
    long-to-double v0, v0

    div-double/2addr v0, v4

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    double-to-long v0, v0

    return-wide v0

    :cond_2
    :goto_0
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public etaText()Ljava/lang/String;
    .locals 4

    .line 61
    invoke-virtual {p0}, Lcom/novagrab/core/Progress;->etaMs()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-gez p0, :cond_0

    const-string p0, "\u2014"

    return-object p0

    :cond_0
    const-wide/16 v2, 0x3e7

    add-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    .line 63
    div-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->seconds(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public percent()I
    .locals 8

    .line 40
    iget-wide v0, p0, Lcom/novagrab/core/Progress;->total:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_0

    const/4 p0, -0x1

    return p0

    .line 41
    :cond_0
    iget-wide v4, p0, Lcom/novagrab/core/Progress;->done:J

    const-wide/16 v6, 0x64

    mul-long/2addr v4, v6

    div-long/2addr v4, v0

    .line 42
    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    long-to-int p0, v0

    return p0
.end method

.method public percentText()Ljava/lang/String;
    .locals 1

    .line 54
    invoke-virtual {p0}, Lcom/novagrab/core/Progress;->percent()I

    move-result p0

    if-gez p0, :cond_0

    const-string p0, "\u2014"

    goto :goto_0

    .line 55
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "%"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public reset(J)V
    .locals 4

    const-wide/16 v0, -0x1

    .line 14
    iput-wide v0, p0, Lcom/novagrab/core/Progress;->startMs:J

    .line 15
    iput-wide v0, p0, Lcom/novagrab/core/Progress;->lastMs:J

    const-wide/16 v0, 0x0

    .line 16
    iput-wide v0, p0, Lcom/novagrab/core/Progress;->lastBytes:J

    const-wide/16 v2, 0x0

    .line 17
    iput-wide v2, p0, Lcom/novagrab/core/Progress;->emaBps:D

    .line 18
    iput-wide v0, p0, Lcom/novagrab/core/Progress;->done:J

    .line 19
    iput-wide p1, p0, Lcom/novagrab/core/Progress;->total:J

    return-void
.end method

.method public speedBps()J
    .locals 2

    .line 37
    iget-wide v0, p0, Lcom/novagrab/core/Progress;->emaBps:D

    double-to-long v0, v0

    return-wide v0
.end method

.method public speedText()Ljava/lang/String;
    .locals 2

    .line 58
    invoke-virtual {p0}, Lcom/novagrab/core/Progress;->speedBps()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/novagrab/core/Formats;->speed(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public total()J
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/novagrab/core/Progress;->total:J

    return-wide v0
.end method

.method public update(JJJ)V
    .locals 4

    .line 23
    iput-wide p1, p0, Lcom/novagrab/core/Progress;->done:J

    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-lez v2, :cond_0

    .line 24
    iput-wide p3, p0, Lcom/novagrab/core/Progress;->total:J

    .line 25
    :cond_0
    iget-wide p3, p0, Lcom/novagrab/core/Progress;->startMs:J

    cmp-long p3, p3, v0

    if-gez p3, :cond_1

    iput-wide p5, p0, Lcom/novagrab/core/Progress;->startMs:J

    iput-wide p5, p0, Lcom/novagrab/core/Progress;->lastMs:J

    iput-wide p1, p0, Lcom/novagrab/core/Progress;->lastBytes:J

    return-void

    .line 26
    :cond_1
    iget-wide p3, p0, Lcom/novagrab/core/Progress;->lastMs:J

    sub-long p3, p5, p3

    const-wide/16 v0, 0x32

    cmp-long v0, p3, v0

    if-ltz v0, :cond_3

    .line 28
    iget-wide v0, p0, Lcom/novagrab/core/Progress;->lastBytes:J

    sub-long v0, p1, v0

    long-to-double v0, v0

    const-wide v2, 0x408f400000000000L    # 1000.0

    mul-double/2addr v0, v2

    long-to-double p3, p3

    div-double/2addr v0, p3

    .line 29
    iget-wide p3, p0, Lcom/novagrab/core/Progress;->emaBps:D

    const-wide/16 v2, 0x0

    cmpg-double v2, p3, v2

    if-gtz v2, :cond_2

    goto :goto_0

    :cond_2
    const-wide v2, 0x3fe6666666666666L    # 0.7

    mul-double/2addr p3, v2

    const-wide v2, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v0, v2

    add-double/2addr v0, p3

    :goto_0
    iput-wide v0, p0, Lcom/novagrab/core/Progress;->emaBps:D

    .line 30
    iput-wide p5, p0, Lcom/novagrab/core/Progress;->lastMs:J

    .line 31
    iput-wide p1, p0, Lcom/novagrab/core/Progress;->lastBytes:J

    :cond_3
    return-void
.end method
