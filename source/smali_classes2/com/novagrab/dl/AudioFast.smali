.class public final Lcom/novagrab/dl/AudioFast;
.super Ljava/lang/Object;
.source "AudioFast.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/dl/AudioFast$Buf;
    }
.end annotation


# static fields
.field private static final BLOCK:I = 0x100000

.field private static final MAX_FRAME:I = 0x10000

.field private static final SAMPLE_RATES:[I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 24
    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lcom/novagrab/dl/AudioFast;->SAMPLE_RATES:[I

    return-void

    :array_a
    .array-data 4
        0x17700
        0x15888
        0xfa00
        0xbb80
        0xac44
        0x7d00
        0x5dc0
        0x5622
        0x3e80
        0x2ee0
        0x2b11
        0x1f40
        0x1cb6
    .end array-data
.end method

.method private constructor <init>()V
    .registers 1

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    return-void
.end method

.method public static adts(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 34
    if-eqz p2, :cond_6e

    iget v0, p2, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    if-lez v0, :cond_6e

    .line 37
    iget v0, p2, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    .line 38
    iget v1, p2, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    invoke-static {v1}, Lcom/novagrab/dl/AudioFast;->rateIndex(I)I

    move-result v1

    .line 39
    iget v2, p2, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    .line 40
    nop

    .line 41
    nop

    .line 43
    const/4 v3, 0x0

    :try_start_13
    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 p1, 0x100000

    invoke-direct {v4, v5, p1}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_1f
    .catchall {:try_start_13 .. :try_end_1f} :catchall_65

    .line 44
    :try_start_1f
    new-instance p1, Lcom/novagrab/dl/AudioFast$Buf;

    invoke-direct {p1, p0}, Lcom/novagrab/dl/AudioFast$Buf;-><init>(Ljava/io/File;)V
    :try_end_24
    .catchall {:try_start_1f .. :try_end_24} :catchall_61

    .line 45
    const/4 p0, 0x0

    move v3, p0

    :goto_26
    # 百分比变化时才推一次
    invoke-static {v3, v0}, Lcom/novagrab/dl/AudioFast;->adtsTick(II)V

    if-ge v3, v0, :cond_54

    .line 46
    :try_start_28
    iget-object v5, p2, Lcom/novagrab/dl/AudioFmt$Frag;->size:[I

    aget v5, v5, v3

    .line 47
    if-lez v5, :cond_51

    const/high16 v6, 0x10000

    if-le v5, v6, :cond_33

    .line 48
    goto :goto_51

    .line 50
    :cond_33
    iget-object v6, p2, Lcom/novagrab/dl/AudioFmt$Frag;->off:[J

    aget-wide v6, v6, v3

    invoke-virtual {p1, v6, v7, v5}, Lcom/novagrab/dl/AudioFast$Buf;->at(JI)I

    move-result v6

    .line 51
    add-int/lit8 v7, v5, 0x7

    invoke-static {v1, v2, v7}, Lcom/novagrab/dl/AudioFast;->adtsHeader(III)[B

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/io/OutputStream;->write([B)V

    .line 52
    if-ltz v6, :cond_4c

    .line 53
    iget-object v7, p1, Lcom/novagrab/dl/AudioFast$Buf;->b:[B

    invoke-virtual {v4, v7, v6, v5}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_51

    .line 55
    :cond_4c
    iget-object v6, p1, Lcom/novagrab/dl/AudioFast$Buf;->frame:[B

    invoke-virtual {v4, v6, p0, v5}, Ljava/io/OutputStream;->write([BII)V

    .line 45
    :cond_51
    :goto_51
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 58
    :cond_54
    invoke-virtual {v4}, Ljava/io/OutputStream;->flush()V
    :try_end_57
    .catchall {:try_start_28 .. :try_end_57} :catchall_5f

    .line 60
    invoke-static {v4}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 61
    invoke-static {p1}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 62
    nop

    .line 63
    return-void

    .line 60
    :catchall_5f
    move-exception p0

    goto :goto_63

    :catchall_61
    move-exception p0

    move-object p1, v3

    :goto_63
    move-object v3, v4

    goto :goto_67

    :catchall_65
    move-exception p0

    move-object p1, v3

    :goto_67
    invoke-static {v3}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 61
    invoke-static {p1}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 62
    throw p0

    .line 35
    :cond_6e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u6ca1\u627e\u5230\u97f3\u9891\u5e27"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static adtsHeader(III)[B
    .registers 9

    .line 235
    const/4 v0, 0x2

    const/4 v1, 0x6

    if-le p1, v1, :cond_5

    .line 236
    move p1, v0

    .line 238
    :cond_5
    const/4 v2, 0x7

    new-array v3, v2, [B

    .line 239
    const/4 v4, 0x0

    const/4 v5, -0x1

    aput-byte v5, v3, v4

    .line 240
    const/16 v4, -0xf

    const/4 v5, 0x1

    aput-byte v4, v3, v5

    .line 241
    and-int/lit8 p0, p0, 0xf

    shl-int/2addr p0, v0

    or-int/lit8 p0, p0, 0x40

    shr-int/lit8 v4, p1, 0x2

    and-int/2addr v4, v5

    or-int/2addr p0, v4

    int-to-byte p0, p0

    aput-byte p0, v3, v0

    .line 242
    const/4 p0, 0x3

    and-int/2addr p1, p0

    shl-int/2addr p1, v1

    shr-int/lit8 v0, p2, 0xb

    and-int/2addr v0, p0

    or-int/2addr p1, v0

    int-to-byte p1, p1

    aput-byte p1, v3, p0

    .line 243
    shr-int/lit8 p0, p2, 0x3

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 p1, 0x4

    aput-byte p0, v3, p1

    .line 244
    and-int/lit8 p0, p2, 0x7

    const/4 p1, 0x5

    shl-int/2addr p0, p1

    or-int/lit8 p0, p0, 0x1f

    int-to-byte p0, p0

    aput-byte p0, v3, p1

    .line 245
    const/4 p0, -0x4

    aput-byte p0, v3, v1

    .line 246
    return-object v3
.end method

.method private static close(Ljava/lang/Object;)V
    .registers 2

    .line 301
    if-nez p0, :cond_3

    .line 302
    return-void

    .line 305
    :cond_3
    :try_start_3
    instance-of v0, p0, Ljava/io/OutputStream;

    if-eqz v0, :cond_d

    .line 306
    check-cast p0, Ljava/io/OutputStream;

    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    goto :goto_16

    .line 307
    :cond_d
    instance-of v0, p0, Lcom/novagrab/dl/AudioFast$Buf;

    if-eqz v0, :cond_16

    .line 308
    check-cast p0, Lcom/novagrab/dl/AudioFast$Buf;

    invoke-virtual {p0}, Lcom/novagrab/dl/AudioFast$Buf;->close()V
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_17

    .line 311
    :cond_16
    :goto_16
    goto :goto_18

    .line 310
    :catchall_17
    move-exception p0

    .line 312
    :goto_18
    return-void
.end method

.method private static drain(Landroid/media/MediaCodec;Ljava/io/OutputStream;Landroid/media/MediaCodec$BufferInfo;[I)J
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 195
    const-string v0, "channel-count"

    const-string v1, "sample-rate"

    .line 196
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v6, v2

    move v5, v4

    :goto_9
    const/16 v8, 0x40

    if-ge v5, v8, :cond_73

    .line 197
    invoke-virtual {p0, p2, v2, v3}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v8

    .line 198
    const/4 v9, -0x1

    if-ne v8, v9, :cond_15

    .line 199
    goto :goto_73

    .line 201
    :cond_15
    const/4 v9, -0x2

    if-ne v8, v9, :cond_38

    .line 202
    invoke-virtual {p0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v8

    .line 204
    :try_start_1c
    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_28

    .line 205
    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    aput v9, p3, v4

    .line 207
    :cond_28
    invoke-virtual {v8, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_35

    .line 208
    invoke-virtual {v8, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x1

    aput v8, p3, v9
    :try_end_35
    .catchall {:try_start_1c .. :try_end_35} :catchall_36

    .line 211
    :cond_35
    goto :goto_70

    .line 210
    :catchall_36
    move-exception v8

    .line 212
    goto :goto_70

    .line 214
    :cond_38
    if-gez v8, :cond_3b

    .line 215
    goto :goto_70

    .line 217
    :cond_3b
    invoke-virtual {p0, v8}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 218
    if-eqz v9, :cond_66

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v10, :cond_66

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v10, v10, 0x2

    if-nez v10, :cond_66

    .line 219
    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 220
    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v11, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v10, v11

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 221
    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v10, v10, [B

    .line 222
    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 223
    invoke-virtual {p1, v10}, Ljava/io/OutputStream;->write([B)V

    .line 224
    iget v9, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    int-to-long v9, v9

    add-long/2addr v6, v9

    .line 226
    :cond_66
    invoke-virtual {p0, v8, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 227
    iget v8, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v8, v8, 0x4

    if-eqz v8, :cond_70

    .line 228
    goto :goto_73

    .line 196
    :cond_70
    :goto_70
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 231
    :cond_73
    :goto_73
    return-wide v6
.end method

.field private static volatile t0:J

.field private static lastN:I

.field private static lastPct:I

.method public static resetClock()V
    .registers 2

    # 每次转换前清零：进度时钟、上次百分比
    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/novagrab/dl/AudioFast;->t0:J

    const/4 v0, -0x1

    sput v0, Lcom/novagrab/dl/AudioFast;->lastN:I

    sput v0, Lcom/novagrab/dl/AudioFast;->lastPct:I

    return-void
.end method

.method private static adtsTick(II)V
    .registers 6

    if-lez p1, :done

    mul-int/lit8 v0, p0, 0x64

    div-int v0, v0, p1

    sget v1, Lcom/novagrab/dl/AudioFast;->lastPct:I

    if-eq v1, v0, :done

    sput v0, Lcom/novagrab/dl/AudioFast;->lastPct:I

    invoke-static {v0}, Lcom/novagrab/dl/Downloader;->pushFmtPct(I)V

    :done
    return-void
.end method

.method private static wavTick(II)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    # p0 = 已处理的帧，p1 = 总帧数
    # 帧号变了就刷新计时；2 分钟没有一帧进展就认为卡死，抛错回退 .m4a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sget v2, Lcom/novagrab/dl/AudioFast;->lastN:I

    if-eq v2, p0, :tick_same

    sput p0, Lcom/novagrab/dl/AudioFast;->lastN:I

    sput-wide v0, Lcom/novagrab/dl/AudioFast;->t0:J

    goto :tick_pct

    :tick_same
    sget-wide v2, Lcom/novagrab/dl/AudioFast;->t0:J

    sub-long v4, v0, v2

    const-wide/32 v2, 0x1d4c0

    cmp-long v6, v4, v2

    if-lez v6, :tick_pct

    invoke-static {}, Lcom/novagrab/dl/AudioFast;->timeUp()V

    :tick_pct
    if-lez p1, :tick_done

    mul-int/lit8 v5, p0, 0x64

    div-int v5, v5, p1

    sget v2, Lcom/novagrab/dl/AudioFast;->lastPct:I

    if-eq v2, v5, :tick_done

    sput v5, Lcom/novagrab/dl/AudioFast;->lastPct:I

    invoke-static {v5}, Lcom/novagrab/dl/Downloader;->pushFmtPct(I)V

    :tick_done
    return-void
.end method

.method private static timeUp()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u8f6c\u6362\u8d85\u65f6"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static put16([BII)V
    .registers 4

    .line 289
    shr-int/lit8 v0, p2, 0x8

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 290
    add-int/lit8 p1, p1, 0x1

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 291
    return-void
.end method

.method private static put32([BIJ)V
    .registers 7

    .line 294
    const/16 v0, 0x18

    shr-long v0, p2, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 295
    add-int/lit8 v0, p1, 0x1

    const/16 v1, 0x10

    shr-long v1, p2, v1

    long-to-int v1, v1

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 296
    add-int/lit8 v0, p1, 0x2

    const/16 v1, 0x8

    shr-long v1, p2, v1

    long-to-int v1, v1

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 297
    add-int/lit8 p1, p1, 0x3

    long-to-int p2, p2

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 298
    return-void
.end method

.method private static rateIndex(I)I
    .registers 4

    .line 250
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/novagrab/dl/AudioFast;->SAMPLE_RATES:[I

    array-length v2, v1

    if-ge v0, v2, :cond_e

    .line 251
    aget v1, v1, v0

    if-ne v1, p0, :cond_b

    .line 252
    return v0

    .line 250
    :cond_b
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 255
    :cond_e
    const/4 p0, 0x4

    return p0
.end method

.method public static wav(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 67
    move-object/from16 v1, p1

    move-object/from16 v0, p2

    const-string v2, "audio/mp4a-latm"

    if-eqz v0, :cond_1de

    iget v3, v0, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    if-lez v3, :cond_1de

    .line 70
    iget v3, v0, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    .line 71
    nop

    .line 72
    nop

    .line 73
    nop

    .line 75
    const/4 v4, 0x0

    :try_start_12
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 76
    const/16 v6, 0x2c

    new-array v6, v6, [B

    invoke-virtual {v5, v6}, Ljava/io/FileOutputStream;->write([B)V

    .line 77
    new-instance v6, Ljava/io/BufferedOutputStream;

    const/high16 v7, 0x100000

    invoke-direct {v6, v5, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V
    :try_end_25
    .catchall {:try_start_12 .. :try_end_25} :catchall_1c6

    .line 79
    :try_start_25
    iget v5, v0, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    iget v7, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    invoke-static {v2, v5, v7}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v5

    .line 80
    iget v7, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I
    :try_end_2f
    .catchall {:try_start_25 .. :try_end_2f} :catchall_1c2

    if-lez v7, :cond_3e

    .line 81
    :try_start_31
    const-string v7, "channel-count"

    iget v8, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    invoke-virtual {v5, v7, v8}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V
    :try_end_38
    .catchall {:try_start_31 .. :try_end_38} :catchall_39

    goto :goto_3e

    .line 178
    :catchall_39
    move-exception v0

    move-object v1, v0

    move-object v8, v4

    goto/16 :goto_1cb

    .line 83
    :cond_3e
    :goto_3e
    :try_start_3e
    iget-object v7, v0, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B
    :try_end_40
    .catchall {:try_start_3e .. :try_end_40} :catchall_1c2

    .line 84
    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v7, :cond_48

    :try_start_45
    array-length v11, v7
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_39

    if-ge v11, v8, :cond_64

    .line 85
    :cond_48
    :try_start_48
    iget v7, v0, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    invoke-static {v7}, Lcom/novagrab/dl/AudioFast;->rateIndex(I)I

    move-result v7

    shl-int/lit8 v7, v7, 0x7

    or-int/lit16 v7, v7, 0x1000

    iget v11, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    and-int/lit8 v11, v11, 0xf

    shl-int/lit8 v11, v11, 0x3

    or-int/2addr v7, v11

    .line 86
    new-array v11, v8, [B

    shr-int/lit8 v12, v7, 0x8

    int-to-byte v12, v12

    aput-byte v12, v11, v10

    int-to-byte v7, v7

    aput-byte v7, v11, v9

    move-object v7, v11

    .line 88
    :cond_64
    const-string v11, "csd-0"

    invoke-static {v7}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v7

    invoke-virtual {v5, v11, v7}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 89
    new-array v7, v8, [I

    iget v8, v0, Lcom/novagrab/dl/AudioFmt$Frag;->boxSr:I

    aput v8, v7, v10

    iget v8, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    aput v8, v7, v9

    .line 90
    invoke-static {v2}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v2
    :try_end_7b
    .catchall {:try_start_48 .. :try_end_7b} :catchall_1c2

    .line 91
    :try_start_7b
    invoke-virtual {v2, v5, v4, v4, v10}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 92
    invoke-virtual {v2}, Landroid/media/MediaCodec;->start()V

    .line 94
    new-instance v5, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v5}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 95
    new-instance v8, Lcom/novagrab/dl/AudioFast$Buf;

    move-object/from16 v11, p0

    invoke-direct {v8, v11}, Lcom/novagrab/dl/AudioFast$Buf;-><init>(Ljava/io/File;)V
    :try_end_8d
    .catchall {:try_start_7b .. :try_end_8d} :catchall_1bd

    .line 96
    nop

    .line 97
    nop

    .line 98
    nop

    .line 99
    move v13, v10

    const-wide/16 v18, 0x0

    const-wide/16 v20, 0x0

    :goto_95
    # 每帧报一次进度（内部每 32 帧才真的推），顺带查超时
    invoke-static {v13, v3}, Lcom/novagrab/dl/AudioFast;->wavTick(II)V

    if-gt v13, v3, :cond_13f

    .line 100
    if-lt v13, v3, :cond_9b

    move v11, v9

    goto :goto_9c

    :cond_9b
    move v11, v10

    .line 101
    :goto_9c
    if-nez v11, :cond_11e

    .line 102
    :try_start_9e
    iget-object v11, v0, Lcom/novagrab/dl/AudioFmt$Frag;->size:[I

    aget v12, v11, v13

    .line 103
    if-lez v12, :cond_11b

    const/high16 v11, 0x10000

    if-le v12, v11, :cond_ac

    .line 104
    move/from16 v23, v13

    goto/16 :goto_138

    .line 106
    :cond_ac
    iget-object v11, v0, Lcom/novagrab/dl/AudioFmt$Frag;->off:[J

    aget-wide v14, v11, v13

    invoke-virtual {v8, v14, v15, v12}, Lcom/novagrab/dl/AudioFast$Buf;->at(JI)I

    move-result v11

    .line 107
    nop

    .line 108
    const/4 v14, -0x1

    move v15, v10

    :goto_b7
    const/16 v4, 0x1f4

    if-ge v15, v4, :cond_d0

    .line 109
    const-wide/16 v9, 0x1388

    invoke-virtual {v2, v9, v10}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v14

    .line 110
    if-ltz v14, :cond_c4

    .line 111
    goto :goto_d0

    .line 113
    :cond_c4
    invoke-static {v2, v6, v5, v7}, Lcom/novagrab/dl/AudioFast;->drain(Landroid/media/MediaCodec;Ljava/io/OutputStream;Landroid/media/MediaCodec$BufferInfo;[I)J

    move-result-wide v9

    add-long v20, v20, v9

    .line 108
    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    goto :goto_b7

    .line 115
    :cond_d0
    :goto_d0
    if-ltz v14, :cond_118

    .line 116
    invoke-virtual {v2, v14}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 117
    if-nez v9, :cond_ea

    .line 118
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v22, 0x0

    move-object v11, v2

    move v12, v14

    move/from16 v23, v13

    move v13, v9

    move v14, v10

    move-wide/from16 v15, v18

    move/from16 v17, v22

    invoke-virtual/range {v11 .. v17}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto :goto_11a

    .line 120
    :cond_ea
    move/from16 v23, v13

    invoke-virtual {v9}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 121
    if-ltz v11, :cond_f7

    .line 122
    iget-object v10, v8, Lcom/novagrab/dl/AudioFast$Buf;->b:[B

    invoke-virtual {v9, v10, v11, v12}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    goto :goto_fd

    .line 124
    :cond_f7
    iget-object v10, v8, Lcom/novagrab/dl/AudioFast$Buf;->frame:[B

    const/4 v11, 0x0

    invoke-virtual {v9, v10, v11, v12}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 126
    :goto_fd
    const/4 v13, 0x0

    const/16 v17, 0x0

    move-object v11, v2

    move v9, v12

    move v12, v14

    move v14, v9

    move-wide/from16 v15, v18

    invoke-virtual/range {v11 .. v17}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 127
    iget v9, v0, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    const/4 v4, 0x1

    invoke-static {v4, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-long v9, v9

    const-wide/32 v11, 0x3d090000

    div-long/2addr v11, v9

    add-long v18, v18, v11

    goto :goto_11a

    .line 115
    :cond_118
    move/from16 v23, v13

    .line 130
    :goto_11a
    goto :goto_132

    .line 103
    :cond_11b
    move/from16 v23, v13

    goto :goto_138

    .line 131
    :cond_11e
    move/from16 v23, v13

    const-wide/16 v9, 0x4e20

    invoke-virtual {v2, v9, v10}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v12

    .line 132
    if-ltz v12, :cond_132

    .line 133
    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x4

    move-object v11, v2

    move-wide/from16 v15, v18

    invoke-virtual/range {v11 .. v17}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 136
    :cond_132
    :goto_132
    invoke-static {v2, v6, v5, v7}, Lcom/novagrab/dl/AudioFast;->drain(Landroid/media/MediaCodec;Ljava/io/OutputStream;Landroid/media/MediaCodec$BufferInfo;[I)J

    move-result-wide v9

    add-long v20, v20, v9

    .line 99
    :goto_138
    add-int/lit8 v13, v23, 0x1

    const/4 v4, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    goto/16 :goto_95

    .line 140
    :cond_13f
    nop

    .line 141
    move-wide/from16 v9, v20

    const/4 v0, 0x0

    const/4 v11, 0x0

    :goto_144
    const/16 v3, 0x1f40

    if-ge v11, v3, :cond_167

    const/16 v3, 0x190

    if-ge v0, v3, :cond_167

    .line 142
    invoke-static {v2, v6, v5, v7}, Lcom/novagrab/dl/AudioFast;->drain(Landroid/media/MediaCodec;Ljava/io/OutputStream;Landroid/media/MediaCodec$BufferInfo;[I)J

    move-result-wide v12
    :try_end_150
    .catchall {:try_start_9e .. :try_end_150} :catchall_1b1

    .line 143
    add-long/2addr v9, v12

    .line 144
    const-wide/16 v14, 0x0

    cmp-long v3, v12, v14

    if-nez v3, :cond_15b

    .line 145
    add-int/lit8 v0, v0, 0x1

    move v3, v0

    goto :goto_15c

    .line 147
    :cond_15b
    const/4 v3, 0x0

    .line 150
    :goto_15c
    const-wide/16 v12, 0x5

    :try_start_15e
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_161
    .catch Ljava/lang/InterruptedException; {:try_start_15e .. :try_end_161} :catch_162
    .catchall {:try_start_15e .. :try_end_161} :catchall_1b1

    .line 152
    goto :goto_163

    .line 151
    :catch_162
    move-exception v0

    .line 141
    :goto_163
    add-int/lit8 v11, v11, 0x1

    move v0, v3

    goto :goto_144

    :cond_167
    const-wide/16 v14, 0x0

    .line 154
    cmp-long v0, v9, v14

    if-lez v0, :cond_1b5

    .line 157
    :try_start_16d
    invoke-virtual {v6}, Ljava/io/OutputStream;->flush()V

    .line 158
    invoke-static {v6}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V
    :try_end_173
    .catchall {:try_start_16d .. :try_end_173} :catchall_1b1

    .line 159
    nop

    .line 161
    :try_start_174
    invoke-virtual {v2}, Landroid/media/MediaCodec;->stop()V
    :try_end_177
    .catchall {:try_start_174 .. :try_end_177} :catchall_178

    .line 163
    goto :goto_179

    .line 162
    :catchall_178
    move-exception v0

    .line 165
    :goto_179
    :try_start_179
    invoke-virtual {v2}, Landroid/media/MediaCodec;->release()V
    :try_end_17c
    .catchall {:try_start_179 .. :try_end_17c} :catchall_17d

    .line 167
    goto :goto_17e

    .line 166
    :catchall_17d
    move-exception v0

    .line 168
    :goto_17e
    nop

    .line 170
    :try_start_17f
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {v2, v1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_186
    .catchall {:try_start_17f .. :try_end_186} :catchall_1ac

    .line 172
    :try_start_186
    invoke-virtual {v2, v14, v15}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 173
    const/4 v1, 0x0

    aget v0, v7, v1

    const/4 v1, 0x1

    aget v1, v7, v1

    invoke-static {v9, v10, v0, v1}, Lcom/novagrab/dl/AudioFast;->wavHeader(JII)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_196
    .catchall {:try_start_186 .. :try_end_196} :catchall_1a4

    .line 175
    :try_start_196
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_199
    .catchall {:try_start_196 .. :try_end_199} :catchall_1ac

    .line 176
    nop

    .line 178
    nop

    .line 188
    const/4 v1, 0x0

    invoke-static {v1}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 189
    invoke-static {v8}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 190
    nop

    .line 191
    return-void

    .line 175
    :catchall_1a4
    move-exception v0

    const/4 v1, 0x0

    :try_start_1a6
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V

    .line 176
    throw v0
    :try_end_1aa
    .catchall {:try_start_1a6 .. :try_end_1aa} :catchall_1aa

    .line 178
    :catchall_1aa
    move-exception v0

    goto :goto_1ae

    :catchall_1ac
    move-exception v0

    const/4 v1, 0x0

    :goto_1ae
    move-object v4, v1

    move-object v6, v4

    goto :goto_1ca

    :catchall_1b1
    move-exception v0

    move-object v1, v0

    move-object v4, v2

    goto :goto_1cb

    .line 155
    :cond_1b5
    :try_start_1b5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u89e3\u7801\u6ca1\u6709\u4ea7\u51fa PCM"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1bd
    .catchall {:try_start_1b5 .. :try_end_1bd} :catchall_1b1

    .line 178
    :catchall_1bd
    move-exception v0

    move-object v1, v4

    move-object v8, v1

    move-object v4, v2

    goto :goto_1ca

    :catchall_1c2
    move-exception v0

    move-object v1, v4

    move-object v8, v4

    goto :goto_1ca

    :catchall_1c6
    move-exception v0

    move-object v1, v4

    move-object v6, v4

    move-object v8, v6

    :goto_1ca
    move-object v1, v0

    :goto_1cb
    if-eqz v4, :cond_1d7

    .line 180
    :try_start_1cd
    invoke-virtual {v4}, Landroid/media/MediaCodec;->stop()V
    :try_end_1d0
    .catchall {:try_start_1cd .. :try_end_1d0} :catchall_1d1

    .line 182
    goto :goto_1d2

    .line 181
    :catchall_1d1
    move-exception v0

    .line 184
    :goto_1d2
    :try_start_1d2
    invoke-virtual {v4}, Landroid/media/MediaCodec;->release()V
    :try_end_1d5
    .catchall {:try_start_1d2 .. :try_end_1d5} :catchall_1d6

    .line 186
    goto :goto_1d7

    .line 185
    :catchall_1d6
    move-exception v0

    .line 188
    :cond_1d7
    :goto_1d7
    invoke-static {v6}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 189
    invoke-static {v8}, Lcom/novagrab/dl/AudioFast;->close(Ljava/lang/Object;)V

    .line 190
    throw v1

    .line 68
    :cond_1de
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u6ca1\u627e\u5230\u97f3\u9891\u5e27"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static wavHeader(JII)[B
    .registers 14

    .line 259
    const/16 v0, 0x2c

    new-array v0, v0, [B

    .line 260
    const/4 v1, 0x0

    const/16 v2, 0x52

    aput-byte v2, v0, v1

    .line 261
    const/16 v1, 0x49

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    .line 262
    const/4 v1, 0x2

    const/16 v3, 0x46

    aput-byte v3, v0, v1

    .line 263
    const/4 v4, 0x3

    aput-byte v3, v0, v4

    .line 264
    const-wide/16 v3, 0x24

    add-long/2addr v3, p0

    const/4 v5, 0x4

    invoke-static {v0, v5, v3, v4}, Lcom/novagrab/dl/AudioFast;->put32([BIJ)V

    .line 265
    const/16 v3, 0x8

    const/16 v4, 0x57

    aput-byte v4, v0, v3

    .line 266
    const/16 v3, 0x9

    const/16 v4, 0x41

    aput-byte v4, v0, v3

    .line 267
    const/16 v3, 0xa

    const/16 v4, 0x56

    aput-byte v4, v0, v3

    .line 268
    const/16 v3, 0xb

    const/16 v4, 0x45

    aput-byte v4, v0, v3

    .line 269
    const/16 v3, 0xc

    const/16 v4, 0x66

    aput-byte v4, v0, v3

    .line 270
    const/16 v3, 0xd

    const/16 v4, 0x6d

    aput-byte v4, v0, v3

    .line 271
    const/16 v3, 0xe

    const/16 v4, 0x74

    aput-byte v4, v0, v3

    .line 272
    const/16 v3, 0xf

    const/16 v5, 0x20

    aput-byte v5, v0, v3

    .line 273
    const-wide/16 v6, 0x10

    const/16 v3, 0x10

    invoke-static {v0, v3, v6, v7}, Lcom/novagrab/dl/AudioFast;->put32([BIJ)V

    .line 274
    const/16 v6, 0x14

    invoke-static {v0, v6, v2}, Lcom/novagrab/dl/AudioFast;->put16([BII)V

    .line 275
    const/16 v2, 0x16

    invoke-static {v0, v2, p3}, Lcom/novagrab/dl/AudioFast;->put16([BII)V

    .line 276
    int-to-long v6, p2

    const/16 p2, 0x18

    invoke-static {v0, p2, v6, v7}, Lcom/novagrab/dl/AudioFast;->put32([BIJ)V

    .line 277
    int-to-long v8, p3

    mul-long/2addr v6, v8

    const-wide/16 v8, 0x2

    mul-long/2addr v6, v8

    const/16 p2, 0x1c

    invoke-static {v0, p2, v6, v7}, Lcom/novagrab/dl/AudioFast;->put32([BIJ)V

    .line 278
    mul-int/2addr p3, v1

    invoke-static {v0, v5, p3}, Lcom/novagrab/dl/AudioFast;->put16([BII)V

    .line 279
    const/16 p2, 0x22

    invoke-static {v0, p2, v3}, Lcom/novagrab/dl/AudioFast;->put16([BII)V

    .line 280
    const/16 p2, 0x24

    const/16 p3, 0x64

    aput-byte p3, v0, p2

    .line 281
    const/16 p2, 0x25

    const/16 p3, 0x61

    aput-byte p3, v0, p2

    .line 282
    const/16 p2, 0x26

    aput-byte v4, v0, p2

    .line 283
    const/16 p2, 0x27

    aput-byte p3, v0, p2

    .line 284
    const/16 p2, 0x28

    invoke-static {v0, p2, p0, p1}, Lcom/novagrab/dl/AudioFast;->put32([BIJ)V

    .line 285
    return-object v0
.end method
