.class final Lcom/novagrab/dl/AudioFast$Buf;
.super Ljava/lang/Object;
.source "AudioFast.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/novagrab/dl/AudioFast;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Buf"
.end annotation


# instance fields
.field final b:[B

.field final frame:[B

.field len:I

.field final r:Ljava/io/RandomAccessFile;

.field start:J


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    const/high16 v0, 0x100000

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->b:[B

    .line 318
    const/high16 v0, 0x10000

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->frame:[B

    .line 319
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->start:J

    .line 323
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p1, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->r:Ljava/io/RandomAccessFile;

    .line 324
    return-void
.end method


# virtual methods
.method at(JI)I
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 328
    iget-wide v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->start:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1a

    cmp-long v2, p1, v0

    if-ltz v2, :cond_1a

    sub-long v2, p1, v0

    int-to-long v4, p3

    add-long/2addr v2, v4

    iget v4, p0, Lcom/novagrab/dl/AudioFast$Buf;->len:I

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-gtz v2, :cond_1a

    .line 329
    sub-long/2addr p1, v0

    long-to-int p1, p1

    return p1

    .line 331
    :cond_1a
    iget-object v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->r:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 332
    iget-object v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->r:Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/novagrab/dl/AudioFast$Buf;->b:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v0

    iput v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->len:I

    .line 333
    if-gez v0, :cond_2f

    .line 334
    iput v3, p0, Lcom/novagrab/dl/AudioFast$Buf;->len:I

    .line 336
    :cond_2f
    iput-wide p1, p0, Lcom/novagrab/dl/AudioFast$Buf;->start:J

    .line 337
    iget v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->len:I

    if-lt v0, p3, :cond_36

    .line 338
    return v3

    .line 340
    :cond_36
    iget-object v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->r:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 341
    iget-object p1, p0, Lcom/novagrab/dl/AudioFast$Buf;->r:Ljava/io/RandomAccessFile;

    iget-object p2, p0, Lcom/novagrab/dl/AudioFast$Buf;->frame:[B

    invoke-virtual {p1, p2, v3, p3}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 342
    const/4 p1, -0x1

    return p1
.end method

.method close()V
    .registers 2

    .line 347
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/dl/AudioFast$Buf;->r:Ljava/io/RandomAccessFile;

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_0 .. :try_end_5} :catchall_6

    .line 349
    goto :goto_7

    .line 348
    :catchall_6
    move-exception v0

    .line 350
    :goto_7
    return-void
.end method
