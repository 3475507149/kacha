.class public final Lcom/novagrab/dl/AudioFmt;
.super Ljava/lang/Object;
.source "AudioFmt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/dl/AudioFmt$Frag;
    }
.end annotation


# static fields
.field public static final KEYS:[Ljava/lang/String;

.field private static final PREF:Ljava/lang/String; = "kacha_audio"

.field private static final PREF_KEY:Ljava/lang/String; = "fmt"

.field private static final SEP:C = '\u0001'

.field private static key:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 26
    const-string v0, "aac"

    const-string v1, "wav"

    const-string v2, "m4a"

    const-string v3, "mp4"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/novagrab/dl/AudioFmt;->KEYS:[Ljava/lang/String;

    .line 32
    sput-object v2, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    return-void
.end method

.method private static adtsHeader(III)[B
    .registers 9

    .line 424
    const/4 v0, 0x7

    new-array v1, v0, [B

    .line 425
    const/4 v2, 0x2

    const/4 v3, 0x6

    if-le p1, v3, :cond_8

    move p1, v2

    .line 426
    :cond_8
    const/4 v4, 0x0

    const/4 v5, -0x1

    aput-byte v5, v1, v4

    .line 427
    const/16 v4, -0xf

    const/4 v5, 0x1

    aput-byte v4, v1, v5

    .line 428
    and-int/lit8 p0, p0, 0xf

    shl-int/2addr p0, v2

    or-int/lit8 p0, p0, 0x40

    shr-int/lit8 v4, p1, 0x2

    and-int/2addr v4, v5

    or-int/2addr p0, v4

    int-to-byte p0, p0

    aput-byte p0, v1, v2

    .line 429
    const/4 p0, 0x3

    and-int/2addr p1, p0

    shl-int/2addr p1, v3

    shr-int/lit8 v2, p2, 0xb

    and-int/2addr v2, p0

    or-int/2addr p1, v2

    int-to-byte p1, p1

    aput-byte p1, v1, p0

    .line 430
    shr-int/lit8 p0, p2, 0x3

    and-int/lit16 p0, p0, 0xff

    int-to-byte p0, p0

    const/4 p1, 0x4

    aput-byte p0, v1, p1

    .line 431
    and-int/lit8 p0, p2, 0x7

    const/4 p1, 0x5

    shl-int/2addr p0, p1

    or-int/lit8 p0, p0, 0x1f

    int-to-byte p0, p0

    aput-byte p0, v1, p1

    .line 432
    const/4 p0, -0x4

    aput-byte p0, v1, v3

    .line 433
    return-object v1
.end method

.method private static afterDescHead([BII[I)I
    .registers 10

    .line 625
    nop

    .line 626
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 627
    :goto_4
    add-int v3, p1, v1

    const/4 v4, 0x4

    if-ge v3, p2, :cond_1c

    if-ge v1, v4, :cond_1c

    .line 628
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    .line 629
    add-int/lit8 v1, v1, 0x1

    .line 630
    shl-int/lit8 v2, v2, 0x7

    and-int/lit8 v5, v3, 0x7f

    or-int/2addr v2, v5

    .line 631
    and-int/lit16 v3, v3, 0x80

    if-nez v3, :cond_1b

    goto :goto_1c

    .line 632
    :cond_1b
    goto :goto_4

    .line 633
    :cond_1c
    :goto_1c
    if-eqz v1, :cond_2d

    if-lt v1, v4, :cond_29

    add-int/lit8 p2, p1, 0x3

    aget-byte p0, p0, p2

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_29

    goto :goto_2d

    .line 634
    :cond_29
    aput v2, p3, v0

    .line 635
    add-int/2addr p1, v1

    return p1

    .line 633
    :cond_2d
    :goto_2d
    const/4 p0, -0x1

    return p0
.end method

.method private static ascFromEntry([BII)[B
    .registers 10

    .line 584
    nop

    .line 585
    :goto_1
    add-int/lit8 v0, p1, 0x8

    if-gt v0, p2, :cond_30

    .line 586
    invoke-static {p0, p1}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v0

    .line 587
    add-int/lit8 v2, p1, 0x4

    invoke-static {p0, v2}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v2

    .line 588
    const-wide/16 v3, 0x8

    cmp-long v3, v0, v3

    if-ltz v3, :cond_30

    int-to-long v3, p1

    add-long/2addr v3, v0

    int-to-long v5, p2

    cmp-long v5, v3, v5

    if-lez v5, :cond_1d

    goto :goto_30

    .line 589
    :cond_1d
    const-string v5, "esds"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 590
    add-int/lit8 p1, p1, 0xc

    long-to-int p2, v3

    invoke-static {p0, p1, p2}, Lcom/novagrab/dl/AudioFmt;->ascFromEsds([BII)[B

    move-result-object p0

    return-object p0

    .line 592
    :cond_2d
    long-to-int v0, v0

    add-int/2addr p1, v0

    .line 593
    goto :goto_1

    .line 594
    :cond_30
    :goto_30
    const/4 p0, 0x0

    return-object p0
.end method

.method private static ascFromEsds([BII)[B
    .registers 8

    .line 598
    add-int/lit8 v0, p1, 0x2

    const/4 v1, 0x0

    if-gt v0, p2, :cond_78

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    const/4 v2, 0x3

    if-eq v0, v2, :cond_e

    goto/16 :goto_78

    .line 599
    :cond_e
    const/4 v0, 0x1

    new-array v2, v0, [I

    .line 600
    add-int/2addr p1, v0

    invoke-static {p0, p1, p2, v2}, Lcom/novagrab/dl/AudioFmt;->afterDescHead([BII[I)I

    move-result p1

    .line 601
    if-gez p1, :cond_19

    return-object v1

    .line 602
    :cond_19
    add-int/lit8 p1, p1, 0x2

    .line 603
    if-lt p1, p2, :cond_1e

    return-object v1

    .line 604
    :cond_1e
    aget-byte v3, p0, p1

    and-int/lit16 v3, v3, 0xff

    .line 605
    add-int/2addr p1, v0

    .line 606
    and-int/lit16 v4, v3, 0x80

    if-eqz v4, :cond_29

    add-int/lit8 p1, p1, 0x2

    .line 607
    :cond_29
    and-int/lit8 v4, v3, 0x40

    if-eqz v4, :cond_36

    .line 608
    if-lt p1, p2, :cond_30

    return-object v1

    .line 609
    :cond_30
    aget-byte v4, p0, p1

    and-int/lit16 v4, v4, 0xff

    add-int/2addr v4, v0

    add-int/2addr p1, v4

    .line 611
    :cond_36
    and-int/lit8 v3, v3, 0x20

    if-eqz v3, :cond_3c

    add-int/lit8 p1, p1, 0x2

    .line 612
    :cond_3c
    add-int/lit8 v3, p1, 0x2

    if-gt v3, p2, :cond_77

    aget-byte v3, p0, p1

    and-int/lit16 v3, v3, 0xff

    const/4 v4, 0x4

    if-eq v3, v4, :cond_48

    goto :goto_77

    .line 613
    :cond_48
    add-int/2addr p1, v0

    invoke-static {p0, p1, p2, v2}, Lcom/novagrab/dl/AudioFmt;->afterDescHead([BII[I)I

    move-result p1

    .line 614
    if-gez p1, :cond_50

    return-object v1

    .line 615
    :cond_50
    add-int/lit8 p1, p1, 0xd

    .line 616
    add-int/lit8 v3, p1, 0x2

    if-gt v3, p2, :cond_76

    aget-byte v3, p0, p1

    and-int/lit16 v3, v3, 0xff

    const/4 v4, 0x5

    if-eq v3, v4, :cond_5e

    goto :goto_76

    .line 617
    :cond_5e
    add-int/2addr p1, v0

    invoke-static {p0, p1, p2, v2}, Lcom/novagrab/dl/AudioFmt;->afterDescHead([BII[I)I

    move-result p1

    .line 618
    if-ltz p1, :cond_75

    const/4 v0, 0x0

    aget v2, v2, v0

    if-lez v2, :cond_75

    add-int v3, p1, v2

    if-le v3, p2, :cond_6f

    goto :goto_75

    .line 619
    :cond_6f
    new-array p2, v2, [B

    .line 620
    invoke-static {p0, p1, p2, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 621
    return-object p2

    .line 618
    :cond_75
    :goto_75
    return-object v1

    .line 616
    :cond_76
    :goto_76
    return-object v1

    .line 612
    :cond_77
    :goto_77
    return-object v1

    .line 598
    :cond_78
    :goto_78
    return-object v1
.end method

.method private static convert(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "convert enter"

    invoke-static {v0}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    .line 144
    const-string v0, "m4a"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a0

    const-string v0, "mp4"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto/16 :goto_a0

    .line 145
    :cond_12
    invoke-static {p0}, Lcom/novagrab/dl/AudioFmt;->parse(Ljava/io/File;)Lcom/novagrab/dl/AudioFmt$Frag;

    move-result-object v0

    const-string v2, "parse ok"

    invoke-static {v2}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    .line 146
    if-eqz v0, :cond_98

    iget v1, v0, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    if-lez v1, :cond_98

    .line 147
    const-string v1, "mp4a"

    iget-object v2, v0, Lcom/novagrab/dl/AudioFmt$Frag;->fourcc:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_90

    .line 148
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 149
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_5f

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_57

    goto :goto_5f

    :cond_57
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u4e34\u65f6\u6587\u4ef6\u5199\u4e0d\u8fdb\u53bb"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 150
    :cond_5f
    :goto_5f
    const-string v2, "aac"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 151
    invoke-static {p0, v1, v0}, Lcom/novagrab/dl/AudioFmt;->writeAdts(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V

    goto :goto_76

    .line 152
    :cond_6b
    const-string v2, "wav"

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8f

    .line 153
    invoke-static {p0, v1, v0}, Lcom/novagrab/dl/AudioFmt;->writeWav(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V

    .line 157
    :goto_76
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_87

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide p0

    const-wide/16 v2, 0x2c

    cmp-long p0, p0, v2

    if-lez p0, :cond_87

    .line 158
    return-object v1

    .line 157
    :cond_87
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u8f6c\u51fa\u6765\u662f\u7a7a\u7684"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 155
    :cond_8f
    return-object p0

    .line 147
    :cond_90
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u8fd9\u6761\u97f3\u8f68\u4e0d\u662f AAC"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 146
    :cond_98
    new-instance p0, Ljava/io/IOException;

    const-string p1, "\u6ca1\u627e\u5230\u97f3\u9891\u5e27"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 144
    :cond_a0
    :goto_a0
    return-object p0
.end method

.method public static downloadLabel()Ljava/lang/String;
    .registers 2

    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u4e0b\u8f7d ."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static drain(Landroid/media/MediaCodec;Ljava/io/RandomAccessFile;Landroid/media/MediaCodec$BufferInfo;[I)J
    .registers 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 522
    const-string v0, "channel-count"

    const-string v1, "sample-rate"

    .line 523
    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move-wide v6, v2

    move v5, v4

    :goto_9
    const/16 v8, 0x40

    if-ge v5, v8, :cond_71

    .line 524
    invoke-virtual {p0, p2, v2, v3}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    move-result v8

    .line 525
    const/4 v9, -0x1

    if-ne v8, v9, :cond_15

    goto :goto_71

    .line 526
    :cond_15
    const/4 v9, -0x2

    if-ne v8, v9, :cond_38

    .line 528
    :try_start_18
    invoke-virtual {p0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    move-result-object v8

    .line 529
    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_28

    invoke-virtual {v8, v1}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v9

    aput v9, p3, v4

    .line 530
    :cond_28
    invoke-virtual {v8, v0}, Landroid/media/MediaFormat;->containsKey(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_35

    invoke-virtual {v8, v0}, Landroid/media/MediaFormat;->getInteger(Ljava/lang/String;)I

    move-result v8

    const/4 v9, 0x1

    aput v8, p3, v9
    :try_end_35
    .catchall {:try_start_18 .. :try_end_35} :catchall_36

    .line 532
    :cond_35
    goto :goto_6e

    .line 531
    :catchall_36
    move-exception v8

    .line 533
    goto :goto_6e

    .line 535
    :cond_38
    if-gez v8, :cond_3b

    goto :goto_6e

    .line 536
    :cond_3b
    invoke-virtual {p0, v8}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v9

    .line 537
    if-eqz v9, :cond_64

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    if-lez v10, :cond_64

    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v10, v10, 0x2

    if-nez v10, :cond_64

    .line 538
    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 539
    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->offset:I

    iget v11, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    add-int/2addr v10, v11

    invoke-virtual {v9, v10}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 540
    iget v10, p2, Landroid/media/MediaCodec$BufferInfo;->size:I

    new-array v11, v10, [B

    .line 541
    invoke-virtual {v9, v11}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 542
    invoke-virtual {p1, v11}, Ljava/io/RandomAccessFile;->write([B)V

    .line 543
    int-to-long v9, v10

    add-long/2addr v6, v9

    .line 545
    :cond_64
    invoke-virtual {p0, v8, v4}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 546
    iget v8, p2, Landroid/media/MediaCodec$BufferInfo;->flags:I

    and-int/lit8 v8, v8, 0x4

    if-eqz v8, :cond_6e

    goto :goto_71

    .line 523
    :cond_6e
    :goto_6e
    add-int/lit8 v5, v5, 0x1

    goto :goto_9

    .line 548
    :cond_71
    :goto_71
    return-wide v6
.end method

.method public static ext()Ljava/lang/String;
    .registers 1

    .line 61
    sget-object v0, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 4

    .line 40
    const-string v0, "m4a"

    if-nez p0, :cond_5

    return-void

    .line 42
    :cond_5
    :try_start_5
    const-string v1, "kacha_audio"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "fmt"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/dl/AudioFmt;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sput-object p0, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;
    :try_end_18
    .catchall {:try_start_5 .. :try_end_18} :catchall_19

    .line 45
    goto :goto_1c

    .line 43
    :catchall_19
    move-exception p0

    .line 44
    sput-object v0, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    .line 46
    :goto_1c
    return-void
.end method

.method public static key()Ljava/lang/String;
    .registers 1

    .line 57
    sget-object v0, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    return-object v0
.end method

.method public static mime(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 72
    const-string v0, "aac"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "audio/aac"

    return-object p0

    .line 73
    :cond_b
    const-string v0, "wav"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_16

    const-string p0, "audio/wav"

    return-object p0

    .line 74
    :cond_16
    const-string p0, "audio/mp4"

    return-object p0
.end method

.method private static norm(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 65
    const/4 v0, 0x0

    :goto_1
    sget-object v1, Lcom/novagrab/dl/AudioFmt;->KEYS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_14

    .line 66
    aget-object v2, v1, v0

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_11

    aget-object p0, v1, v0

    return-object p0

    .line 65
    :cond_11
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 68
    :cond_14
    const-string p0, "m4a"

    return-object p0
.end method

.method public static optionText(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 96
    const-string v0, "mp4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, ".mp4\u3000\u97f3\u9891\u88c5\u8fdb MP4 \u00b7 \u4e0d\u91cd\u7f16\u7801\uff0c\u526a\u8f91\u8f6f\u4ef6\u8ba4"

    return-object p0

    .line 97
    :cond_b
    const-string v0, "aac"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, ".aac\u3000\u88f8\u97f3\u9891\u6d41 ADTS \u00b7 \u4e0d\u91cd\u7f16\u7801\uff0c\u4f53\u79ef\u6700\u5c0f"

    return-object p0

    .line 98
    :cond_16
    const-string v0, "wav"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const-string p0, ".wav\u3000\u89e3\u7801\u6210 PCM \u00b7 \u65e0\u635f\u672a\u538b\u7f29\uff0c\u4f53\u79ef\u5927 5~15 \u500d"

    return-object p0

    .line 99
    :cond_21
    const-string p0, ".m4a\u3000\u539f\u6837\u4fdd\u5b58 \u00b7 \u4e0d\u91cd\u7f16\u7801\uff0c\u6700\u5feb\uff08\u63a8\u8350\uff09"

    return-object p0
.end method

.method private static parse(Ljava/io/File;)Lcom/novagrab/dl/AudioFmt$Frag;
    .registers 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 175
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 177
    :try_start_9
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v2

    .line 178
    new-instance v4, Lcom/novagrab/dl/AudioFmt$Frag;

    const/4 v0, 0x0

    invoke-direct {v4, v0}, Lcom/novagrab/dl/AudioFmt$Frag;-><init>(Lcom/novagrab/dl/AudioFmt$1;)V

    .line 179
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 180
    nop

    .line 181
    const/16 v5, 0x10

    new-array v6, v5, [B

    const-wide/16 v7, 0x0

    move-wide v9, v7

    .line 182
    :goto_20
    const-wide/16 v11, 0x8

    add-long/2addr v11, v9

    cmp-long v11, v11, v2

    const/4 v12, 0x0

    if-gtz v11, :cond_9c

    .line 183
    invoke-virtual {v1, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 184
    const/16 v11, 0x8

    invoke-virtual {v1, v6, v12, v11}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 185
    invoke-static {v6, v12}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v13

    .line 186
    const/4 v15, 0x4

    invoke-static {v6, v15}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v15

    .line 187
    nop

    .line 188
    const-wide/16 v16, 0x1

    cmp-long v16, v13, v16

    if-nez v16, :cond_51

    .line 189
    const-wide/16 v13, 0x10

    add-long/2addr v13, v9

    cmp-long v13, v13, v2

    if-lez v13, :cond_48

    goto :goto_9c

    .line 190
    :cond_48
    invoke-virtual {v1, v6, v11, v11}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 191
    invoke-static {v6, v11}, Lcom/novagrab/dl/AudioFmt;->u64([BI)J

    move-result-wide v13

    .line 192
    move v11, v5

    goto :goto_57

    .line 193
    :cond_51
    cmp-long v16, v13, v7

    if-nez v16, :cond_57

    .line 194
    sub-long v13, v2, v9

    .line 196
    :cond_57
    :goto_57
    move-object/from16 v16, v6

    int-to-long v5, v11

    cmp-long v11, v13, v5

    if-gez v11, :cond_5f

    goto :goto_9c

    .line 197
    :cond_5f
    const-string v11, "moov"

    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_7e

    .line 198
    sub-long v11, v13, v5

    const-wide/32 v7, 0x400000

    invoke-static {v11, v12, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    new-array v7, v7, [B

    .line 199
    add-long/2addr v5, v9

    invoke-virtual {v1, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 200
    invoke-virtual {v1, v7}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 201
    invoke-static {v7, v4}, Lcom/novagrab/dl/AudioFmt;->readMoov([BLcom/novagrab/dl/AudioFmt$Frag;)V

    goto :goto_93

    .line 202
    :cond_7e
    const-string v5, "moof"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_93

    .line 203
    long-to-int v5, v13

    new-array v5, v5, [B

    .line 204
    invoke-virtual {v1, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 205
    invoke-virtual {v1, v5}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 206
    invoke-static {v5, v9, v10, v0}, Lcom/novagrab/dl/AudioFmt;->readMoof([BJLjava/util/List;)V

    goto :goto_94

    .line 202
    :cond_93
    :goto_93
    nop

    .line 208
    :goto_94
    add-long/2addr v9, v13

    .line 209
    move-object/from16 v6, v16

    const/16 v5, 0x10

    const-wide/16 v7, 0x0

    goto :goto_20

    .line 210
    :cond_9c
    :goto_9c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iput v2, v4, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    .line 211
    iget v2, v4, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    new-array v2, v2, [J

    iput-object v2, v4, Lcom/novagrab/dl/AudioFmt$Frag;->off:[J

    .line 212
    iget v2, v4, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    new-array v2, v2, [I

    iput-object v2, v4, Lcom/novagrab/dl/AudioFmt$Frag;->size:[I

    .line 213
    move v2, v12

    :goto_af
    iget v3, v4, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    if-ge v2, v3, :cond_d0

    .line 214
    iget-object v3, v4, Lcom/novagrab/dl/AudioFmt$Frag;->off:[J

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    aget-wide v5, v5, v12

    aput-wide v5, v3, v2

    .line 215
    iget-object v3, v4, Lcom/novagrab/dl/AudioFmt$Frag;->size:[I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [J

    const/4 v6, 0x1

    aget-wide v5, v5, v6

    long-to-int v5, v5

    aput v5, v3, v2
    :try_end_cd
    .catchall {:try_start_9 .. :try_end_cd} :catchall_d7

    .line 213
    add-int/lit8 v2, v2, 0x1

    goto :goto_af

    .line 217
    :cond_d0
    nop

    .line 219
    :try_start_d1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_d4
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_d5

    goto :goto_d6

    :catchall_d5
    move-exception v0

    .line 217
    :goto_d6
    return-object v4

    .line 219
    :catchall_d7
    move-exception v0

    move-object v2, v0

    :try_start_d9
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_dc
    .catchall {:try_start_d9 .. :try_end_dc} :catchall_dd

    goto :goto_de

    :catchall_dd
    move-exception v0

    .line 220
    :goto_de
    throw v2
.end method

.method public static phaseText()Ljava/lang/String;
    .registers 2

    .line 84
    const-string v0, "aac"

    sget-object v1, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "wav"

    sget-object v1, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_18

    .line 85
    :cond_15
    const-string v0, "\u5199\u5165\u76f8\u518c/\u4e0b\u8f7d\u76ee\u5f55"

    return-object v0

    .line 84
    :cond_18
    :goto_18
    const-string v0, "\u8f6c\u6362\u683c\u5f0f"

    return-object v0
.end method

.method public static pick(Ljava/lang/String;I)Ljava/lang/String;
    .registers 6

    .line 106
    const-string v0, ""

    if-nez p0, :cond_5

    return-object v0

    .line 107
    :cond_5
    nop

    .line 108
    const/4 v1, 0x0

    move v2, v1

    :goto_8
    const/4 v3, 0x1

    if-ge v1, p1, :cond_17

    .line 109
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result v2

    .line 110
    if-gez v2, :cond_12

    return-object v0

    .line 111
    :cond_12
    add-int/lit8 v2, v2, 0x1

    .line 108
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    .line 113
    :cond_17
    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    .line 114
    if-gez p1, :cond_21

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    .line 115
    :cond_21
    invoke-virtual {p0, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static publishAudio(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 122
    invoke-static {p3}, Lcom/novagrab/dl/AudioFmt;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 123
    # 每次转换重新计时（AudioFast 用它判断有没有超过 5 分钟）
    invoke-static {}, Lcom/novagrab/dl/AudioFast;->resetClock()V

    const-string v0, ""

    .line 124
    nop

    .line 126
    :try_start_7
    invoke-static {p1, p3}, Lcom/novagrab/dl/AudioFmt;->convert(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1
    :try_end_b
    .catchall {:try_start_7 .. :try_end_b} :catchall_f

    .line 127
    if-nez v1, :cond_e

    move-object v1, p1

    .line 133
    :cond_e
    goto :goto_51

    .line 128
    :catchall_f
    move-exception v1

    .line 129
    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    .line 130
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\uff08."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v2, " \u8f6c\u6362\u5931\u8d25"

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    if-nez v1, :cond_2c

    goto :goto_3f

    :cond_2c
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\uff1a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3f
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\uff0c\u5df2\u6309 .m4a \u4fdd\u5b58\uff09"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 131
    nop

    .line 132
    const-string p3, "m4a"

    move-object v1, p1

    .line 134
    :goto_51
    invoke-static {p0}, Lcom/novagrab/dl/MediaStoreSink;->existingDownloads(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    invoke-static {p2, p3, v2}, Lcom/novagrab/core/Naming;->unique(Ljava/lang/String;Ljava/lang/String;Ljava/util/Collection;)Ljava/lang/String;

    move-result-object p2

    .line 135
    const-string v2, "\u5199\u5165\u76f8\u518c/\u4e0b\u8f7d\u76ee\u5f55"

    invoke-static {v2}, Lcom/novagrab/dl/Downloader;->push(Ljava/lang/String;)V

    invoke-static {p3}, Lcom/novagrab/dl/AudioFmt;->mime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, v1, p2, p3}, Lcom/novagrab/dl/MediaStoreSink;->publishDownload(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    .line 136
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/novagrab/core/Formats;->bytes(J)Ljava/lang/String;

    move-result-object p3

    .line 137
    if-eq v1, p1, :cond_6e

    .line 138
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 140
    :cond_6e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static put16([BII)V
    .registers 4

    .line 577
    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 578
    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 579
    return-void
.end method

.method private static put32([BIJ)V
    .registers 9

    .line 570
    const-wide/16 v0, 0xff

    and-long v2, p2, v0

    long-to-int v2, v2

    int-to-byte v2, v2

    aput-byte v2, p0, p1

    .line 571
    add-int/lit8 v2, p1, 0x1

    const/16 v3, 0x8

    shr-long v3, p2, v3

    and-long/2addr v3, v0

    long-to-int v3, v3

    int-to-byte v3, v3

    aput-byte v3, p0, v2

    .line 572
    add-int/lit8 v2, p1, 0x2

    const/16 v3, 0x10

    shr-long v3, p2, v3

    and-long/2addr v3, v0

    long-to-int v3, v3

    int-to-byte v3, v3

    aput-byte v3, p0, v2

    .line 573
    add-int/lit8 p1, p1, 0x3

    const/16 v2, 0x18

    shr-long/2addr p2, v2

    and-long/2addr p2, v0

    long-to-int p2, p2

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 574
    return-void
.end method

.method private static rateIndex(I)I
    .registers 3

    .line 437
    const/4 v0, 0x0

    :goto_1
    const/16 v1, 0xd

    if-ge v0, v1, :cond_f

    .line 438
    invoke-static {v0}, Lcom/novagrab/dl/AudioFmt;->rateOf(I)I

    move-result v1

    if-ne v1, p0, :cond_c

    return v0

    .line 437
    :cond_c
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 440
    :cond_f
    const/4 p0, 0x4

    return p0
.end method

.method private static rateOf(I)I
    .registers 3

    .line 639
    const/16 v0, 0xd

    new-array v1, v0, [I

    fill-array-data v1, :array_12

    .line 640
    if-ltz p0, :cond_f

    if-lt p0, v0, :cond_c

    goto :goto_f

    .line 641
    :cond_c
    aget p0, v1, p0

    return p0

    .line 640
    :cond_f
    :goto_f
    const/4 p0, 0x0

    return p0

    nop

    :array_12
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

.method private static readMdia([BIILcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 16

    .line 250
    nop

    .line 251
    nop

    .line 252
    const/4 v0, 0x0

    const/4 v1, -0x1

    .line 253
    :goto_4
    add-int/lit8 v2, p1, 0x8

    const-wide/16 v3, 0x8

    if-gt v2, p2, :cond_48

    .line 254
    invoke-static {p0, p1}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v5

    .line 255
    add-int/lit8 v7, p1, 0x4

    invoke-static {p0, v7}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v7

    .line 256
    cmp-long v8, v5, v3

    if-ltz v8, :cond_48

    int-to-long v8, p1

    add-long/2addr v8, v5

    int-to-long v10, p2

    cmp-long v8, v8, v10

    if-lez v8, :cond_20

    goto :goto_48

    .line 257
    :cond_20
    const-string v3, "hdlr"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3a

    add-int/lit8 v2, v2, 0xc

    array-length v3, p0

    if-gt v2, v3, :cond_3a

    .line 258
    add-int/lit8 v0, p1, 0x10

    invoke-static {p0, v0}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v0

    .line 259
    const-string v2, "soun"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_44

    .line 260
    :cond_3a
    const-string v2, "minf"

    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_44

    .line 261
    move v1, p1

    goto :goto_45

    .line 260
    :cond_44
    :goto_44
    nop

    .line 263
    :goto_45
    long-to-int v2, v5

    add-int/2addr p1, v2

    .line 264
    goto :goto_4

    .line 265
    :cond_48
    :goto_48
    if-eqz v0, :cond_7a

    if-gez v1, :cond_4d

    goto :goto_7a

    .line 266
    :cond_4d
    add-int/lit8 v1, v1, 0x8

    .line 267
    :goto_4f
    add-int/lit8 p1, v1, 0x8

    if-gt p1, p2, :cond_79

    .line 268
    invoke-static {p0, v1}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v5

    .line 269
    add-int/lit8 v0, v1, 0x4

    invoke-static {p0, v0}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v0

    .line 270
    cmp-long v2, v5, v3

    if-ltz v2, :cond_79

    int-to-long v7, v1

    add-long/2addr v7, v5

    int-to-long v9, p2

    cmp-long v2, v7, v9

    if-lez v2, :cond_69

    goto :goto_79

    .line 271
    :cond_69
    const-string v2, "stbl"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 272
    long-to-int p2, v7

    invoke-static {p0, p1, p2, p3}, Lcom/novagrab/dl/AudioFmt;->readStbl([BIILcom/novagrab/dl/AudioFmt$Frag;)V

    .line 273
    return-void

    .line 275
    :cond_76
    long-to-int p1, v5

    add-int/2addr v1, p1

    .line 276
    goto :goto_4f

    .line 277
    :cond_79
    :goto_79
    return-void

    .line 265
    :cond_7a
    :goto_7a
    return-void
.end method

.method private static readMoof([BJLjava/util/List;)V
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BJ",
            "Ljava/util/List<",
            "[J>;)V"
        }
    .end annotation

    .line 322
    const/16 v0, 0x8

    .line 323
    :goto_2
    add-int/lit8 v2, v0, 0x8

    array-length v1, p0

    if-gt v2, v1, :cond_32

    .line 324
    invoke-static {p0, v0}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v7

    .line 325
    add-int/lit8 v1, v0, 0x4

    invoke-static {p0, v1}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v1

    .line 326
    const-wide/16 v3, 0x8

    cmp-long v3, v7, v3

    if-ltz v3, :cond_32

    int-to-long v3, v0

    add-long/2addr v3, v7

    array-length v5, p0

    int-to-long v5, v5

    cmp-long v5, v3, v5

    if-lez v5, :cond_20

    goto :goto_32

    .line 327
    :cond_20
    const-string v5, "traf"

    invoke-virtual {v5, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2f

    .line 328
    long-to-int v3, v3

    move-object v1, p0

    move-wide v4, p1

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lcom/novagrab/dl/AudioFmt;->readTraf([BIIJLjava/util/List;)V

    .line 330
    :cond_2f
    long-to-int v1, v7

    add-int/2addr v0, v1

    .line 331
    goto :goto_2

    .line 332
    :cond_32
    :goto_32
    return-void
.end method

.method private static readMoov([BLcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 11

    .line 224
    const/4 v0, 0x0

    .line 225
    :goto_1
    add-int/lit8 v1, v0, 0x8

    array-length v2, p0

    if-gt v1, v2, :cond_2e

    .line 226
    invoke-static {p0, v0}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v2

    .line 227
    add-int/lit8 v4, v0, 0x4

    invoke-static {p0, v4}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v4

    .line 228
    const-wide/16 v5, 0x8

    cmp-long v5, v2, v5

    if-ltz v5, :cond_2e

    int-to-long v5, v0

    add-long/2addr v5, v2

    array-length v7, p0

    int-to-long v7, v7

    cmp-long v7, v5, v7

    if-lez v7, :cond_1f

    goto :goto_2e

    .line 229
    :cond_1f
    const-string v7, "trak"

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 230
    long-to-int v4, v5

    invoke-static {p0, v1, v4, p1}, Lcom/novagrab/dl/AudioFmt;->readTrak([BIILcom/novagrab/dl/AudioFmt$Frag;)V

    .line 232
    :cond_2b
    long-to-int v1, v2

    add-int/2addr v0, v1

    .line 233
    goto :goto_1

    .line 234
    :cond_2e
    :goto_2e
    return-void
.end method

.method private static readStbl([BIILcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 12

    .line 280
    nop

    .line 281
    :goto_1
    add-int/lit8 v0, p1, 0x8

    if-gt v0, p2, :cond_bc

    .line 282
    invoke-static {p0, p1}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v1

    .line 283
    add-int/lit8 v3, p1, 0x4

    invoke-static {p0, v3}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v3

    .line 284
    const-wide/16 v4, 0x8

    cmp-long v4, v1, v4

    if-ltz v4, :cond_bc

    int-to-long v4, p1

    add-long/2addr v4, v1

    int-to-long v6, p2

    cmp-long v4, v4, v6

    if-lez v4, :cond_1e

    goto/16 :goto_bc

    .line 285
    :cond_1e
    const-string v4, "stsd"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b8

    .line 286
    add-int/lit8 v0, v0, 0x8

    .line 287
    add-int/lit8 p1, v0, 0x8

    if-gt p1, p2, :cond_b7

    .line 288
    add-int/lit8 v1, v0, 0x4

    invoke-static {p0, v1}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p3, Lcom/novagrab/dl/AudioFmt$Frag;->fourcc:Ljava/lang/String;

    .line 289
    invoke-static {p0, v0}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v1

    .line 290
    const-wide/16 v3, 0x1c

    cmp-long v3, v1, v3

    if-ltz v3, :cond_5a

    add-int/lit8 v3, v0, 0x1c

    if-gt v3, p2, :cond_5a

    .line 291
    add-int/lit8 p2, v0, 0x18

    invoke-static {p0, p2}, Lcom/novagrab/dl/AudioFmt;->u16([BI)I

    move-result p2

    iput p2, p3, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    .line 292
    add-int/lit8 p2, v0, 0x20

    invoke-static {p0, p2}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v3

    const/16 p2, 0x10

    shr-long/2addr v3, p2

    long-to-int p2, v3

    .line 293
    if-lez p2, :cond_5a

    .line 294
    iput p2, p3, Lcom/novagrab/dl/AudioFmt$Frag;->boxSr:I

    .line 295
    iput p2, p3, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    .line 298
    :cond_5a
    iget p2, p3, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    const/4 v3, 0x2

    if-gtz p2, :cond_61

    iput v3, p3, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    .line 300
    :cond_61
    add-int/lit8 p1, p1, 0x1c

    int-to-long v4, v0

    add-long/2addr v4, v1

    :try_start_65
    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int p2, v0

    invoke-static {p0, p1, p2}, Lcom/novagrab/dl/AudioFmt;->ascFromEntry([BII)[B

    move-result-object p0

    iput-object p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    .line 301
    iget-object p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    if-eqz p0, :cond_b5

    iget-object p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    array-length p0, p0

    if-lt p0, v3, :cond_b5

    .line 302
    iget-object p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    const/4 p1, 0x0

    aget-byte p0, p0, p1

    const/4 p2, 0x3

    shr-int/2addr p0, p2

    const/16 v0, 0x1f

    and-int/2addr p0, v0

    .line 303
    iget-object v1, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    aget-byte v1, v1, p1

    and-int/lit8 v1, v1, 0x7

    const/4 v2, 0x1

    shl-int/2addr v1, v2

    iget-object v3, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    aget-byte v3, v3, v2

    shr-int/lit8 v3, v3, 0x7

    and-int/2addr v3, v2

    or-int/2addr v1, v3

    .line 304
    iget-object v3, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    aget-byte v3, v3, v2

    shr-int/2addr v3, p2

    and-int/lit8 v3, v3, 0xf

    .line 305
    if-ne p0, v0, :cond_a9

    iget-object p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    array-length p0, p0

    if-lt p0, p2, :cond_a9

    .line 306
    iget-object p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    aget-byte p0, p0, p1

    iget-object p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    aget-byte p0, p0, v2

    .line 308
    :cond_a9
    if-lez v3, :cond_ad

    iput v3, p3, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    .line 309
    :cond_ad
    invoke-static {v1}, Lcom/novagrab/dl/AudioFmt;->rateOf(I)I

    move-result p0

    .line 310
    if-lez p0, :cond_b5

    iput p0, p3, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I
    :try_end_b5
    .catchall {:try_start_65 .. :try_end_b5} :catchall_b6

    .line 313
    :cond_b5
    goto :goto_b7

    .line 312
    :catchall_b6
    move-exception p0

    .line 315
    :cond_b7
    :goto_b7
    return-void

    .line 317
    :cond_b8
    long-to-int v0, v1

    add-int/2addr p1, v0

    .line 318
    goto/16 :goto_1

    .line 319
    :cond_bc
    :goto_bc
    return-void
.end method

.method private static readTraf([BIIJLjava/util/List;)V
    .registers 37
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BIIJ",
            "Ljava/util/List<",
            "[J>;)V"
        }
    .end annotation

    .line 335
    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p5

    .line 336
    nop

    .line 337
    const-wide/16 v3, -0x1

    move-wide v6, v3

    move/from16 v3, p1

    move-wide v4, v6

    .line 338
    :goto_d
    add-int/lit8 v8, v3, 0x8

    if-gt v8, v1, :cond_148

    .line 339
    invoke-static {v0, v3}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v9

    .line 340
    add-int/lit8 v11, v3, 0x4

    invoke-static {v0, v11}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v11

    .line 341
    const-wide/16 v12, 0x8

    cmp-long v14, v9, v12

    if-ltz v14, :cond_148

    int-to-long v14, v3

    add-long/2addr v14, v9

    int-to-long v12, v1

    cmp-long v12, v14, v12

    if-lez v12, :cond_2a

    goto/16 :goto_148

    .line 342
    :cond_2a
    nop

    .line 343
    const-string v12, "tfhd"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    const-wide/32 v13, 0xffffff

    const-wide/16 v18, 0x1

    const-wide/16 v20, 0x0

    const/4 v15, 0x4

    if-eqz v12, :cond_86

    add-int/lit8 v12, v8, 0x8

    if-gt v12, v1, :cond_86

    .line 344
    invoke-static {v0, v8}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v11

    and-long/2addr v11, v13

    .line 345
    add-int/lit8 v8, v8, 0x4

    add-int/2addr v8, v15

    .line 346
    nop

    .line 347
    and-long v13, v11, v18

    cmp-long v13, v13, v20

    if-eqz v13, :cond_58

    add-int/lit8 v13, v8, 0x8

    if-gt v13, v1, :cond_58

    .line 348
    invoke-static {v0, v8}, Lcom/novagrab/dl/AudioFmt;->u64([BI)J

    move-result-wide v14

    .line 349
    move v8, v13

    goto :goto_5a

    .line 351
    :cond_58
    move-wide/from16 v14, p3

    :goto_5a
    const-wide/16 v18, 0x2

    and-long v18, v11, v18

    cmp-long v13, v18, v20

    if-eqz v13, :cond_64

    add-int/lit8 v8, v8, 0x4

    .line 352
    :cond_64
    const-wide/16 v16, 0x8

    and-long v16, v11, v16

    cmp-long v13, v16, v20

    if-eqz v13, :cond_6e

    add-int/lit8 v8, v8, 0x4

    .line 353
    :cond_6e
    const-wide/16 v16, 0x10

    and-long v11, v11, v16

    cmp-long v11, v11, v20

    if-eqz v11, :cond_7f

    add-int/lit8 v11, v8, 0x4

    if-gt v11, v1, :cond_7f

    .line 354
    invoke-static {v0, v8}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v6

    .line 355
    nop

    .line 357
    :cond_7f
    cmp-long v8, v4, v20

    if-gez v8, :cond_84

    move-wide v4, v14

    .line 358
    :cond_84
    goto/16 :goto_144

    :cond_86
    const-string v12, "trun"

    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_140

    add-int/lit8 v11, v8, 0x8

    if-gt v11, v1, :cond_140

    cmp-long v12, v4, v20

    if-ltz v12, :cond_140

    .line 359
    invoke-static {v0, v8}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v16

    and-long v12, v16, v13

    .line 360
    add-int/lit8 v8, v8, 0x4

    invoke-static {v0, v8}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v16

    .line 361
    nop

    .line 362
    nop

    .line 363
    and-long v22, v12, v18

    cmp-long v8, v22, v20

    if-eqz v8, :cond_b9

    add-int/lit8 v8, v11, 0x4

    if-gt v8, v1, :cond_b9

    .line 364
    move-wide/from16 v22, v6

    invoke-static {v0, v11}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v6

    long-to-int v6, v6

    .line 365
    int-to-long v6, v6

    add-long/2addr v6, v4

    .line 366
    move v11, v8

    goto :goto_bc

    .line 363
    :cond_b9
    move-wide/from16 v22, v6

    .line 368
    move-wide v6, v4

    :goto_bc
    const-wide/16 v24, 0x4

    and-long v24, v12, v24

    cmp-long v8, v24, v20

    if-eqz v8, :cond_c6

    add-int/lit8 v11, v11, 0x4

    .line 369
    :cond_c6
    nop

    .line 370
    const-wide/16 v24, 0x100

    and-long v24, v12, v24

    cmp-long v8, v24, v20

    const/4 v14, 0x0

    if-eqz v8, :cond_d1

    goto :goto_d2

    :cond_d1
    move v15, v14

    .line 371
    :goto_d2
    const-wide/16 v24, 0x200

    and-long v24, v12, v24

    cmp-long v24, v24, v20

    if-eqz v24, :cond_dc

    add-int/lit8 v15, v15, 0x4

    .line 372
    :cond_dc
    const-wide/16 v25, 0x400

    and-long v25, v12, v25

    cmp-long v25, v25, v20

    if-eqz v25, :cond_e6

    add-int/lit8 v15, v15, 0x4

    .line 373
    :cond_e6
    const-wide/16 v26, 0x800

    and-long v12, v12, v26

    cmp-long v12, v12, v20

    if-eqz v12, :cond_f0

    add-int/lit8 v15, v15, 0x4

    .line 374
    :cond_f0
    nop

    .line 375
    move-wide/from16 v26, v20

    :goto_f3
    cmp-long v13, v26, v16

    if-gez v13, :cond_142

    const-wide/32 v28, 0xf4240

    cmp-long v13, v26, v28

    if-gez v13, :cond_142

    .line 376
    if-eqz v8, :cond_102

    add-int/lit8 v11, v11, 0x4

    .line 377
    :cond_102
    nop

    .line 378
    if-eqz v24, :cond_110

    .line 379
    add-int/lit8 v13, v11, 0x4

    if-le v13, v1, :cond_10a

    goto :goto_142

    .line 380
    :cond_10a
    invoke-static {v0, v11}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v28

    .line 381
    move v11, v13

    goto :goto_112

    .line 378
    :cond_110
    move-wide/from16 v28, v22

    .line 383
    :goto_112
    if-eqz v25, :cond_116

    add-int/lit8 v11, v11, 0x4

    .line 384
    :cond_116
    if-eqz v12, :cond_11a

    add-int/lit8 v11, v11, 0x4

    .line 385
    :cond_11a
    cmp-long v13, v28, v20

    if-gtz v13, :cond_11f

    goto :goto_142

    .line 386
    :cond_11f
    const/4 v13, 0x2

    if-nez v15, :cond_130

    .line 388
    new-array v13, v13, [J

    aput-wide v6, v13, v14

    const/16 v30, 0x1

    aput-wide v28, v13, v30

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 389
    add-long v6, v6, v28

    goto :goto_13d

    .line 391
    :cond_130
    const/16 v30, 0x1

    new-array v13, v13, [J

    aput-wide v6, v13, v14

    aput-wide v28, v13, v30

    invoke-interface {v2, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 392
    add-long v6, v6, v28

    .line 375
    :goto_13d
    add-long v26, v26, v18

    goto :goto_f3

    .line 358
    :cond_140
    move-wide/from16 v22, v6

    .line 396
    :cond_142
    :goto_142
    move-wide/from16 v6, v22

    :goto_144
    long-to-int v8, v9

    add-int/2addr v3, v8

    .line 397
    goto/16 :goto_d

    .line 398
    :cond_148
    :goto_148
    return-void
.end method

.method private static readTrak([BIILcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 12

    .line 237
    nop

    .line 238
    :goto_1
    add-int/lit8 v0, p1, 0x8

    if-gt v0, p2, :cond_2c

    .line 239
    invoke-static {p0, p1}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v1

    .line 240
    add-int/lit8 v3, p1, 0x4

    invoke-static {p0, v3}, Lcom/novagrab/dl/AudioFmt;->tag([BI)Ljava/lang/String;

    move-result-object v3

    .line 241
    const-wide/16 v4, 0x8

    cmp-long v4, v1, v4

    if-ltz v4, :cond_2c

    int-to-long v4, p1

    add-long/2addr v4, v1

    int-to-long v6, p2

    cmp-long v6, v4, v6

    if-lez v6, :cond_1d

    goto :goto_2c

    .line 242
    :cond_1d
    const-string v6, "mdia"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_29

    .line 243
    long-to-int v3, v4

    invoke-static {p0, v0, v3, p3}, Lcom/novagrab/dl/AudioFmt;->readMdia([BIILcom/novagrab/dl/AudioFmt$Frag;)V

    .line 245
    :cond_29
    long-to-int v0, v1

    add-int/2addr p1, v0

    .line 246
    goto :goto_1

    .line 247
    :cond_2c
    :goto_2c
    return-void
.end method

.method public static set(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 49
    invoke-static {p1}, Lcom/novagrab/dl/AudioFmt;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    .line 51
    :try_start_6
    const-string p1, "kacha_audio"

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "fmt"

    sget-object v0, Lcom/novagrab/dl/AudioFmt;->key:Ljava/lang/String;

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1c
    .catchall {:try_start_6 .. :try_end_1c} :catchall_1d

    .line 53
    goto :goto_1e

    .line 52
    :catchall_1d
    move-exception p0

    .line 54
    :goto_1e
    return-void
.end method

.method public static shortLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 89
    const-string v0, "mp4"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string p0, "MP4 \u5c01\u88c5"

    return-object p0

    .line 90
    :cond_b
    const-string v0, "aac"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string p0, "\u88f8\u6d41"

    return-object p0

    .line 91
    :cond_16
    const-string v0, "wav"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_21

    const-string p0, "PCM \u65e0\u635f"

    return-object p0

    .line 92
    :cond_21
    const-string p0, "\u539f\u6837"

    return-object p0
.end method

.method private static tag([BI)Ljava/lang/String;
    .registers 6

    .line 647
    add-int/lit8 v0, p1, 0x4

    array-length v1, p0

    if-le v0, v1, :cond_8

    const-string p0, ""

    return-object p0

    .line 648
    :cond_8
    const/4 v0, 0x4

    new-array v1, v0, [C

    .line 649
    const/4 v2, 0x0

    :goto_c
    if-ge v2, v0, :cond_1a

    add-int v3, p1, v2

    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-char v3, v3

    aput-char v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    .line 650
    :cond_1a
    new-instance p0, Ljava/lang/String;

    invoke-direct {p0, v1}, Ljava/lang/String;-><init>([C)V

    return-object p0
.end method

.method private static u16([BI)I
    .registers 4

    .line 659
    add-int/lit8 v0, p1, 0x2

    array-length v1, p0

    if-le v0, v1, :cond_7

    const/4 p0, 0x0

    return p0

    .line 660
    :cond_7
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v0

    return p0
.end method

.method private static u32([BI)J
    .registers 9

    .line 654
    add-int/lit8 v0, p1, 0x4

    array-length v1, p0

    if-le v0, v1, :cond_8

    const-wide/16 p0, 0x0

    return-wide p0

    .line 655
    :cond_8
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    const/16 v4, 0x18

    shl-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static u64([BI)J
    .registers 5

    .line 664
    invoke-static {p0, p1}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcom/novagrab/dl/AudioFmt;->u32([BI)J

    move-result-wide p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static wavHeader(JII)[B
    .registers 14

    .line 552
    const/16 v0, 0x2c

    new-array v0, v0, [B

    .line 553
    const/4 v1, 0x0

    const/16 v2, 0x52

    aput-byte v2, v0, v1

    const/16 v1, 0x49

    const/4 v2, 0x1

    aput-byte v1, v0, v2

    const/4 v1, 0x2

    const/16 v3, 0x46

    aput-byte v3, v0, v1

    const/4 v4, 0x3

    aput-byte v3, v0, v4

    .line 554
    const-wide/16 v3, 0x24

    add-long/2addr v3, p0

    const/4 v5, 0x4

    invoke-static {v0, v5, v3, v4}, Lcom/novagrab/dl/AudioFmt;->put32([BIJ)V

    .line 555
    const/16 v3, 0x8

    const/16 v4, 0x57

    aput-byte v4, v0, v3

    const/16 v3, 0x9

    const/16 v4, 0x41

    aput-byte v4, v0, v3

    const/16 v3, 0xa

    const/16 v4, 0x56

    aput-byte v4, v0, v3

    const/16 v3, 0xb

    const/16 v4, 0x45

    aput-byte v4, v0, v3

    .line 556
    const/16 v3, 0xc

    const/16 v4, 0x66

    aput-byte v4, v0, v3

    const/16 v3, 0xd

    const/16 v4, 0x6d

    aput-byte v4, v0, v3

    const/16 v3, 0xe

    const/16 v4, 0x74

    aput-byte v4, v0, v3

    const/16 v3, 0xf

    const/16 v5, 0x20

    aput-byte v5, v0, v3

    .line 557
    const-wide/16 v6, 0x10

    const/16 v3, 0x10

    invoke-static {v0, v3, v6, v7}, Lcom/novagrab/dl/AudioFmt;->put32([BIJ)V

    .line 558
    const/16 v6, 0x14

    invoke-static {v0, v6, v2}, Lcom/novagrab/dl/AudioFmt;->put16([BII)V

    .line 559
    const/16 v2, 0x16

    invoke-static {v0, v2, p3}, Lcom/novagrab/dl/AudioFmt;->put16([BII)V

    .line 560
    int-to-long v6, p2

    const/16 p2, 0x18

    invoke-static {v0, p2, v6, v7}, Lcom/novagrab/dl/AudioFmt;->put32([BIJ)V

    .line 561
    int-to-long v8, p3

    mul-long/2addr v6, v8

    const-wide/16 v8, 0x2

    mul-long/2addr v6, v8

    const/16 p2, 0x1c

    invoke-static {v0, p2, v6, v7}, Lcom/novagrab/dl/AudioFmt;->put32([BIJ)V

    .line 562
    mul-int/2addr p3, v1

    invoke-static {v0, v5, p3}, Lcom/novagrab/dl/AudioFmt;->put16([BII)V

    .line 563
    const/16 p2, 0x22

    invoke-static {v0, p2, v3}, Lcom/novagrab/dl/AudioFmt;->put16([BII)V

    .line 564
    const/16 p2, 0x24

    const/16 p3, 0x64

    aput-byte p3, v0, p2

    const/16 p2, 0x25

    const/16 p3, 0x61

    aput-byte p3, v0, p2

    const/16 p2, 0x26

    aput-byte v4, v0, p2

    const/16 p2, 0x27

    aput-byte p3, v0, p2

    .line 565
    const/16 p2, 0x28

    invoke-static {v0, p2, p0, p1}, Lcom/novagrab/dl/AudioFmt;->put32([BIJ)V

    .line 566
    return-object v0
.end method

.method private static writeAdts(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/novagrab/dl/AudioFast;->adts(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {p0, p1, p2}, Lcom/novagrab/dl/AudioFmt;->writeAdtsOld(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V

    return-void
.end method

.method private static writeAdtsOld(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 403
    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 404
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 406
    :try_start_c
    iget p1, p2, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    invoke-static {p1}, Lcom/novagrab/dl/AudioFmt;->rateIndex(I)I

    move-result p1

    .line 407
    const/high16 v1, 0x10000

    new-array v2, v1, [B

    .line 408
    const/4 v3, 0x0

    move v4, v3

    :goto_18
    iget v5, p2, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    if-ge v4, v5, :cond_40

    .line 409
    iget-object v5, p2, Lcom/novagrab/dl/AudioFmt$Frag;->size:[I

    aget v5, v5, v4

    .line 410
    if-lez v5, :cond_3d

    if-le v5, v1, :cond_25

    goto :goto_3d

    .line 411
    :cond_25
    iget-object v6, p2, Lcom/novagrab/dl/AudioFmt$Frag;->off:[J

    aget-wide v6, v6, v4

    invoke-virtual {v0, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 412
    invoke-virtual {v0, v2, v3, v5}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 413
    iget v6, p2, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    add-int/lit8 v7, v5, 0x7

    invoke-static {p1, v6, v7}, Lcom/novagrab/dl/AudioFmt;->adtsHeader(III)[B

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/io/FileOutputStream;->write([B)V

    .line 414
    invoke-virtual {p0, v2, v3, v5}, Ljava/io/FileOutputStream;->write([BII)V

    .line 408
    :cond_3d
    :goto_3d
    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    .line 416
    :cond_40
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->flush()V
    :try_end_43
    .catchall {:try_start_c .. :try_end_43} :catchall_4f

    .line 418
    :try_start_43
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_47

    goto :goto_48

    :catchall_47
    move-exception p0

    .line 419
    :goto_48
    :try_start_48
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_4c

    goto :goto_4e

    :catchall_4c
    move-exception p0

    .line 420
    nop

    .line 421
    :goto_4e
    return-void

    .line 418
    :catchall_4f
    move-exception p1

    :try_start_50
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_55

    :catchall_54
    move-exception p0

    .line 419
    :goto_55
    :try_start_55
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_58
    .catchall {:try_start_55 .. :try_end_58} :catchall_59

    goto :goto_5a

    :catchall_59
    move-exception p0

    .line 420
    :goto_5a
    throw p1
.end method

.method private static writeWav(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-string v0, "wav begin"

    invoke-static {v0}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/novagrab/dl/AudioFast;->wav(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v0, "wav done"

    invoke-static {v0}, Lcom/novagrab/Diag;->mk(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v0

    invoke-static {p0, p1, p2}, Lcom/novagrab/dl/AudioFmt;->writeWavOld(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V

    return-void
.end method

.method private static writeWavOld(Ljava/io/File;Ljava/io/File;Lcom/novagrab/dl/AudioFmt$Frag;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 446
    move-object/from16 v0, p2

    const-string v1, "audio/mp4a-latm"

    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v3, "r"

    move-object/from16 v4, p0

    invoke-direct {v2, v4, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 447
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v4, "rw"

    move-object/from16 v5, p1

    invoke-direct {v3, v5, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 448
    nop

    .line 450
    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    :try_start_1a
    invoke-virtual {v3, v4, v5}, Ljava/io/RandomAccessFile;->setLength(J)V

    .line 451
    const/16 v7, 0x2c

    new-array v7, v7, [B

    invoke-virtual {v3, v7}, Ljava/io/RandomAccessFile;->write([B)V

    .line 452
    iget v7, v0, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    iget v8, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    invoke-static {v1, v7, v8}, Landroid/media/MediaFormat;->createAudioFormat(Ljava/lang/String;II)Landroid/media/MediaFormat;

    move-result-object v7

    .line 453
    iget v8, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    if-lez v8, :cond_37

    const-string v8, "channel-count"

    iget v9, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    invoke-virtual {v7, v8, v9}, Landroid/media/MediaFormat;->setInteger(Ljava/lang/String;I)V

    .line 454
    :cond_37
    iget-object v8, v0, Lcom/novagrab/dl/AudioFmt$Frag;->asc:[B

    .line 455
    const/4 v9, 0x2

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-eqz v8, :cond_41

    array-length v12, v8

    if-ge v12, v9, :cond_5d

    .line 456
    :cond_41
    iget v8, v0, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    invoke-static {v8}, Lcom/novagrab/dl/AudioFmt;->rateIndex(I)I

    move-result v8

    .line 457
    shl-int/lit8 v8, v8, 0x7

    or-int/lit16 v8, v8, 0x1000

    iget v12, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    and-int/lit8 v12, v12, 0xf

    shl-int/lit8 v12, v12, 0x3

    or-int/2addr v8, v12

    .line 458
    new-array v12, v9, [B

    shr-int/lit8 v13, v8, 0x8

    int-to-byte v13, v13

    aput-byte v13, v12, v11

    int-to-byte v8, v8

    aput-byte v8, v12, v10

    move-object v8, v12

    .line 460
    :cond_5d
    const-string v12, "csd-0"

    invoke-static {v8}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v8

    invoke-virtual {v7, v12, v8}, Landroid/media/MediaFormat;->setByteBuffer(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 461
    new-array v8, v9, [I

    iget v9, v0, Lcom/novagrab/dl/AudioFmt$Frag;->boxSr:I

    aput v9, v8, v11

    iget v9, v0, Lcom/novagrab/dl/AudioFmt$Frag;->ch:I

    aput v9, v8, v10

    .line 462
    invoke-static {v1}, Landroid/media/MediaCodec;->createDecoderByType(Ljava/lang/String;)Landroid/media/MediaCodec;

    move-result-object v1
    :try_end_74
    .catchall {:try_start_1a .. :try_end_74} :catchall_187

    .line 463
    :try_start_74
    invoke-virtual {v1, v7, v6, v6, v11}, Landroid/media/MediaCodec;->configure(Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V

    .line 464
    invoke-virtual {v1}, Landroid/media/MediaCodec;->start()V

    .line 466
    new-instance v6, Landroid/media/MediaCodec$BufferInfo;

    invoke-direct {v6}, Landroid/media/MediaCodec$BufferInfo;-><init>()V

    .line 467
    const/high16 v7, 0x10000

    new-array v9, v7, [B

    .line 468
    nop

    .line 469
    nop

    .line 470
    move-wide/from16 v19, v4

    move-wide/from16 v21, v19

    move v15, v11

    :goto_8a
    iget v12, v0, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    if-gt v15, v12, :cond_126

    .line 471
    iget v12, v0, Lcom/novagrab/dl/AudioFmt$Frag;->n:I

    if-lt v15, v12, :cond_94

    move v12, v10

    goto :goto_95

    :cond_94
    move v12, v11

    .line 472
    :goto_95
    if-nez v12, :cond_105

    .line 473
    iget-object v12, v0, Lcom/novagrab/dl/AudioFmt$Frag;->size:[I

    aget v14, v12, v15

    .line 474
    if-lez v14, :cond_103

    if-le v14, v7, :cond_a2

    move v5, v15

    goto/16 :goto_11e

    .line 475
    :cond_a2
    iget-object v12, v0, Lcom/novagrab/dl/AudioFmt$Frag;->off:[J

    aget-wide v12, v12, v15

    invoke-virtual {v2, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 476
    invoke-virtual {v2, v9, v11, v14}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 477
    nop

    .line 478
    const/4 v12, -0x1

    move v13, v11

    :goto_af
    const/16 v7, 0x1f4

    if-ge v13, v7, :cond_ca

    .line 479
    const-wide/16 v4, 0x1388

    invoke-virtual {v1, v4, v5}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v12

    .line 480
    if-ltz v12, :cond_bd

    move v13, v12

    goto :goto_cb

    .line 481
    :cond_bd
    invoke-static {v1, v3, v6, v8}, Lcom/novagrab/dl/AudioFmt;->drain(Landroid/media/MediaCodec;Ljava/io/RandomAccessFile;Landroid/media/MediaCodec$BufferInfo;[I)J

    move-result-wide v4

    add-long v21, v21, v4

    .line 478
    add-int/lit8 v13, v13, 0x1

    const-wide/16 v4, 0x0

    const/high16 v7, 0x10000

    goto :goto_af

    :cond_ca
    move v13, v12

    .line 483
    :goto_cb
    if-ltz v13, :cond_101

    .line 484
    invoke-virtual {v1, v13}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    move-result-object v4

    .line 485
    if-nez v4, :cond_e0

    .line 486
    const/4 v14, 0x0

    const/4 v4, 0x0

    const/16 v18, 0x0

    move-object v12, v1

    move v5, v15

    move v15, v4

    move-wide/from16 v16, v19

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    goto :goto_102

    .line 488
    :cond_e0
    move v5, v15

    invoke-virtual {v4}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    .line 489
    invoke-virtual {v4, v9, v11, v14}, Ljava/nio/ByteBuffer;->put([BII)Ljava/nio/ByteBuffer;

    .line 490
    const/4 v4, 0x0

    const/16 v18, 0x0

    move-object v12, v1

    move v7, v14

    move v14, v4

    move v15, v7

    move-wide/from16 v16, v19

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 491
    iget v4, v0, Lcom/novagrab/dl/AudioFmt$Frag;->sr:I

    invoke-static {v10, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-long v12, v4

    const-wide/32 v14, 0x3d090000

    div-long/2addr v14, v12

    add-long v19, v19, v14

    goto :goto_102

    .line 483
    :cond_101
    move v5, v15

    .line 494
    :goto_102
    goto :goto_118

    .line 474
    :cond_103
    move v5, v15

    goto :goto_11e

    .line 495
    :cond_105
    move v5, v15

    const-wide/16 v12, 0x4e20

    invoke-virtual {v1, v12, v13}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    move-result v13

    .line 496
    if-ltz v13, :cond_118

    .line 497
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v18, 0x4

    move-object v12, v1

    move-wide/from16 v16, v19

    invoke-virtual/range {v12 .. v18}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 500
    :cond_118
    :goto_118
    invoke-static {v1, v3, v6, v8}, Lcom/novagrab/dl/AudioFmt;->drain(Landroid/media/MediaCodec;Ljava/io/RandomAccessFile;Landroid/media/MediaCodec$BufferInfo;[I)J

    move-result-wide v12

    add-long v21, v21, v12

    .line 470
    :goto_11e
    add-int/lit8 v15, v5, 0x1

    const-wide/16 v4, 0x0

    const/high16 v7, 0x10000

    goto/16 :goto_8a

    .line 502
    :cond_126
    nop

    .line 503
    move v0, v11

    move v7, v0

    move-wide/from16 v4, v21

    :goto_12b
    const/16 v9, 0x1f40

    if-ge v7, v9, :cond_14e

    const/16 v9, 0x190

    if-ge v0, v9, :cond_14e

    .line 504
    invoke-static {v1, v3, v6, v8}, Lcom/novagrab/dl/AudioFmt;->drain(Landroid/media/MediaCodec;Ljava/io/RandomAccessFile;Landroid/media/MediaCodec$BufferInfo;[I)J

    move-result-wide v12
    :try_end_137
    .catchall {:try_start_74 .. :try_end_137} :catchall_184

    .line 505
    add-long/2addr v4, v12

    .line 506
    const-wide/16 v14, 0x0

    cmp-long v9, v12, v14

    if-nez v9, :cond_142

    add-int/lit8 v0, v0, 0x1

    move v9, v0

    goto :goto_143

    :cond_142
    move v9, v11

    .line 507
    :goto_143
    const-wide/16 v12, 0x5

    :try_start_145
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_148
    .catch Ljava/lang/InterruptedException; {:try_start_145 .. :try_end_148} :catch_149
    .catchall {:try_start_145 .. :try_end_148} :catchall_184

    goto :goto_14a

    :catch_149
    move-exception v0

    .line 503
    :goto_14a
    add-int/lit8 v7, v7, 0x1

    move v0, v9

    goto :goto_12b

    .line 509
    :cond_14e
    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_17c

    .line 510
    :try_start_154
    invoke-virtual {v3, v6, v7}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 511
    aget v0, v8, v11

    aget v6, v8, v10

    invoke-static {v4, v5, v0, v6}, Lcom/novagrab/dl/AudioFmt;->wavHeader(JII)[B

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_162
    .catchall {:try_start_154 .. :try_end_162} :catchall_184

    .line 513
    if-eqz v1, :cond_169

    :try_start_164
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V
    :try_end_167
    .catchall {:try_start_164 .. :try_end_167} :catchall_168

    goto :goto_169

    :catchall_168
    move-exception v0

    .line 514
    :cond_169
    :goto_169
    if-eqz v1, :cond_170

    :try_start_16b
    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V
    :try_end_16e
    .catchall {:try_start_16b .. :try_end_16e} :catchall_16f

    goto :goto_170

    :catchall_16f
    move-exception v0

    .line 515
    :cond_170
    :goto_170
    :try_start_170
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_173
    .catchall {:try_start_170 .. :try_end_173} :catchall_174

    goto :goto_175

    :catchall_174
    move-exception v0

    .line 516
    :goto_175
    :try_start_175
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_178
    .catchall {:try_start_175 .. :try_end_178} :catchall_179

    goto :goto_17b

    :catchall_179
    move-exception v0

    .line 517
    nop

    .line 518
    :goto_17b
    return-void

    .line 509
    :cond_17c
    :try_start_17c
    new-instance v0, Ljava/io/IOException;

    const-string v4, "\u89e3\u7801\u6ca1\u6709\u4ea7\u51fa PCM"

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_184
    .catchall {:try_start_17c .. :try_end_184} :catchall_184

    .line 513
    :catchall_184
    move-exception v0

    move-object v6, v1

    goto :goto_188

    :catchall_187
    move-exception v0

    :goto_188
    move-object v1, v0

    if-eqz v6, :cond_190

    :try_start_18b
    invoke-virtual {v6}, Landroid/media/MediaCodec;->stop()V
    :try_end_18e
    .catchall {:try_start_18b .. :try_end_18e} :catchall_18f

    goto :goto_190

    :catchall_18f
    move-exception v0

    .line 514
    :cond_190
    :goto_190
    if-eqz v6, :cond_197

    :try_start_192
    invoke-virtual {v6}, Landroid/media/MediaCodec;->release()V
    :try_end_195
    .catchall {:try_start_192 .. :try_end_195} :catchall_196

    goto :goto_197

    :catchall_196
    move-exception v0

    .line 515
    :cond_197
    :goto_197
    :try_start_197
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_19a
    .catchall {:try_start_197 .. :try_end_19a} :catchall_19b

    goto :goto_19c

    :catchall_19b
    move-exception v0

    .line 516
    :goto_19c
    :try_start_19c
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_19f
    .catchall {:try_start_19c .. :try_end_19f} :catchall_1a0

    goto :goto_1a1

    :catchall_1a0
    move-exception v0

    .line 517
    :goto_1a1
    throw v1
.end method
