.class public Lcom/novagrab/dl/RangeReader;
.super Ljava/lang/Object;
.source "RangeReader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/dl/RangeReader$HttpException;
    }
.end annotation


# static fields
.field private static final BLOCK:I = 0x100000

.field private static final MAX_REDIRECT:I = 0x5


# instance fields
.field private blk:[B

.field private blkLen:I

.field private blkStart:J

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

.field public volatile lastCode:I

.field public volatile lastErr:Ljava/lang/String;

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

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 30
    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->size:J

    .line 34
    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->blkStart:J

    .line 38
    const/4 v0, -0x1

    iput v0, p0, Lcom/novagrab/dl/RangeReader;->lastCode:I

    .line 40
    const-string v0, ""

    iput-object v0, p0, Lcom/novagrab/dl/RangeReader;->lastErr:Ljava/lang/String;

    .line 43
    iput-object p1, p0, Lcom/novagrab/dl/RangeReader;->url:Ljava/lang/String;

    .line 44
    iput-object p2, p0, Lcom/novagrab/dl/RangeReader;->headers:Ljava/util/Map;

    .line 45
    return-void
.end method

.method private blockEnd(J)J
    .registers 9

    .line 252
    const-wide/32 v0, 0x100000

    add-long/2addr p1, v0

    const-wide/16 v0, 0x1

    sub-long/2addr p1, v0

    .line 253
    iget-wide v2, p0, Lcom/novagrab/dl/RangeReader;->size:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_15

    cmp-long v4, p1, v2

    if-ltz v4, :cond_15

    .line 254
    sub-long p1, v2, v0

    .line 256
    :cond_15
    return-wide p1
.end method

.method private closeStream()V
    .registers 3

    .line 310
    iget-object v0, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 312
    :try_start_5
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_5 .. :try_end_8} :catchall_9

    .line 314
    goto :goto_a

    .line 313
    :catchall_9
    move-exception v0

    .line 315
    :goto_a
    iput-object v1, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    .line 317
    :cond_c
    iget-object v0, p0, Lcom/novagrab/dl/RangeReader;->conn:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_17

    .line 319
    :try_start_10
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_13
    .catchall {:try_start_10 .. :try_end_13} :catchall_14

    .line 321
    goto :goto_15

    .line 320
    :catchall_14
    move-exception v0

    .line 322
    :goto_15
    iput-object v1, p0, Lcom/novagrab/dl/RangeReader;->conn:Ljava/net/HttpURLConnection;

    .line 324
    :cond_17
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 325
    return-void
.end method

.method private connect(JJ)Ljava/net/HttpURLConnection;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/net/URL;

    iget-object v1, p0, Lcom/novagrab/dl/RangeReader;->url:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 216
    const/4 v1, 0x0

    move v2, v1

    .line 217
    :goto_9
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v3

    check-cast v3, Ljava/net/HttpURLConnection;

    .line 218
    const/16 v4, 0x2ee0

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 219
    const/16 v4, 0x4e20

    invoke-virtual {v3, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 220
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 221
    invoke-virtual {v3, v1}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 222
    const-string v4, "Accept-Encoding"

    const-string v5, "identity"

    invoke-virtual {v3, v4, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 223
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bytes="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "-"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Range"

    invoke-virtual {v3, v5, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    iget-object v4, p0, Lcom/novagrab/dl/RangeReader;->headers:Ljava/util/Map;

    if-eqz v4, :cond_7c

    .line 225
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_54
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7c

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 226
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_7b

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    if-eqz v6, :cond_7b

    .line 227
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v6, v5}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    :cond_7b
    goto :goto_54

    .line 231
    :cond_7c
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    .line 232
    iput v4, p0, Lcom/novagrab/dl/RangeReader;->lastCode:I

    .line 233
    const/16 v5, 0x12d

    if-eq v4, v5, :cond_bc

    const/16 v5, 0x12e

    if-eq v4, v5, :cond_bc

    const/16 v5, 0x12f

    if-eq v4, v5, :cond_bc

    const/16 v5, 0x133

    if-eq v4, v5, :cond_bc

    const/16 v5, 0x134

    if-ne v4, v5, :cond_97

    goto :goto_bc

    .line 242
    :cond_97
    const/16 p1, 0xc8

    if-eq v4, p1, :cond_bb

    const/16 p1, 0xce

    if-ne v4, p1, :cond_a0

    goto :goto_bb

    .line 243
    :cond_a0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 244
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "HTTP "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v4, p1}, Lcom/novagrab/dl/RangeReader;->httpErr(ILjava/lang/String;)Lcom/novagrab/dl/RangeReader$HttpException;

    move-result-object p1

    throw p1

    .line 246
    :cond_bb
    :goto_bb
    return-object v3

    .line 234
    :cond_bc
    :goto_bc
    const-string v5, "Location"

    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 235
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 236
    if-eqz v5, :cond_d5

    const/4 v3, 0x5

    if-ge v2, v3, :cond_d5

    .line 239
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v0, v5}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 240
    nop

    .line 216
    add-int/lit8 v2, v2, 0x1

    move-object v0, v3

    goto/16 :goto_9

    .line 237
    :cond_d5
    const-string p1, "\u91cd\u5b9a\u5411"

    invoke-direct {p0, v4, p1}, Lcom/novagrab/dl/RangeReader;->httpErr(ILjava/lang/String;)Lcom/novagrab/dl/RangeReader$HttpException;

    move-result-object p1

    throw p1
.end method

.method private httpErr(ILjava/lang/String;)Lcom/novagrab/dl/RangeReader$HttpException;
    .registers 4

    .line 260
    new-instance v0, Lcom/novagrab/dl/RangeReader$HttpException;

    invoke-direct {v0, p1, p2}, Lcom/novagrab/dl/RangeReader$HttpException;-><init>(ILjava/lang/String;)V

    .line 261
    invoke-direct {p0, v0}, Lcom/novagrab/dl/RangeReader;->note(Ljava/io/IOException;)V

    .line 262
    return-object v0
.end method

.method private inBlock(J)Z
    .registers 7

    .line 107
    iget-object v0, p0, Lcom/novagrab/dl/RangeReader;->blk:[B

    if-eqz v0, :cond_14

    iget-wide v0, p0, Lcom/novagrab/dl/RangeReader;->blkStart:J

    cmp-long v2, p1, v0

    if-ltz v2, :cond_14

    iget v2, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    int-to-long v2, v2

    add-long/2addr v0, v2

    cmp-long p1, p1, v0

    if-gez p1, :cond_14

    const/4 p1, 0x1

    goto :goto_15

    :cond_14
    const/4 p1, 0x0

    :goto_15
    return p1
.end method

.method private loadBlock(J)Z
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 112
    iget-object v0, p0, Lcom/novagrab/dl/RangeReader;->blk:[B

    const/high16 v1, 0x100000

    if-nez v0, :cond_a

    .line 113
    new-array v0, v1, [B

    iput-object v0, p0, Lcom/novagrab/dl/RangeReader;->blk:[B

    .line 116
    :cond_a
    iget-object v0, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_18

    iget-wide v4, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    cmp-long v0, p1, v4

    if-nez v0, :cond_18

    move v0, v2

    goto :goto_19

    :cond_18
    move v0, v3

    .line 117
    :goto_19
    if-nez v0, :cond_37

    .line 119
    :try_start_1b
    invoke-direct {p0, p1, p2}, Lcom/novagrab/dl/RangeReader;->blockEnd(J)J

    move-result-wide v4

    invoke-direct {p0, p1, p2, v4, v5}, Lcom/novagrab/dl/RangeReader;->open(JJ)V
    :try_end_22
    .catch Lcom/novagrab/dl/RangeReader$HttpException; {:try_start_1b .. :try_end_22} :catch_23

    .line 127
    goto :goto_37

    .line 120
    :catch_23
    move-exception v0

    .line 121
    iget v1, v0, Lcom/novagrab/dl/RangeReader$HttpException;->code:I

    const/16 v2, 0x1a0

    if-ne v1, v2, :cond_36

    .line 123
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_31

    goto :goto_33

    :cond_31
    iget-wide p1, p0, Lcom/novagrab/dl/RangeReader;->size:J

    :goto_33
    iput-wide p1, p0, Lcom/novagrab/dl/RangeReader;->size:J

    .line 124
    return v3

    .line 126
    :cond_36
    throw v0

    .line 129
    :cond_37
    :goto_37
    iput-wide p1, p0, Lcom/novagrab/dl/RangeReader;->blkStart:J

    .line 130
    iput v3, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    .line 131
    move v0, v3

    :goto_3c
    const/4 v4, 0x2

    if-ge v0, v4, :cond_87

    .line 132
    :goto_3f
    iget v4, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    if-ge v4, v1, :cond_7f

    .line 135
    :try_start_43
    iget-object v5, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    iget-object v6, p0, Lcom/novagrab/dl/RangeReader;->blk:[B

    sub-int v7, v1, v4

    invoke-virtual {v5, v6, v4, v7}, Ljava/io/InputStream;->read([BII)I

    move-result v4
    :try_end_4d
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_4d} :catch_65

    .line 149
    nop

    .line 150
    if-gez v4, :cond_54

    .line 151
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V

    .line 152
    goto :goto_7f

    .line 154
    :cond_54
    iget v5, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    add-int/2addr v5, v4

    iput v5, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    .line 155
    iget-wide v5, p0, Lcom/novagrab/dl/RangeReader;->loaded:J

    int-to-long v7, v4

    add-long/2addr v5, v7

    iput-wide v5, p0, Lcom/novagrab/dl/RangeReader;->loaded:J

    .line 156
    iget-wide v4, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    add-long/2addr v4, v7

    iput-wide v4, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 157
    goto :goto_3f

    .line 136
    :catch_65
    move-exception v4

    .line 137
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V

    .line 138
    iget v5, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    if-lez v5, :cond_6e

    .line 139
    goto :goto_7f

    .line 141
    :cond_6e
    if-nez v0, :cond_7b

    .line 143
    invoke-direct {p0, v4}, Lcom/novagrab/dl/RangeReader;->note(Ljava/io/IOException;)V

    .line 144
    invoke-direct {p0, p1, p2}, Lcom/novagrab/dl/RangeReader;->blockEnd(J)J

    move-result-wide v4

    invoke-direct {p0, p1, p2, v4, v5}, Lcom/novagrab/dl/RangeReader;->open(JJ)V

    .line 145
    goto :goto_7f

    .line 147
    :cond_7b
    invoke-direct {p0, v4}, Lcom/novagrab/dl/RangeReader;->note(Ljava/io/IOException;)V

    .line 148
    throw v4

    .line 158
    :cond_7f
    :goto_7f
    iget v4, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    if-lez v4, :cond_84

    .line 159
    goto :goto_87

    .line 131
    :cond_84
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 162
    :cond_87
    :goto_87
    iget p1, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    if-lez p1, :cond_8c

    goto :goto_8d

    :cond_8c
    move v2, v3

    :goto_8d
    return v2
.end method

.method private note(Ljava/io/IOException;)V
    .registers 4

    .line 276
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 277
    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 278
    if-eqz p1, :cond_2c

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_15

    goto :goto_2c

    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2c
    :goto_2c
    iput-object v0, p0, Lcom/novagrab/dl/RangeReader;->lastErr:Ljava/lang/String;

    .line 279
    return-void
.end method

.method private open(JJ)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 195
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V

    .line 196
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/novagrab/dl/RangeReader;->connect(JJ)Ljava/net/HttpURLConnection;

    move-result-object p3

    .line 199
    :try_start_7
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object p4

    .line 200
    iget v0, p0, Lcom/novagrab/dl/RangeReader;->lastCode:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_1a

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_1a

    .line 202
    invoke-static {p4, p1, p2}, Lcom/novagrab/dl/RangeReader;->skipFully(Ljava/io/InputStream;J)V
    :try_end_1a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_1a} :catch_22

    .line 208
    :cond_1a
    nop

    .line 209
    iput-object p3, p0, Lcom/novagrab/dl/RangeReader;->conn:Ljava/net/HttpURLConnection;

    .line 210
    iput-object p4, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    .line 211
    iput-wide p1, p0, Lcom/novagrab/dl/RangeReader;->connPos:J

    .line 212
    return-void

    .line 204
    :catch_22
    move-exception p1

    .line 205
    invoke-virtual {p3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 206
    invoke-direct {p0, p1}, Lcom/novagrab/dl/RangeReader;->note(Ljava/io/IOException;)V

    .line 207
    throw p1
.end method

.method private static parseTotal(Ljava/lang/String;)J
    .registers 5

    .line 282
    const-wide/16 v0, -0x1

    if-nez p0, :cond_5

    .line 283
    return-wide v0

    .line 285
    :cond_5
    const/16 v2, 0x2f

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    .line 286
    if-ltz v2, :cond_25

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-lt v2, v3, :cond_16

    goto :goto_25

    .line 290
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

    .line 291
    :catch_23
    move-exception p0

    .line 292
    return-wide v0

    .line 287
    :cond_25
    :goto_25
    return-wide v0
.end method

.method private probe()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 170
    const-wide/32 v0, 0xfffff

    const-wide/16 v2, 0x0

    invoke-direct {p0, v2, v3, v0, v1}, Lcom/novagrab/dl/RangeReader;->connect(JJ)Ljava/net/HttpURLConnection;

    move-result-object v0

    .line 171
    const-string v1, "Content-Range"

    invoke-virtual {v0, v1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/novagrab/dl/RangeReader;->parseTotal(Ljava/lang/String;)J

    move-result-wide v4

    .line 172
    cmp-long v1, v4, v2

    if-gtz v1, :cond_27

    iget v1, p0, Lcom/novagrab/dl/RangeReader;->lastCode:I

    const/16 v6, 0xc8

    if-ne v1, v6, :cond_27

    .line 173
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getContentLength()I

    move-result v1

    int-to-long v6, v1

    .line 174
    cmp-long v1, v6, v2

    if-lez v1, :cond_27

    .line 175
    move-wide v4, v6

    .line 178
    :cond_27
    cmp-long v1, v4, v2

    if-lez v1, :cond_41

    .line 182
    iput-wide v4, p0, Lcom/novagrab/dl/RangeReader;->size:J

    .line 184
    :try_start_2d
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    iput-object v1, p0, Lcom/novagrab/dl/RangeReader;->in:Ljava/io/InputStream;

    .line 185
    iput-object v0, p0, Lcom/novagrab/dl/RangeReader;->conn:Ljava/net/HttpURLConnection;

    .line 186
    iput-wide v2, p0, Lcom/novagrab/dl/RangeReader;->connPos:J
    :try_end_37
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_37} :catch_39

    .line 191
    nop

    .line 192
    return-void

    .line 187
    :catch_39
    move-exception v1

    .line 188
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 189
    invoke-direct {p0, v1}, Lcom/novagrab/dl/RangeReader;->note(Ljava/io/IOException;)V

    .line 190
    throw v1

    .line 179
    :cond_41
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 180
    iget v0, p0, Lcom/novagrab/dl/RangeReader;->lastCode:I

    const-string v1, "\u6ca1\u6709 Content-Range"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/dl/RangeReader;->httpErr(ILjava/lang/String;)Lcom/novagrab/dl/RangeReader$HttpException;

    move-result-object v0

    throw v0
.end method

.method private static skipFully(Ljava/io/InputStream;J)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    nop

    :goto_1
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_22

    .line 298
    invoke-virtual {p0, p1, p2}, Ljava/io/InputStream;->skip(J)J

    move-result-wide v2

    .line 299
    cmp-long v0, v2, v0

    if-gtz v0, :cond_20

    .line 300
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v0

    if-ltz v0, :cond_18

    .line 303
    const-wide/16 v2, 0x1

    goto :goto_20

    .line 301
    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u5230\u6587\u4ef6\u5c3e"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 305
    :cond_20
    :goto_20
    sub-long/2addr p1, v2

    .line 306
    goto :goto_1

    .line 307
    :cond_22
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .registers 3

    monitor-enter p0

    .line 100
    :try_start_1
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->closeStream()V

    .line 101
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/novagrab/dl/RangeReader;->blk:[B

    .line 102
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/dl/RangeReader;->blkStart:J

    .line 103
    const/4 v0, 0x0

    iput v0, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I
    :try_end_e
    .catchall {:try_start_1 .. :try_end_e} :catchall_10

    .line 104
    monitor-exit p0

    return-void

    .line 99
    :catchall_10
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public loaded()J
    .registers 3

    .line 48
    iget-wide v0, p0, Lcom/novagrab/dl/RangeReader;->loaded:J

    return-wide v0
.end method

.method public declared-synchronized readAt(J[BII)I
    .registers 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    monitor-enter p0

    .line 70
    const/4 v0, 0x0

    if-gtz p5, :cond_6

    .line 71
    monitor-exit p0

    return v0

    .line 73
    :cond_6
    :try_start_6
    iget-wide v1, p0, Lcom/novagrab/dl/RangeReader;->size:J
    :try_end_8
    .catchall {:try_start_6 .. :try_end_8} :catchall_46

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    const/4 v4, -0x1

    if-ltz v3, :cond_15

    cmp-long v1, p1, v1

    if-ltz v1, :cond_15

    .line 74
    monitor-exit p0

    return v4

    .line 76
    :cond_15
    nop

    .line 77
    :goto_16
    if-ge v0, p5, :cond_40

    .line 78
    int-to-long v1, v0

    add-long/2addr v1, p1

    .line 79
    :try_start_1a
    invoke-direct {p0, v1, v2}, Lcom/novagrab/dl/RangeReader;->inBlock(J)Z

    move-result v3

    if-nez v3, :cond_27

    .line 80
    invoke-direct {p0, v1, v2}, Lcom/novagrab/dl/RangeReader;->loadBlock(J)Z

    move-result v3

    if-nez v3, :cond_27

    .line 81
    goto :goto_40

    .line 84
    :cond_27
    iget-wide v5, p0, Lcom/novagrab/dl/RangeReader;->blkStart:J

    sub-long/2addr v1, v5

    long-to-int v1, v1

    .line 85
    iget v2, p0, Lcom/novagrab/dl/RangeReader;->blkLen:I

    sub-int/2addr v2, v1

    .line 86
    if-gtz v2, :cond_31

    .line 87
    goto :goto_40

    .line 89
    :cond_31
    sub-int v3, p5, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 90
    iget-object v3, p0, Lcom/novagrab/dl/RangeReader;->blk:[B

    add-int v5, p4, v0

    invoke-static {v3, v1, p3, v5, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_3e
    .catchall {:try_start_1a .. :try_end_3e} :catchall_46

    .line 91
    add-int/2addr v0, v2

    .line 92
    goto :goto_16

    .line 93
    :cond_40
    :goto_40
    if-gtz v0, :cond_44

    .line 94
    monitor-exit p0

    return v4

    .line 96
    :cond_44
    monitor-exit p0

    return v0

    .line 69
    :catchall_46
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized size()J
    .registers 5

    monitor-enter p0

    .line 53
    :try_start_1
    iget-wide v0, p0, Lcom/novagrab/dl/RangeReader;->size:J
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_1b

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_b

    .line 54
    monitor-exit p0

    return-wide v0

    .line 57
    :cond_b
    :try_start_b
    invoke-direct {p0}, Lcom/novagrab/dl/RangeReader;->probe()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_e} :catch_13
    .catchall {:try_start_b .. :try_end_e} :catchall_1b

    .line 61
    nop

    .line 62
    :try_start_f
    iget-wide v0, p0, Lcom/novagrab/dl/RangeReader;->size:J
    :try_end_11
    .catchall {:try_start_f .. :try_end_11} :catchall_1b

    monitor-exit p0

    return-wide v0

    .line 58
    :catch_13
    move-exception v0

    .line 59
    :try_start_14
    invoke-direct {p0, v0}, Lcom/novagrab/dl/RangeReader;->note(Ljava/io/IOException;)V
    :try_end_17
    .catchall {:try_start_14 .. :try_end_17} :catchall_1b

    .line 60
    monitor-exit p0

    const-wide/16 v0, -0x1

    return-wide v0

    .line 52
    :catchall_1b
    move-exception v0

    monitor-exit p0

    throw v0
.end method
