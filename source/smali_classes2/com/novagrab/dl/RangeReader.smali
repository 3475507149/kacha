.class public Lcom/novagrab/dl/RangeReader;
.super Ljava/lang/Object;
.source "RangeReader.java"


# instance fields
.field private conn:Ljava/net/HttpURLConnection;

.field private connPos:J

.field private final headers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private in:Ljava/io/InputStream;

.field private loaded:J

.field private size:J

.field private final url:Ljava/lang/String;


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
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 23
    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->size:J

    .line 27
    iput-object p1, p0, Lcom/novagrab/dl/RangeReader;->url:Ljava/lang/String;

    .line 28
    iput-object p2, p0, Lcom/novagrab/dl/RangeReader;->headers:Ljava/util/Map;

    .line 29
    return-void
.end method

.method private closeStream()V
    .registers 3

    .line 159
    iget-object v0, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 161
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 163
    goto :goto_a

    .line 162
    :catchall_9
    move-exception v0

    .line 164
    :goto_a
    iput-object v1, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    .line 166
    :cond_c
    iget-object v0, p0, Lcom/novagrab/dl/RangeReader;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_17

    .line 168
    :try_start_10
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    .line 170
    goto :goto_15

    .line 169
    :catchall_14
    move-exception v0

    .line 171
    :goto_15
    iput-object v1, p0, Lcom/novagrab/dl/RangeReader;->conn:Ljava/net/HttpURLConnection;

    .line 173
    :cond_17
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 174
    return-void
.end method

.method private open(J)V
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 90
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V

    .line 91
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/novagrab/dl/RangeReader;->url:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;

    .line 92
    const/16 v1, 0x3a98

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 93
    const/16 v1, 0x4e20

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 94
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 95
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 96
    const-string v1, "Accept-Encoding"

    const-string v2, "identity"

    invoke-virtual {v0, v1, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bytes="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Range"

    invoke-virtual {v0, v2, v1}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    iget-object v1, p0, Lcom/novagrab/dl/RangeReader;->headers:Ljava/util/Map;

    if-eqz v1, :cond_7b

    .line 99
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_53
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 100
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_7a

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_7a

    .line 101
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v3, v2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    :cond_7a
    goto :goto_53

    .line 105
    :cond_7b
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    .line 106
    const/16 v2, 0xc8

    if-eq v1, v2, :cond_a4

    const/16 v3, 0xce

    if-ne v1, v3, :cond_88

    goto :goto_a4

    .line 107
    :cond_88
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 108
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "HTTP "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 110
    :cond_a4
    :goto_a4
    const-string v3, "Content-Range"

    invoke-virtual {v0, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/novagrab/dl/RangeReader;->parseTotal(Ljava/lang/String;)J

    move-result-wide v3

    .line 111
    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-gtz v7, :cond_c0

    .line 112
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v7

    int-to-long v7, v7

    .line 113
    cmp-long v9, v7, v5

    if-lez v9, :cond_c0

    if-ne v1, v2, :cond_c0

    .line 114
    move-wide v3, v7

    .line 117
    :cond_c0
    cmp-long v7, v3, v5

    if-lez v7, :cond_c6

    .line 118
    iput-wide v3, p0, Lcom/novagrab/dl/RangeReader;->size:J

    .line 120
    :cond_c6
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3

    .line 121
    if-ne v1, v2, :cond_d3

    cmp-long v1, p1, v5

    if-lez v1, :cond_d3

    .line 123
    invoke-static {v3, p1, p2}, Lcom/novagrab/dl/RangeReader;->skipFully(Ljava/io/InputStream;J)V

    .line 125
    :cond_d3
    iput-object v0, p0, Lcom/novagrab/dl/RangeReader;->conn:Ljava/net/HttpURLConnection;

    .line 126
    iput-object v3, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    .line 127
    iput-wide p1, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 128
    return-void
.end method

.method private static parseTotal(Ljava/lang/String;)J
    .registers 5

    .line 131
    const-wide/16 v0, -0x1

    if-nez p0, :cond_5

    .line 132
    return-wide v0

    .line 134
    :cond_5
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 135
    if-ltz v2, :cond_25

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_16

    goto :goto_25

    .line 139
    :cond_16
    :try_start_16
    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_22
    .catch Ljava/lang/NumberFormatException; {:try_start_16 .. :try_end_22} :catch_23

    return-wide v0

    .line 140
    :catch_23
    move-exception p0

    .line 141
    return-wide v0

    .line 136
    :cond_25
    :goto_25
    return-wide v0
.end method

.method private static skipFully(Ljava/io/InputStream;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    nop

    :goto_1
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_22

    .line 147
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v2

    .line 148
    cmp-long v0, v2, v0

    if-gtz v0, :cond_20

    .line 149
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_18

    .line 152
    const-wide/16 v2, 0x1

    goto :goto_20

    .line 150
    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5230\u6587\u4ef6\u5c3e"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 154
    :cond_20
    :goto_20
    sub-long/2addr p1, v2

    .line 155
    goto :goto_1

    .line 156
    :cond_22
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .registers 2

    monitor-enter p0

    .line 86
    :try_start_1
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 87
    monitor-exit p0

    return-void

    .line 85
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public loaded()J
    .registers 3

    .line 32
    iget-wide v0, p0, Lcom/novagrab/dl/RangeReader;->loaded:J

    return-wide v0
.end method

.method public declared-synchronized readAt(J[BII)I
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 52
    const/4 v0, 0x0

    if-gtz p5, :cond_6

    .line 53
    monitor-exit p0

    return v0

    .line 55
    :cond_6
    :try_start_6
    iget-object v1, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    if-eqz v1, :cond_10

    iget-wide v1, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    cmp-long v1, p1, v1

    if-eqz v1, :cond_13

    .line 56
    :cond_10
    invoke-direct {p0, p1, p2}, Lcom/novagrab/dl/RangeReader;->open(J)V
    :try_end_13
    .catchall {:try_start_6 .. :try_end_13} :catchall_43

    .line 59
    :cond_13
    nop

    .line 60
    :goto_14
    if-ge v0, p5, :cond_31

    .line 63
    :try_start_16
    iget-object p1, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    add-int p2, p4, v0

    sub-int v1, p5, v0

    invoke-virtual {p1, p3, p2, v1}, Ljava/io/InputStream;->read([BII)I

    move-result p1
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_20} :catch_29
    .catchall {:try_start_16 .. :try_end_20} :catchall_43

    .line 70
    nop

    .line 71
    if-gez p1, :cond_27

    .line 72
    :try_start_23
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V

    .line 73
    goto :goto_31

    .line 75
    :cond_27
    add-int/2addr v0, p1

    .line 76
    goto :goto_14

    .line 64
    :catch_29
    move-exception p1

    .line 65
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V

    .line 66
    if-lez v0, :cond_30

    .line 69
    goto :goto_31

    .line 67
    :cond_30
    throw p1
    :try_end_31
    .catchall {:try_start_23 .. :try_end_31} :catchall_43

    .line 77
    :cond_31
    :goto_31
    if-gtz v0, :cond_36

    .line 78
    monitor-exit p0

    const/4 p1, -0x1

    return p1

    .line 80
    :cond_36
    :try_start_36
    iget-wide p1, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    int-to-long p3, v0

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 81
    iget-wide p1, p0, Lcom/novagrab/dl/RangeReader;->loaded:J

    add-long/2addr p1, p3

    iput-wide p1, p0, Lcom/novagrab/dl/RangeReader;->loaded:J
    :try_end_41
    .catchall {:try_start_36 .. :try_end_41} :catchall_43

    .line 82
    monitor-exit p0

    return v0

    .line 51
    :catchall_43
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized size()J
    .registers 6

    monitor-enter p0

    .line 37
    :try_start_1
    iget-wide v0, p0, Lcom/novagrab/dl/RangeReader;->size:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_18

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-ltz v4, :cond_b

    .line 38
    monitor-exit p0

    return-wide v0

    .line 41
    :cond_b
    :try_start_b
    invoke-direct {p0, v2, v3}, Lcom/novagrab/dl/RangeReader;->open(J)V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_e} :catch_13
    .catchall {:try_start_b .. :try_end_e} :catchall_18

    .line 44
    nop

    .line 45
    :try_start_f
    iget-wide v0, p0, Lcom/novagrab/dl/RangeReader;->size:J
    :try_end_11
    .catchall {:try_start_f .. :try_end_11} :catchall_18

    monitor-exit p0

    return-wide v0

    .line 42
    :catch_13
    move-exception v0

    .line 43
    monitor-exit p0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 36
    :catchall_18
    move-exception v0

    monitor-exit p0

    throw v0
.end method
