.class public Lcom/novagrab/dl/HttpSource;
.super Landroid/media/MediaDataSource;
.source "HttpSource.java"


# static fields
.field private static final TRACE:I = 0x14


# instance fields
.field private volatile closed:Z

.field private volatile known:J

.field private openedAt:J

.field private final reader:Lcom/novagrab/dl/RangeReader;

.field private reads:I

.field private sizeCalls:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Landroid/media/MediaDataSource;-><init>()V

    .line 24
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/novagrab/dl/HttpSource;->openedAt:J

    .line 27
    new-instance v0, Lcom/novagrab/dl/RangeReader;

    invoke-direct {v0, p1, p2}, Lcom/novagrab/dl/RangeReader;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    .line 28
    return-void
.end method

.method private static L(Ljava/lang/String;)V
    .registers 3

    .line 116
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

    .line 118
    goto :goto_18

    .line 117
    :catchall_17
    move-exception p0

    .line 119
    :goto_18
    return-void
.end method


# virtual methods
.method public close()V
    .registers 4

    .line 109
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "close reads="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " loaded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    invoke-virtual {v1}, Lcom/novagrab/dl/RangeReader;->loaded()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " code="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    iget v1, v1, Lcom/novagrab/dl/RangeReader;->lastCode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/dl/HttpSource;->L(Ljava/lang/String;)V

    .line 110
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/dl/HttpSource;->closed:Z

    .line 111
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    invoke-virtual {v0}, Lcom/novagrab/dl/RangeReader;->close()V

    .line 112
    return-void
.end method

.method public code()I
    .registers 2

    .line 36
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    iget v0, v0, Lcom/novagrab/dl/RangeReader;->lastCode:I

    return v0
.end method

.method public err()Ljava/lang/String;
    .registers 2

    .line 41
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    iget-object v0, v0, Lcom/novagrab/dl/RangeReader;->lastErr:Ljava/lang/String;

    return-object v0
.end method

.method public getSize()J
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 55
    const-string v0, "getSize#"

    iget v1, p0, Lcom/novagrab/dl/HttpSource;->sizeCalls:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lcom/novagrab/dl/HttpSource;->sizeCalls:I

    .line 57
    :try_start_8
    iget-object v1, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    invoke-virtual {v1}, Lcom/novagrab/dl/RangeReader;->size()J

    move-result-wide v1

    .line 58
    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_4a

    .line 61
    iput-wide v1, p0, Lcom/novagrab/dl/HttpSource;->known:J

    .line 62
    iget v3, p0, Lcom/novagrab/dl/HttpSource;->sizeCalls:I

    const/4 v4, 0x3

    if-gt v3, v4, :cond_49

    .line 63
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/novagrab/dl/HttpSource;->sizeCalls:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " code="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    iget v4, v4, Lcom/novagrab/dl/RangeReader;->lastCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/novagrab/dl/HttpSource;->L(Ljava/lang/String;)V

    .line 65
    :cond_49
    return-wide v1

    .line 59
    :cond_4a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "\u62ff\u4e0d\u5230\u6587\u4ef6\u957f\u5ea6"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_52
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_52} :catch_7d
    .catchall {:try_start_8 .. :try_end_52} :catchall_52

    .line 69
    :catchall_52
    move-exception v1

    .line 70
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/novagrab/dl/HttpSource;->sizeCalls:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u629b "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/dl/HttpSource;->L(Ljava/lang/String;)V

    .line 71
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 66
    :catch_7d
    move-exception v1

    .line 67
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/novagrab/dl/HttpSource;->sizeCalls:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5931\u8d25 code="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    iget v2, v2, Lcom/novagrab/dl/RangeReader;->lastCode:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/novagrab/dl/HttpSource;->L(Ljava/lang/String;)V

    .line 68
    throw v1
.end method

.method public knownSize()J
    .registers 3

    .line 50
    iget-wide v0, p0, Lcom/novagrab/dl/HttpSource;->known:J

    return-wide v0
.end method

.method public loaded()J
    .registers 3

    .line 31
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    invoke-virtual {v0}, Lcom/novagrab/dl/RangeReader;->loaded()J

    move-result-wide v0

    return-wide v0
.end method

.method public readAt(J[BII)I
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 77
    const-string v0, " len="

    const-string v1, " pos="

    const-string v2, "readAt#"

    iget-boolean v3, p0, Lcom/novagrab/dl/HttpSource;->closed:Z

    if-eqz v3, :cond_c

    .line 78
    const/4 p1, -0x1

    return p1

    .line 80
    :cond_c
    iget-wide v3, p0, Lcom/novagrab/dl/HttpSource;->known:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-gtz v3, :cond_19

    .line 83
    :try_start_14
    invoke-virtual {p0}, Lcom/novagrab/dl/HttpSource;->getSize()J
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_14 .. :try_end_17} :catch_18

    .line 85
    goto :goto_19

    .line 84
    :catch_18
    move-exception v3

    .line 87
    :cond_19
    :goto_19
    iget v3, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    add-int/lit8 v3, v3, 0x1

    iput v3, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    .line 89
    :try_start_1f
    iget-object v4, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    move-wide v5, p1

    move-object v7, p3

    move v8, p4

    move v9, p5

    invoke-virtual/range {v4 .. v9}, Lcom/novagrab/dl/RangeReader;->readAt(J[BII)I

    move-result v3

    .line 90
    iget v4, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    const/16 v5, 0x14

    if-gt v4, v5, :cond_80

    .line 91
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " -> "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " loaded="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    .line 92
    invoke-virtual {v5}, Lcom/novagrab/dl/RangeReader;->loaded()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " t="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lcom/novagrab/dl/HttpSource;->openedAt:J

    sub-long/2addr v5, v7

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 91
    invoke-static {v4}, Lcom/novagrab/dl/HttpSource;->L(Ljava/lang/String;)V
    :try_end_80
    .catch Ljava/io/IOException; {:try_start_1f .. :try_end_80} :catch_d1
    .catchall {:try_start_1f .. :try_end_80} :catchall_81

    .line 94
    :cond_80
    return v3

    .line 99
    :catchall_81
    move-exception v3

    .line 101
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " off="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " buf="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    array-length p2, p3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u629b "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/dl/HttpSource;->L(Ljava/lang/String;)V

    .line 103
    new-instance p1, Ljava/io/IOException;

    invoke-virtual {v3}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 95
    :catch_d1
    move-exception p3

    .line 96
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    iget v2, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " \u5931\u8d25 code="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    iget p2, p2, Lcom/novagrab/dl/RangeReader;->lastCode:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/dl/HttpSource;->L(Ljava/lang/String;)V

    .line 98
    throw p3
.end method

.method public reads()I
    .registers 2

    .line 45
    iget v0, p0, Lcom/novagrab/dl/HttpSource;->reads:I

    return v0
.end method
