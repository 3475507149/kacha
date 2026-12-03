.class public Lcom/novagrab/dl/HttpSource;
.super Landroid/media/MediaDataSource;
.source "HttpSource.java"


# instance fields
.field private volatile closed:Z

.field private volatile known:J

.field private final reader:Lcom/novagrab/dl/RangeReader;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/Map;)V
    .registers 4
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

    .line 18
    invoke-direct {p0}, Landroid/media/MediaDataSource;-><init>()V

    .line 19
    new-instance v0, Lcom/novagrab/dl/RangeReader;

    invoke-direct {v0, p1, p2}, Lcom/novagrab/dl/RangeReader;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    iput-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    .line 20
    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 51
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/novagrab/dl/HttpSource;->closed:Z

    .line 52
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    invoke-virtual {v0}, Lcom/novagrab/dl/RangeReader;->close()V

    .line 53
    return-void
.end method

.method public getSize()J
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    invoke-virtual {v0}, Lcom/novagrab/dl/RangeReader;->size()J

    move-result-wide v0

    .line 34
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_f

    .line 37
    iput-wide v0, p0, Lcom/novagrab/dl/HttpSource;->known:J

    .line 38
    return-wide v0

    .line 35
    :cond_f
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u62ff\u4e0d\u5230\u6587\u4ef6\u957f\u5ea6"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public knownSize()J
    .registers 3

    .line 28
    iget-wide v0, p0, Lcom/novagrab/dl/HttpSource;->known:J

    return-wide v0
.end method

.method public loaded()J
    .registers 3

    .line 23
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    invoke-virtual {v0}, Lcom/novagrab/dl/RangeReader;->loaded()J

    move-result-wide v0

    return-wide v0
.end method

.method public readAt(J[BII)I
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    iget-boolean v0, p0, Lcom/novagrab/dl/HttpSource;->closed:Z

    if-eqz v0, :cond_6

    .line 44
    const/4 p1, -0x1

    return p1

    .line 46
    :cond_6
    iget-object v0, p0, Lcom/novagrab/dl/HttpSource;->reader:Lcom/novagrab/dl/RangeReader;

    move-wide v1, p1

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/novagrab/dl/RangeReader;->readAt(J[BII)I

    move-result p1

    return p1
.end method
