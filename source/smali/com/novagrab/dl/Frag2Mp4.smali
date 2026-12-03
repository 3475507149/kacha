.class public final Lcom/novagrab/dl/Frag2Mp4;
.super Ljava/lang/Object;
.source "Frag2Mp4.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/dl/Frag2Mp4$In;,
        Lcom/novagrab/dl/Frag2Mp4$Counting;,
        Lcom/novagrab/dl/Frag2Mp4$S;,
        Lcom/novagrab/dl/Frag2Mp4$W;
    }
.end annotation


# static fields
.field private static final BUF:I = 0x100000

.field private static final MDAT_LIMIT:J = 0xffffffffL


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 25
    return-void
.end method

.method static synthetic access$300([BIJ)V
    .locals 0

    .line 19
    invoke-static {p0, p1, p2, p3}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    return-void
.end method

.method private static children([BII)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BII)",
            "Ljava/util/List<",
            "[J>;"
        }
    .end annotation

    .line 699
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 700
    nop

    .line 701
    :goto_0
    add-int/lit8 v1, p1, 0x8

    if-gt v1, p2, :cond_4

    .line 702
    invoke-static {p0, p1}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v2

    .line 703
    nop

    .line 704
    const-wide/16 v4, 0x1

    cmp-long v4, v2, v4

    if-nez v4, :cond_1

    .line 705
    add-int/lit8 v2, p1, 0x10

    if-le v2, p2, :cond_0

    .line 706
    goto :goto_2

    .line 708
    :cond_0
    invoke-static {p0, v1}, Lcom/novagrab/dl/Frag2Mp4;->u64([BI)J

    move-result-wide v2

    .line 709
    const/16 v1, 0x10

    goto :goto_1

    .line 710
    :cond_1
    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    const/16 v4, 0x8

    if-nez v1, :cond_2

    .line 711
    sub-int v1, p2, p1

    int-to-long v2, v1

    move v1, v4

    goto :goto_1

    .line 710
    :cond_2
    move v1, v4

    .line 713
    :goto_1
    int-to-long v4, v1

    cmp-long v1, v2, v4

    if-ltz v1, :cond_4

    int-to-long v4, p1

    add-long v6, v4, v2

    int-to-long v8, p2

    cmp-long p1, v6, v8

    if-lez p1, :cond_3

    .line 714
    goto :goto_2

    .line 716
    :cond_3
    const/4 p1, 0x2

    new-array p1, p1, [J

    const/4 v1, 0x0

    aput-wide v4, p1, v1

    const/4 v1, 0x1

    aput-wide v2, p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 717
    long-to-int p1, v6

    .line 718
    goto :goto_0

    .line 719
    :cond_4
    :goto_2
    return-object v0
.end method

.method public static convert(Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/Mp4Mux$Progress;)Lcom/novagrab/core/Mp4Mux$Result;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 54
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 55
    const/4 v2, 0x1

    invoke-static {p0, v2}, Lcom/novagrab/dl/Frag2Mp4;->scan(Ljava/io/File;Z)Lcom/novagrab/dl/Frag2Mp4$In;

    move-result-object p0

    .line 56
    const/4 v2, 0x0

    invoke-static {p1, v2}, Lcom/novagrab/dl/Frag2Mp4;->scan(Ljava/io/File;Z)Lcom/novagrab/dl/Frag2Mp4$In;

    move-result-object p1

    .line 57
    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const-string v3, " a="

    if-nez v2, :cond_1

    iget-object v2, p1, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 60
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 63
    nop

    .line 64
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 66
    :try_start_0
    iget-wide v6, p0, Lcom/novagrab/dl/Frag2Mp4$In;->len:J

    iget-wide v8, p1, Lcom/novagrab/dl/Frag2Mp4$In;->len:J

    add-long/2addr v6, v8

    const-wide/16 v8, 0x1

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    .line 67
    new-instance v8, Lcom/novagrab/dl/Frag2Mp4$Counting;

    new-instance v9, Ljava/io/BufferedOutputStream;

    const/high16 v10, 0x800000

    invoke-direct {v9, v2, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {v8, v9, p3, v6, v7}, Lcom/novagrab/dl/Frag2Mp4$Counting;-><init>(Ljava/io/OutputStream;Lcom/novagrab/core/Mp4Mux$Progress;J)V

    .line 68
    invoke-static {p0, p1, v8}, Lcom/novagrab/dl/Frag2Mp4;->write(Lcom/novagrab/dl/Frag2Mp4$In;Lcom/novagrab/dl/Frag2Mp4$In;Lcom/novagrab/dl/Frag2Mp4$Counting;)Lcom/novagrab/core/Mp4Mux$Result;

    move-result-object p0

    .line 69
    invoke-virtual {v8}, Lcom/novagrab/dl/Frag2Mp4$Counting;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 77
    nop

    .line 78
    invoke-virtual {v8}, Lcom/novagrab/dl/Frag2Mp4$Counting;->close()V

    .line 79
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    .line 80
    if-eqz p3, :cond_0

    .line 82
    :try_start_1
    iget-wide v6, p0, Lcom/novagrab/core/Mp4Mux$Result;->bytes:J

    iget-wide v8, p0, Lcom/novagrab/core/Mp4Mux$Result;->bytes:J

    invoke-interface {p3, v6, v7, v8, v9}, Lcom/novagrab/core/Mp4Mux$Progress;->update(JJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 84
    goto :goto_0

    .line 83
    :catchall_0
    move-exception p3

    .line 86
    :cond_0
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "frag2mp4 ok ms="

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    sub-long/2addr p1, v0

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " scan="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sub-long/2addr v4, v0

    invoke-virtual {p1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " v="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/novagrab/core/Mp4Mux$Result;->videoFragments:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/novagrab/core/Mp4Mux$Result;->audioFragments:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " bytes="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide p2, p0, Lcom/novagrab/core/Mp4Mux$Result;->bytes:J

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/novagrab/Diag;->log(Ljava/lang/String;)V

    .line 88
    return-object p0

    .line 70
    :catchall_1
    move-exception p0

    .line 72
    :try_start_2
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 74
    goto :goto_1

    .line 73
    :catchall_2
    move-exception p1

    .line 75
    :goto_1
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    .line 76
    throw p0

    .line 58
    :cond_1
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "empty track v="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget-object p0, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget-object p1, p1, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static copy([BII)[B
    .locals 2

    .line 692
    new-array v0, p2, [B

    .line 693
    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 694
    return-object v0
.end method

.method private static copySamples(Lcom/novagrab/dl/Frag2Mp4$In;Ljava/io/OutputStream;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 396
    new-instance v0, Ljava/io/RandomAccessFile;

    iget-object v1, p0, Lcom/novagrab/dl/Frag2Mp4$In;->path:Ljava/lang/String;

    const-string v2, "r"

    invoke-direct {v0, v1, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    const/high16 v1, 0x100000

    :try_start_0
    new-array v2, v1, [B

    .line 399
    nop

    .line 400
    iget-object p0, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v3, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 401
    iget-wide v6, v5, Lcom/novagrab/dl/Frag2Mp4$S;->off:J

    cmp-long v6, v6, v3

    if-ltz v6, :cond_1

    .line 404
    iget-wide v6, v5, Lcom/novagrab/dl/Frag2Mp4$S;->off:J

    sub-long/2addr v6, v3

    invoke-static {v0, v6, v7}, Lcom/novagrab/dl/Frag2Mp4;->skip(Ljava/io/RandomAccessFile;J)V

    .line 405
    iget-wide v3, v5, Lcom/novagrab/dl/Frag2Mp4$S;->off:J

    .line 406
    iget v5, v5, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    .line 407
    :goto_1
    if-lez v5, :cond_0

    .line 408
    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 409
    const/4 v7, 0x0

    invoke-virtual {v0, v2, v7, v6}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 410
    invoke-virtual {p1, v2, v7, v6}, Ljava/io/OutputStream;->write([BII)V

    .line 411
    sub-int/2addr v5, v6

    .line 412
    int-to-long v6, v6

    add-long/2addr v3, v6

    .line 413
    goto :goto_1

    .line 414
    :cond_0
    goto :goto_0

    .line 402
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "sample order"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 416
    :cond_2
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 417
    nop

    .line 418
    return-void

    .line 416
    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    .line 417
    throw p0
.end method

.method private static ctts(Ljava/util/List;)[B
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/novagrab/dl/Frag2Mp4$S;",
            ">;)[B"
        }
    .end annotation

    .line 556
    nop

    .line 557
    nop

    .line 558
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 559
    iget v6, v4, Lcom/novagrab/dl/Frag2Mp4$S;->cts:I

    if-eqz v6, :cond_1

    .line 560
    nop

    .line 561
    iget v2, v4, Lcom/novagrab/dl/Frag2Mp4$S;->cts:I

    if-gez v2, :cond_0

    .line 562
    move v2, v5

    move v3, v2

    goto :goto_1

    .line 561
    :cond_0
    move v2, v5

    .line 565
    :cond_1
    :goto_1
    goto :goto_0

    .line 566
    :cond_2
    const/4 v0, 0x0

    if-nez v2, :cond_3

    .line 567
    return-object v0

    .line 569
    :cond_3
    nop

    .line 570
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 571
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 572
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    .line 573
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v5

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    .line 574
    aget v7, v6, v5

    iget v8, v4, Lcom/novagrab/dl/Frag2Mp4$S;->cts:I

    if-ne v7, v8, :cond_4

    aget v7, v6, v1

    const v8, 0x7fffffff

    if-ge v7, v8, :cond_4

    .line 575
    add-int/lit8 v7, v7, 0x1

    aput v7, v6, v1

    .line 576
    goto :goto_2

    .line 579
    :cond_4
    iget v4, v4, Lcom/novagrab/dl/Frag2Mp4$S;->cts:I

    filled-new-array {v5, v4}, [I

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 580
    goto :goto_2

    .line 581
    :cond_5
    new-instance p0, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {p0, v0}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 582
    shl-int/lit8 v0, v3, 0x18

    int-to-long v3, v0

    invoke-virtual {p0, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 583
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    int-to-long v3, v0

    invoke-virtual {p0, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 584
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    .line 585
    aget v3, v2, v1

    int-to-long v3, v3

    invoke-virtual {p0, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 586
    aget v2, v2, v5

    int-to-long v2, v2

    invoke-virtual {p0, v2, v3}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 587
    goto :goto_3

    .line 588
    :cond_6
    const-string v0, "ctts"

    invoke-virtual {p0, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static dinf()[B
    .locals 7

    .line 636
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$W;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 637
    const-wide/16 v2, 0x1

    invoke-virtual {v0, v2, v3}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 638
    new-instance v4, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {v4, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 639
    const-wide/16 v5, 0x0

    invoke-virtual {v4, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 640
    invoke-virtual {v4, v2, v3}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 641
    const-string v1, "url "

    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object v0

    invoke-virtual {v4, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 642
    const-string v0, "dinf"

    invoke-virtual {v4, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method private static ftyp()[B
    .locals 4

    .line 646
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$W;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 647
    const-string v1, "isom"

    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->fourcc(Ljava/lang/String;)V

    .line 648
    const-wide/16 v2, 0x200

    invoke-virtual {v0, v2, v3}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 649
    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->fourcc(Ljava/lang/String;)V

    .line 650
    const-string v1, "iso2"

    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->fourcc(Ljava/lang/String;)V

    .line 651
    const-string v1, "avc1"

    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->fourcc(Ljava/lang/String;)V

    .line 652
    const-string v1, "mp41"

    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->fourcc(Ljava/lang/String;)V

    .line 653
    const-string v1, "ftyp"

    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object v0

    return-object v0
.end method

.method private static moov(Lcom/novagrab/dl/Frag2Mp4$In;Lcom/novagrab/dl/Frag2Mp4$In;[J[JJ)[B
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 435
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$W;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 436
    invoke-static {p4, p5}, Lcom/novagrab/dl/Frag2Mp4;->mvhd(J)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 437
    const/4 v1, 0x1

    invoke-static {p0, p2, p4, p5, v1}, Lcom/novagrab/dl/Frag2Mp4;->trak(Lcom/novagrab/dl/Frag2Mp4$In;[JJI)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 438
    const/4 p0, 0x2

    invoke-static {p1, p3, p4, p5, p0}, Lcom/novagrab/dl/Frag2Mp4;->trak(Lcom/novagrab/dl/Frag2Mp4$In;[JJI)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 439
    const-string p0, "moov"

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static ms(JI)J
    .locals 2

    .line 659
    if-lez p2, :cond_0

    const-wide/16 v0, 0x3e8

    mul-long/2addr p0, v0

    int-to-long v0, p2

    div-long/2addr p0, v0

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x0

    :goto_0
    return-wide p0
.end method

.method private static mvhd(J)[B
    .locals 7

    .line 613
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$W;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 614
    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 615
    invoke-virtual {v0, v1, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 616
    invoke-virtual {v0, v1, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 617
    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 618
    invoke-virtual {v0, p0, p1}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 619
    const-wide/32 p0, 0x10000

    invoke-virtual {v0, p0, p1}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 620
    const/16 p0, 0x100

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->u16(I)V

    .line 621
    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->u16(I)V

    .line 622
    invoke-virtual {v0, v1, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 623
    invoke-virtual {v0, v1, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 624
    const/16 p1, 0x9

    new-array v3, p1, [I

    fill-array-data v3, :array_0

    .line 625
    move v4, p0

    :goto_0
    if-ge v4, p1, :cond_0

    aget v5, v3, v4

    .line 626
    int-to-long v5, v5

    invoke-virtual {v0, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 625
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 628
    :cond_0
    nop

    :goto_1
    const/4 p1, 0x6

    if-ge p0, p1, :cond_1

    .line 629
    invoke-virtual {v0, v1, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 628
    add-int/lit8 p0, p0, 0x1

    goto :goto_1

    .line 631
    :cond_1
    const-wide/16 p0, 0x3

    invoke-virtual {v0, p0, p1}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 632
    const-string p0, "mvhd"

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0

    nop

    :array_0
    .array-data 4
        0x10000
        0x0
        0x0
        0x0
        0x10000
        0x0
        0x0
        0x0
        0x40000000    # 2.0f
    .end array-data
.end method

.method private static parseMoof([BJLcom/novagrab/dl/Frag2Mp4$In;)V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 220
    const/16 v0, 0x8

    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/novagrab/dl/Frag2Mp4;->children([BII)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    .line 221
    const/4 v2, 0x0

    aget-wide v3, v1, v2

    long-to-int v3, v3

    invoke-static {p0, v3}, Lcom/novagrab/dl/Frag2Mp4;->type([BI)Ljava/lang/String;

    move-result-object v3

    const-string v4, "traf"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 222
    goto :goto_0

    .line 224
    :cond_0
    aget-wide v2, v1, v2

    long-to-int v5, v2

    const/4 v2, 0x1

    aget-wide v1, v1, v2

    long-to-int v6, v1

    move-object v4, p0

    move-wide v7, p1

    move-object v9, p3

    invoke-static/range {v4 .. v9}, Lcom/novagrab/dl/Frag2Mp4;->parseTraf([BIIJLcom/novagrab/dl/Frag2Mp4$In;)V

    .line 225
    goto :goto_0

    .line 226
    :cond_1
    return-void
.end method

.method private static parseMoov([BLcom/novagrab/dl/Frag2Mp4$In;Z)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 146
    const/16 v0, 0x8

    array-length v1, p0

    invoke-static {p0, v0, v1}, Lcom/novagrab/dl/Frag2Mp4;->children([BII)Ljava/util/List;

    move-result-object v0

    .line 147
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    .line 148
    const/4 v2, 0x0

    aget-wide v3, v1, v2

    long-to-int v3, v3

    invoke-static {p0, v3}, Lcom/novagrab/dl/Frag2Mp4;->type([BI)Ljava/lang/String;

    move-result-object v3

    .line 149
    const-string v4, "trak"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 150
    aget-wide v2, v1, v2

    long-to-int v2, v2

    const/4 v3, 0x1

    aget-wide v3, v1, v3

    long-to-int v1, v3

    invoke-static {p0, v2, v1, p1, p2}, Lcom/novagrab/dl/Frag2Mp4;->parseTrak([BIILcom/novagrab/dl/Frag2Mp4$In;Z)V

    .line 152
    :cond_0
    goto :goto_0

    .line 153
    :cond_1
    return-void
.end method

.method private static parseTraf([BIIJLcom/novagrab/dl/Frag2Mp4$In;)V
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 230
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p5

    add-int v3, v1, p2

    .line 231
    nop

    .line 232
    nop

    .line 233
    nop

    .line 234
    nop

    .line 235
    nop

    .line 236
    int-to-long v4, v1

    add-long v4, p3, v4

    .line 237
    add-int/lit8 v1, v1, 0x8

    invoke-static {v0, v1, v3}, Lcom/novagrab/dl/Frag2Mp4;->children([BII)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v6, -0x1

    const/4 v3, 0x0

    move v10, v3

    move v11, v10

    move v12, v11

    move-wide v8, v6

    move-wide v6, v4

    move-wide/from16 v4, p3

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [J

    .line 238
    aget-wide v14, v13, v3

    long-to-int v14, v14

    invoke-static {v0, v14}, Lcom/novagrab/dl/Frag2Mp4;->type([BI)Ljava/lang/String;

    move-result-object v14

    .line 239
    const-string v15, "tfhd"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    const v16, 0xffffff

    if-eqz v15, :cond_6

    .line 240
    aget-wide v8, v13, v3

    long-to-int v8, v8

    add-int/lit8 v8, v8, 0x8

    .line 241
    invoke-static {v0, v8}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v13

    long-to-int v9, v13

    and-int v9, v9, v16

    .line 242
    add-int/lit8 v13, v8, 0x4

    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v13

    .line 243
    add-int/lit8 v8, v8, 0x8

    .line 244
    and-int/lit8 v15, v9, 0x1

    if-eqz v15, :cond_0

    .line 245
    invoke-static {v0, v8}, Lcom/novagrab/dl/Frag2Mp4;->u64([BI)J

    move-result-wide v4

    .line 246
    add-int/lit8 v8, v8, 0x8

    .line 248
    :cond_0
    and-int/lit8 v15, v9, 0x2

    if-eqz v15, :cond_1

    .line 249
    add-int/lit8 v8, v8, 0x4

    .line 251
    :cond_1
    and-int/lit8 v15, v9, 0x8

    if-eqz v15, :cond_2

    .line 252
    move-wide/from16 p2, v4

    invoke-static {v0, v8}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v3

    long-to-int v11, v3

    .line 253
    add-int/lit8 v8, v8, 0x4

    goto :goto_1

    .line 251
    :cond_2
    move-wide/from16 p2, v4

    .line 255
    :goto_1
    and-int/lit8 v3, v9, 0x10

    if-eqz v3, :cond_3

    .line 256
    invoke-static {v0, v8}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v3

    long-to-int v12, v3

    .line 257
    add-int/lit8 v8, v8, 0x4

    .line 259
    :cond_3
    and-int/lit8 v3, v9, 0x20

    if-eqz v3, :cond_4

    .line 260
    invoke-static {v0, v8}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v3

    long-to-int v10, v3

    .line 262
    :cond_4
    iget-wide v3, v2, Lcom/novagrab/dl/Frag2Mp4$In;->trackId:J

    cmp-long v3, v13, v3

    if-eqz v3, :cond_5

    .line 263
    return-void

    .line 265
    :cond_5
    move-wide/from16 v4, p2

    move-object/from16 p1, v1

    move-wide v8, v13

    goto/16 :goto_9

    :cond_6
    const-string v3, "trun"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_13

    .line 266
    iget-wide v14, v2, Lcom/novagrab/dl/Frag2Mp4$In;->trackId:J

    cmp-long v3, v8, v14

    if-eqz v3, :cond_7

    .line 267
    const/4 v3, 0x0

    goto/16 :goto_0

    .line 269
    :cond_7
    const/4 v3, 0x0

    aget-wide v13, v13, v3

    long-to-int v13, v13

    add-int/lit8 v13, v13, 0x8

    .line 270
    aget-byte v14, v0, v13

    .line 271
    move-wide/from16 p1, v4

    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v3

    long-to-int v3, v3

    and-int v3, v3, v16

    .line 272
    add-int/lit8 v4, v13, 0x4

    invoke-static {v0, v4}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v4

    .line 273
    add-int/lit8 v13, v13, 0x8

    .line 274
    nop

    .line 275
    and-int/lit8 v15, v3, 0x1

    if-eqz v15, :cond_8

    .line 276
    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v6

    long-to-int v6, v6

    int-to-long v6, v6

    move-wide/from16 v15, p1

    add-long/2addr v6, v15

    .line 277
    add-int/lit8 v13, v13, 0x4

    goto :goto_2

    .line 275
    :cond_8
    move-wide/from16 v15, p1

    .line 279
    :goto_2
    nop

    .line 280
    and-int/lit8 v17, v3, 0x4

    if-eqz v17, :cond_9

    .line 281
    move-wide/from16 p1, v6

    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v6

    long-to-int v6, v6

    .line 282
    add-int/lit8 v13, v13, 0x4

    goto :goto_3

    .line 280
    :cond_9
    move-wide/from16 p1, v6

    move v6, v10

    .line 284
    :goto_3
    nop

    .line 285
    const-wide/16 v18, 0x0

    move-wide/from16 v20, v8

    move-wide/from16 v22, v18

    move-wide/from16 v7, p1

    :goto_4
    cmp-long v9, v22, v4

    if-gez v9, :cond_12

    .line 286
    new-instance v9, Lcom/novagrab/dl/Frag2Mp4$S;

    move-object/from16 p1, v1

    const/4 v1, 0x0

    invoke-direct {v9, v1}, Lcom/novagrab/dl/Frag2Mp4$S;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 287
    cmp-long v1, v22, v18

    const/high16 v24, 0x10000

    const/16 v25, 0x1

    if-nez v1, :cond_b

    if-eqz v17, :cond_b

    .line 288
    and-int v1, v6, v24

    if-nez v1, :cond_a

    move/from16 v1, v25

    goto :goto_5

    :cond_a
    const/4 v1, 0x0

    :goto_5
    iput-boolean v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->sync:Z

    move-wide/from16 v26, v4

    goto :goto_8

    .line 290
    :cond_b
    nop

    .line 291
    and-int/lit16 v1, v3, 0x400

    if-eqz v1, :cond_c

    .line 292
    move-wide/from16 v26, v4

    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v4

    long-to-int v1, v4

    .line 293
    add-int/lit8 v13, v13, 0x4

    goto :goto_6

    .line 291
    :cond_c
    move-wide/from16 v26, v4

    move v1, v10

    .line 295
    :goto_6
    and-int v1, v1, v24

    if-nez v1, :cond_d

    move/from16 v1, v25

    goto :goto_7

    :cond_d
    const/4 v1, 0x0

    :goto_7
    iput-boolean v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->sync:Z

    .line 297
    :goto_8
    iput v11, v9, Lcom/novagrab/dl/Frag2Mp4$S;->dur:I

    .line 298
    and-int/lit16 v1, v3, 0x100

    if-eqz v1, :cond_e

    .line 299
    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v4

    long-to-int v1, v4

    iput v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->dur:I

    .line 300
    add-int/lit8 v13, v13, 0x4

    .line 302
    :cond_e
    iput v12, v9, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    .line 303
    and-int/lit16 v1, v3, 0x200

    if-eqz v1, :cond_f

    .line 304
    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v4

    long-to-int v1, v4

    iput v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    .line 305
    add-int/lit8 v13, v13, 0x4

    .line 307
    :cond_f
    and-int/lit16 v1, v3, 0x800

    if-eqz v1, :cond_10

    .line 308
    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v4

    long-to-int v1, v4

    iput v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->cts:I

    .line 309
    add-int/lit8 v13, v13, 0x4

    .line 311
    :cond_10
    iget v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    if-lez v1, :cond_11

    iget v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->dur:I

    if-ltz v1, :cond_11

    .line 314
    iput-wide v7, v9, Lcom/novagrab/dl/Frag2Mp4$S;->off:J

    .line 315
    iget v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    int-to-long v4, v1

    add-long/2addr v7, v4

    .line 316
    iget-object v1, v2, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 317
    iget-wide v4, v2, Lcom/novagrab/dl/Frag2Mp4$In;->duration:J

    iget v1, v9, Lcom/novagrab/dl/Frag2Mp4$S;->dur:I

    int-to-long v0, v1

    add-long/2addr v4, v0

    iput-wide v4, v2, Lcom/novagrab/dl/Frag2Mp4$In;->duration:J

    .line 285
    const-wide/16 v0, 0x1

    add-long v22, v22, v0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v4, v26

    goto/16 :goto_4

    .line 312
    :cond_11
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "bad sample size="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v9, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " dur="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, v9, Lcom/novagrab/dl/Frag2Mp4$S;->dur:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 319
    :cond_12
    move-object/from16 p1, v1

    .line 320
    move-wide v6, v7

    move-wide v4, v15

    move-wide/from16 v8, v20

    goto :goto_9

    :cond_13
    move-object/from16 p1, v1

    move-wide v15, v4

    move-wide/from16 v20, v8

    const-string v0, "tfdt"

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 323
    :goto_9
    const/4 v3, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    goto/16 :goto_0

    .line 324
    :cond_14
    return-void
.end method

.method private static parseTrak([BIILcom/novagrab/dl/Frag2Mp4$In;Z)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 157
    move-object/from16 v0, p0

    move-object/from16 v1, p3

    add-int/lit8 v2, p1, 0x8

    add-int v3, p1, p2

    invoke-static {v0, v2, v3}, Lcom/novagrab/dl/Frag2Mp4;->children([BII)Ljava/util/List;

    move-result-object v2

    .line 158
    nop

    .line 159
    nop

    .line 160
    nop

    .line 161
    nop

    .line 162
    nop

    .line 163
    nop

    .line 164
    nop

    .line 165
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move-object v4, v3

    move-object v5, v4

    move-object v6, v5

    move-object v7, v6

    move-object v8, v7

    move-object v9, v8

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/16 v13, 0x8

    if-eqz v10, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    .line 166
    aget-wide v14, v10, v12

    long-to-int v14, v14

    invoke-static {v0, v14}, Lcom/novagrab/dl/Frag2Mp4;->type([BI)Ljava/lang/String;

    move-result-object v14

    .line 167
    const-string v15, "tkhd"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_0

    .line 168
    aget-wide v12, v10, v12

    long-to-int v3, v12

    aget-wide v10, v10, v11

    long-to-int v10, v10

    invoke-static {v0, v3, v10}, Lcom/novagrab/dl/Frag2Mp4;->copy([BII)[B

    move-result-object v3

    goto/16 :goto_8

    .line 169
    :cond_0
    const-string v15, "edts"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_1

    move-object v15, v9

    goto/16 :goto_7

    .line 171
    :cond_1
    const-string v15, "mdia"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d

    .line 172
    aget-wide v14, v10, v12

    long-to-int v12, v14

    add-int/2addr v12, v13

    long-to-int v14, v14

    move-object v15, v9

    aget-wide v9, v10, v11

    long-to-int v9, v9

    add-int/2addr v14, v9

    invoke-static {v0, v12, v14}, Lcom/novagrab/dl/Frag2Mp4;->children([BII)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    .line 173
    const/4 v12, 0x0

    aget-wide v13, v10, v12

    long-to-int v13, v13

    invoke-static {v0, v13}, Lcom/novagrab/dl/Frag2Mp4;->type([BI)Ljava/lang/String;

    move-result-object v13

    .line 174
    const-string v14, "mdhd"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_2

    .line 175
    aget-wide v13, v10, v12

    long-to-int v4, v13

    aget-wide v13, v10, v11

    long-to-int v10, v13

    invoke-static {v0, v4, v10}, Lcom/novagrab/dl/Frag2Mp4;->copy([BII)[B

    move-result-object v4

    goto/16 :goto_6

    .line 176
    :cond_2
    const-string v14, "hdlr"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3

    .line 177
    aget-wide v6, v10, v12

    long-to-int v6, v6

    aget-wide v13, v10, v11

    long-to-int v7, v13

    invoke-static {v0, v6, v7}, Lcom/novagrab/dl/Frag2Mp4;->copy([BII)[B

    move-result-object v6

    .line 178
    aget-wide v13, v10, v12

    long-to-int v7, v13

    add-int/lit8 v7, v7, 0x10

    invoke-static {v0, v7}, Lcom/novagrab/dl/Frag2Mp4;->str([BI)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v18, v7

    move-object v7, v6

    move-object/from16 v6, v18

    goto/16 :goto_6

    .line 179
    :cond_3
    const-string v14, "minf"

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b

    .line 180
    aget-wide v13, v10, v12

    long-to-int v12, v13

    const/16 v16, 0x8

    add-int/lit8 v12, v12, 0x8

    long-to-int v13, v13

    move-object/from16 v16, v4

    move-object v14, v5

    aget-wide v4, v10, v11

    long-to-int v4, v4

    add-int/2addr v13, v4

    invoke-static {v0, v12, v13}, Lcom/novagrab/dl/Frag2Mp4;->children([BII)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, v14

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    .line 181
    const/4 v12, 0x0

    aget-wide v13, v10, v12

    long-to-int v12, v13

    invoke-static {v0, v12}, Lcom/novagrab/dl/Frag2Mp4;->type([BI)Ljava/lang/String;

    move-result-object v12

    .line 182
    const-string v13, "vmhd"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_8

    const-string v13, "smhd"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_4

    move-object/from16 v17, v4

    move-object v14, v5

    goto/16 :goto_4

    .line 184
    :cond_4
    const-string v13, "dinf"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    .line 185
    const/4 v13, 0x0

    aget-wide v14, v10, v13

    long-to-int v12, v14

    aget-wide v14, v10, v11

    long-to-int v10, v14

    invoke-static {v0, v12, v10}, Lcom/novagrab/dl/Frag2Mp4;->copy([BII)[B

    move-result-object v10

    move-object/from16 v17, v4

    move-object v15, v10

    goto :goto_5

    .line 186
    :cond_5
    const/4 v13, 0x0

    const-string v14, "stbl"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    .line 187
    aget-wide v11, v10, v13

    long-to-int v13, v11

    const/16 v14, 0x8

    add-int/2addr v13, v14

    long-to-int v11, v11

    move-object/from16 v17, v4

    move-object v14, v5

    const/4 v12, 0x1

    aget-wide v4, v10, v12

    long-to-int v4, v4

    add-int/2addr v11, v4

    invoke-static {v0, v13, v11}, Lcom/novagrab/dl/Frag2Mp4;->children([BII)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, v14

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    .line 188
    const/4 v11, 0x0

    aget-wide v12, v10, v11

    long-to-int v12, v12

    invoke-static {v0, v12}, Lcom/novagrab/dl/Frag2Mp4;->type([BI)Ljava/lang/String;

    move-result-object v12

    const-string v13, "stsd"

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    .line 189
    aget-wide v12, v10, v11

    long-to-int v5, v12

    const/4 v11, 0x1

    aget-wide v12, v10, v11

    long-to-int v10, v12

    invoke-static {v0, v5, v10}, Lcom/novagrab/dl/Frag2Mp4;->copy([BII)[B

    move-result-object v5

    .line 191
    :cond_6
    goto :goto_3

    .line 186
    :cond_7
    move-object/from16 v17, v4

    move-object v14, v5

    goto :goto_5

    .line 182
    :cond_8
    move-object/from16 v17, v4

    move-object v14, v5

    .line 183
    :goto_4
    const/4 v4, 0x0

    aget-wide v11, v10, v4

    long-to-int v4, v11

    const/4 v5, 0x1

    aget-wide v10, v10, v5

    long-to-int v5, v10

    invoke-static {v0, v4, v5}, Lcom/novagrab/dl/Frag2Mp4;->copy([BII)[B

    move-result-object v4

    move-object v8, v4

    move-object v5, v14

    .line 193
    :cond_9
    :goto_5
    move-object/from16 v4, v17

    const/4 v11, 0x1

    goto/16 :goto_2

    .line 180
    :cond_a
    move-object v14, v5

    move-object/from16 v4, v16

    goto :goto_6

    .line 179
    :cond_b
    move-object/from16 v16, v4

    move-object v14, v5

    .line 195
    :goto_6
    const/4 v11, 0x1

    const/16 v13, 0x8

    goto/16 :goto_1

    .line 172
    :cond_c
    move-object/from16 v16, v4

    move-object v14, v5

    move-object v9, v15

    goto :goto_8

    .line 171
    :cond_d
    move-object v15, v9

    .line 197
    :goto_7
    move-object v9, v15

    :goto_8
    goto/16 :goto_0

    .line 198
    :cond_e
    move-object v15, v9

    if-eqz v3, :cond_13

    if-eqz v4, :cond_13

    if-nez v5, :cond_f

    goto :goto_b

    .line 201
    :cond_f
    const-string v0, "vide"

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 202
    move/from16 v2, p4

    if-eq v0, v2, :cond_10

    .line 203
    return-void

    .line 205
    :cond_10
    iput-object v3, v1, Lcom/novagrab/dl/Frag2Mp4$In;->tkhd:[B

    .line 206
    iput-object v4, v1, Lcom/novagrab/dl/Frag2Mp4$In;->mdhd:[B

    .line 207
    iput-object v7, v1, Lcom/novagrab/dl/Frag2Mp4$In;->hdlr:[B

    .line 208
    iput-object v8, v1, Lcom/novagrab/dl/Frag2Mp4$In;->mhd:[B

    .line 209
    move-object v9, v15

    iput-object v9, v1, Lcom/novagrab/dl/Frag2Mp4$In;->dinf:[B

    .line 210
    iput-object v5, v1, Lcom/novagrab/dl/Frag2Mp4$In;->stsd:[B

    .line 211
    const/16 v0, 0x8

    new-array v2, v0, [B

    .line 212
    const/4 v5, 0x0

    invoke-static {v3, v5, v2, v5, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 213
    aget-byte v2, v3, v0

    .line 214
    const/16 v0, 0x1c

    const/16 v5, 0x14

    const/4 v6, 0x1

    if-ne v2, v6, :cond_11

    invoke-static {v3, v0}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v2

    goto :goto_9

    :cond_11
    invoke-static {v3, v5}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v2

    :goto_9
    iput-wide v2, v1, Lcom/novagrab/dl/Frag2Mp4$In;->trackId:J

    .line 215
    const/16 v2, 0x8

    aget-byte v2, v4, v2

    if-ne v2, v6, :cond_12

    goto :goto_a

    :cond_12
    move v0, v5

    .line 216
    :goto_a
    invoke-static {v4, v0}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v2

    long-to-int v0, v2

    iput v0, v1, Lcom/novagrab/dl/Frag2Mp4$In;->timescale:I

    .line 217
    return-void

    .line 199
    :cond_13
    :goto_b
    return-void
.end method

.method private static put32([BIJ)V
    .locals 3

    .line 677
    const/16 v0, 0x18

    shr-long v0, p2, v0

    long-to-int v0, v0

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    .line 678
    add-int/lit8 v0, p1, 0x1

    const/16 v1, 0x10

    shr-long v1, p2, v1

    long-to-int v1, v1

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 679
    add-int/lit8 v0, p1, 0x2

    const/16 v1, 0x8

    shr-long v1, p2, v1

    long-to-int v1, v1

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    .line 680
    add-int/lit8 p1, p1, 0x3

    long-to-int p2, p2

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    .line 681
    return-void
.end method

.method private static put64([BIJ)V
    .locals 2

    .line 672
    const/16 v0, 0x20

    ushr-long v0, p2, v0

    invoke-static {p0, p1, v0, v1}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 673
    add-int/lit8 p1, p1, 0x4

    const-wide v0, 0xffffffffL

    and-long/2addr p2, v0

    invoke-static {p0, p1, p2, p3}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 674
    return-void
.end method

.method private static scan(Ljava/io/File;Z)Lcom/novagrab/dl/Frag2Mp4$In;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 94
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    :try_start_0
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$In;

    const/4 v3, 0x0

    invoke-direct {v0, v3}, Lcom/novagrab/dl/Frag2Mp4$In;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 97
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/novagrab/dl/Frag2Mp4$In;->path:Ljava/lang/String;

    .line 98
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    iput-wide v3, v0, Lcom/novagrab/dl/Frag2Mp4$In;->len:J

    .line 99
    const/4 v3, 0x1

    new-array v3, v3, [J

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    aput-wide v5, v3, v4

    .line 100
    const/16 v3, 0x10

    new-array v7, v3, [B

    .line 101
    nop

    .line 102
    nop

    .line 103
    nop

    .line 104
    iget-wide v8, v0, Lcom/novagrab/dl/Frag2Mp4$In;->len:J

    move-wide v10, v5

    .line 105
    :goto_0
    const-wide/16 v12, 0x8

    add-long/2addr v12, v10

    cmp-long v12, v12, v8

    if-gtz v12, :cond_5

    .line 106
    invoke-virtual {v1, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 107
    const/16 v12, 0x8

    invoke-virtual {v1, v7, v4, v12}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 108
    invoke-static {v7, v4}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v13

    .line 109
    new-instance v15, Ljava/lang/String;

    const-string v3, "US-ASCII"

    const/4 v4, 0x4

    invoke-direct {v15, v7, v4, v4, v3}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 110
    nop

    .line 111
    const-wide/16 v3, 0x1

    cmp-long v3, v13, v3

    if-nez v3, :cond_0

    .line 112
    invoke-virtual {v1, v7, v12, v12}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 113
    invoke-static {v7, v12}, Lcom/novagrab/dl/Frag2Mp4;->u64([BI)J

    move-result-wide v13

    .line 114
    const/16 v12, 0x10

    goto :goto_1

    .line 115
    :cond_0
    cmp-long v3, v13, v5

    if-nez v3, :cond_1

    .line 116
    sub-long v13, v8, v10

    .line 118
    :cond_1
    :goto_1
    int-to-long v3, v12

    cmp-long v3, v13, v3

    if-ltz v3, :cond_5

    add-long v3, v10, v13

    cmp-long v12, v3, v8

    if-lez v12, :cond_2

    .line 119
    goto :goto_4

    .line 121
    :cond_2
    const-string v12, "moov"

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    .line 122
    long-to-int v12, v13

    new-array v12, v12, [B

    .line 123
    invoke-virtual {v1, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 124
    invoke-virtual {v1, v12}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 125
    move/from16 v10, p1

    invoke-static {v12, v0, v10}, Lcom/novagrab/dl/Frag2Mp4;->parseMoov([BLcom/novagrab/dl/Frag2Mp4$In;Z)V

    goto :goto_2

    .line 126
    :cond_3
    const-string v12, "moof"

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_4

    .line 127
    nop

    .line 128
    nop

    .line 129
    long-to-int v12, v13

    new-array v12, v12, [B

    .line 130
    invoke-virtual {v1, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 131
    invoke-virtual {v1, v12}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 132
    invoke-static {v12, v10, v11, v0}, Lcom/novagrab/dl/Frag2Mp4;->parseMoof([BJLcom/novagrab/dl/Frag2Mp4$In;)V

    goto :goto_3

    .line 126
    :cond_4
    :goto_2
    nop

    .line 134
    :goto_3
    nop

    .line 135
    move-wide v10, v3

    const/16 v3, 0x10

    const/4 v4, 0x0

    goto :goto_0

    .line 136
    :cond_5
    :goto_4
    iget-wide v3, v0, Lcom/novagrab/dl/Frag2Mp4$In;->trackId:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v3, v3, v5

    if-ltz v3, :cond_6

    .line 139
    nop

    .line 141
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 139
    return-object v0

    .line 137
    :cond_6
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no track in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 141
    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    .line 142
    throw v0
.end method

.method private static skip(Ljava/io/RandomAccessFile;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 421
    nop

    :goto_0
    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_1

    .line 422
    const-wide/32 v2, 0x7fffffff

    invoke-static {p1, p2, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {p0, v2}, Ljava/io/RandomAccessFile;->skipBytes(I)I

    move-result v2

    int-to-long v2, v2

    .line 423
    cmp-long v0, v2, v0

    if-gtz v0, :cond_0

    .line 425
    const-wide/32 v0, 0x10000

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    new-array v1, v0, [B

    .line 426
    invoke-virtual {p0, v1}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 427
    int-to-long v0, v0

    sub-long/2addr p1, v0

    .line 428
    goto :goto_1

    .line 429
    :cond_0
    sub-long/2addr p1, v2

    .line 431
    :goto_1
    goto :goto_0

    .line 432
    :cond_1
    return-void
.end method

.method private static stbl(Lcom/novagrab/dl/Frag2Mp4$In;[J)[B
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 484
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$W;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 485
    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->stsd:[B

    invoke-virtual {v0, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 486
    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-static {v2}, Lcom/novagrab/dl/Frag2Mp4;->stts(Ljava/util/List;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 487
    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-static {v2}, Lcom/novagrab/dl/Frag2Mp4;->ctts(Ljava/util/List;)[B

    move-result-object v2

    .line 488
    if-eqz v2, :cond_0

    .line 489
    invoke-virtual {v0, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 491
    :cond_0
    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-static {v2}, Lcom/novagrab/dl/Frag2Mp4;->stss(Ljava/util/List;)[B

    move-result-object v2

    .line 492
    if-eqz v2, :cond_1

    .line 493
    invoke-virtual {v0, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 495
    :cond_1
    new-instance v2, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {v2, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 496
    const-wide/16 v3, 0x0

    invoke-virtual {v2, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 497
    const-wide/16 v5, 0x1

    invoke-virtual {v2, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 498
    invoke-virtual {v2, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 499
    invoke-virtual {v2, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 500
    invoke-virtual {v2, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 501
    const-string v5, "stsc"

    invoke-virtual {v2, v5}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 503
    new-instance v2, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {v2, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 504
    invoke-virtual {v2, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 505
    invoke-virtual {v2, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 506
    iget-object v5, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    int-to-long v5, v5

    invoke-virtual {v2, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 507
    iget-object p0, p0, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 508
    iget v5, v5, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    int-to-long v5, v5

    invoke-virtual {v2, v5, v6}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 509
    goto :goto_0

    .line 510
    :cond_2
    const-string p0, "stsz"

    invoke-virtual {v2, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 512
    nop

    .line 513
    array-length p0, p1

    const/4 v2, 0x0

    move v5, v2

    :goto_1
    if-ge v5, p0, :cond_4

    aget-wide v6, p1, v5

    .line 514
    const-wide v8, 0xffffffffL

    cmp-long v6, v6, v8

    if-lez v6, :cond_3

    .line 515
    nop

    .line 516
    const/4 p0, 0x1

    goto :goto_2

    .line 513
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    move p0, v2

    .line 519
    :goto_2
    new-instance v5, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {v5, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 520
    invoke-virtual {v5, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 521
    array-length v1, p1

    int-to-long v3, v1

    invoke-virtual {v5, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 522
    array-length v1, p1

    :goto_3
    if-ge v2, v1, :cond_6

    aget-wide v3, p1, v2

    .line 523
    if-eqz p0, :cond_5

    .line 524
    invoke-virtual {v5, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u64(J)V

    goto :goto_4

    .line 526
    :cond_5
    invoke-virtual {v5, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 522
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 529
    :cond_6
    if-eqz p0, :cond_7

    const-string p0, "co64"

    goto :goto_5

    :cond_7
    const-string p0, "stco"

    :goto_5
    invoke-virtual {v5, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 530
    const-string p0, "stbl"

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static str([BI)Ljava/lang/String;
    .locals 3

    .line 684
    new-instance v0, Ljava/lang/String;

    const-string v1, "US-ASCII"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    const/4 v2, 0x4

    invoke-direct {v0, p0, p1, v2, v1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0
.end method

.method private static stss(Ljava/util/List;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/novagrab/dl/Frag2Mp4$S;",
            ">;)[B"
        }
    .end annotation

    .line 592
    nop

    .line 593
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 594
    iget-boolean v3, v3, Lcom/novagrab/dl/Frag2Mp4$S;->sync:Z

    if-eqz v3, :cond_0

    .line 595
    add-int/lit8 v2, v2, 0x1

    .line 597
    :cond_0
    goto :goto_0

    .line 598
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v3, 0x0

    if-ne v2, v0, :cond_2

    .line 599
    return-object v3

    .line 601
    :cond_2
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {v0, v3}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 602
    const-wide/16 v3, 0x0

    invoke-virtual {v0, v3, v4}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 603
    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 604
    nop

    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 605
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/novagrab/dl/Frag2Mp4$S;

    iget-boolean v2, v2, Lcom/novagrab/dl/Frag2Mp4$S;->sync:Z

    if-eqz v2, :cond_3

    .line 606
    add-int/lit8 v2, v1, 0x1

    int-to-long v2, v2

    invoke-virtual {v0, v2, v3}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 604
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 609
    :cond_4
    const-string p0, "stss"

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static stts(Ljava/util/List;)[B
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/novagrab/dl/Frag2Mp4$S;",
            ">;)[B"
        }
    .end annotation

    .line 534
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 535
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 536
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    .line 537
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [I

    .line 538
    aget v5, v4, v3

    iget v6, v1, Lcom/novagrab/dl/Frag2Mp4$S;->dur:I

    if-ne v5, v6, :cond_0

    aget v5, v4, v2

    const v6, 0x7fffffff

    if-ge v5, v6, :cond_0

    .line 539
    add-int/lit8 v5, v5, 0x1

    aput v5, v4, v2

    .line 540
    goto :goto_0

    .line 543
    :cond_0
    iget v1, v1, Lcom/novagrab/dl/Frag2Mp4$S;->dur:I

    filled-new-array {v3, v1}, [I

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 544
    goto :goto_0

    .line 545
    :cond_1
    new-instance p0, Lcom/novagrab/dl/Frag2Mp4$W;

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 546
    const-wide/16 v4, 0x0

    invoke-virtual {p0, v4, v5}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 547
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    int-to-long v4, v1

    invoke-virtual {p0, v4, v5}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 548
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 549
    aget v4, v1, v2

    int-to-long v4, v4

    invoke-virtual {p0, v4, v5}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 550
    aget v1, v1, v3

    int-to-long v4, v1

    invoke-virtual {p0, v4, v5}, Lcom/novagrab/dl/Frag2Mp4$W;->u32(J)V

    .line 551
    goto :goto_1

    .line 552
    :cond_2
    const-string v0, "stts"

    invoke-virtual {p0, v0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static trak(Lcom/novagrab/dl/Frag2Mp4$In;[JJI)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 443
    new-instance v0, Lcom/novagrab/dl/Frag2Mp4$W;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 444
    iget-object v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->tkhd:[B

    invoke-virtual {v2}, [B->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 445
    const/16 v3, 0x8

    aget-byte v4, v2, v3

    .line 446
    const/16 v5, 0x1c

    const/4 v6, 0x1

    if-ne v4, v6, :cond_0

    .line 447
    int-to-long v7, p4

    invoke-static {v2, v5, v7, v8}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 448
    const/16 p4, 0x24

    invoke-static {v2, p4, p2, p3}, Lcom/novagrab/dl/Frag2Mp4;->put64([BIJ)V

    goto :goto_0

    .line 450
    :cond_0
    const/16 v4, 0x14

    int-to-long v7, p4

    invoke-static {v2, v4, v7, v8}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 451
    invoke-static {v2, v5, p2, p3}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 453
    :goto_0
    invoke-virtual {v0, v2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 455
    iget-object p2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->mdhd:[B

    invoke-virtual {p2}, [B->clone()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    .line 456
    aget-byte p3, p2, v3

    .line 457
    if-ne p3, v6, :cond_1

    .line 458
    const/16 p3, 0x20

    iget-wide v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->duration:J

    invoke-static {p2, p3, v2, v3}, Lcom/novagrab/dl/Frag2Mp4;->put64([BIJ)V

    goto :goto_1

    .line 460
    :cond_1
    const/16 p3, 0x18

    iget-wide v2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->duration:J

    invoke-static {p2, p3, v2, v3}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 463
    :goto_1
    new-instance p3, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {p3, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 464
    invoke-virtual {p3, p2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 465
    iget-object p2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->hdlr:[B

    if-eqz p2, :cond_2

    .line 466
    iget-object p2, p0, Lcom/novagrab/dl/Frag2Mp4$In;->hdlr:[B

    invoke-virtual {p3, p2}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 468
    :cond_2
    new-instance p2, Lcom/novagrab/dl/Frag2Mp4$W;

    invoke-direct {p2, v1}, Lcom/novagrab/dl/Frag2Mp4$W;-><init>(Lcom/novagrab/dl/Frag2Mp4$1;)V

    .line 469
    iget-object p4, p0, Lcom/novagrab/dl/Frag2Mp4$In;->mhd:[B

    if-eqz p4, :cond_3

    .line 470
    iget-object p4, p0, Lcom/novagrab/dl/Frag2Mp4$In;->mhd:[B

    invoke-virtual {p2, p4}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 472
    :cond_3
    iget-object p4, p0, Lcom/novagrab/dl/Frag2Mp4$In;->dinf:[B

    if-eqz p4, :cond_4

    .line 473
    iget-object p4, p0, Lcom/novagrab/dl/Frag2Mp4$In;->dinf:[B

    invoke-virtual {p2, p4}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    goto :goto_2

    .line 475
    :cond_4
    invoke-static {}, Lcom/novagrab/dl/Frag2Mp4;->dinf()[B

    move-result-object p4

    invoke-virtual {p2, p4}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 477
    :goto_2
    invoke-static {p0, p1}, Lcom/novagrab/dl/Frag2Mp4;->stbl(Lcom/novagrab/dl/Frag2Mp4$In;[J)[B

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 478
    const-string p0, "minf"

    invoke-virtual {p2, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {p3, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 479
    const-string p0, "mdia"

    invoke-virtual {p3, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->raw([B)V

    .line 480
    const-string p0, "trak"

    invoke-virtual {v0, p0}, Lcom/novagrab/dl/Frag2Mp4$W;->wrap(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private static type([BI)Ljava/lang/String;
    .locals 3

    .line 688
    new-instance v0, Ljava/lang/String;

    const/4 v1, 0x4

    add-int/2addr p1, v1

    const-string v2, "US-ASCII"

    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v2

    invoke-direct {v0, p0, p1, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0
.end method

.method private static u32([BI)J
    .locals 4

    .line 663
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    int-to-long v0, v0

    const/16 v2, 0x18

    shl-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    int-to-long v2, v2

    or-long/2addr v0, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, p0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    int-to-long v2, v2

    or-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-long p0, p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static u64([BI)J
    .locals 3

    .line 668
    invoke-static {p0, p1}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcom/novagrab/dl/Frag2Mp4;->u32([BI)J

    move-result-wide p0

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static write(Lcom/novagrab/dl/Frag2Mp4$In;Lcom/novagrab/dl/Frag2Mp4$In;Lcom/novagrab/dl/Frag2Mp4$Counting;)Lcom/novagrab/core/Mp4Mux$Result;
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 329
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    invoke-static {}, Lcom/novagrab/dl/Frag2Mp4;->ftyp()[B

    move-result-object v0

    invoke-virtual {v8, v0}, Lcom/novagrab/dl/Frag2Mp4$Counting;->write([B)V

    .line 331
    nop

    .line 332
    iget-object v0, v6, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 333
    iget v3, v3, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 334
    goto :goto_0

    .line 335
    :cond_0
    iget-object v0, v7, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/novagrab/dl/Frag2Mp4$S;

    .line 336
    iget v3, v3, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 337
    goto :goto_1

    .line 338
    :cond_1
    iget-wide v3, v8, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    .line 339
    const-wide/16 v9, 0x8

    add-long v11, v1, v9

    const-wide v13, 0xffffffffL

    cmp-long v0, v11, v13

    const/16 v5, 0x74

    const/4 v13, 0x7

    const/16 v14, 0x61

    const/4 v15, 0x6

    const/16 v16, 0x64

    const/16 v17, 0x5

    const/16 v18, 0x6d

    const/16 v19, 0x4

    const/16 v9, 0x8

    const/4 v10, 0x0

    if-lez v0, :cond_2

    .line 340
    const/16 v0, 0x10

    new-array v0, v0, [B

    .line 341
    const-wide/16 v11, 0x1

    invoke-static {v0, v10, v11, v12}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 342
    aput-byte v18, v0, v19

    .line 343
    aput-byte v16, v0, v17

    .line 344
    aput-byte v14, v0, v15

    .line 345
    aput-byte v5, v0, v13

    .line 346
    const-wide/16 v11, 0x10

    add-long/2addr v11, v1

    invoke-static {v0, v9, v11, v12}, Lcom/novagrab/dl/Frag2Mp4;->put64([BIJ)V

    .line 347
    invoke-virtual {v8, v0}, Lcom/novagrab/dl/Frag2Mp4$Counting;->write([B)V

    .line 348
    goto :goto_2

    .line 349
    :cond_2
    new-array v0, v9, [B

    .line 350
    invoke-static {v0, v10, v11, v12}, Lcom/novagrab/dl/Frag2Mp4;->put32([BIJ)V

    .line 351
    aput-byte v18, v0, v19

    .line 352
    aput-byte v16, v0, v17

    .line 353
    aput-byte v14, v0, v15

    .line 354
    aput-byte v5, v0, v13

    .line 355
    invoke-virtual {v8, v0}, Lcom/novagrab/dl/Frag2Mp4$Counting;->write([B)V

    .line 357
    :goto_2
    iget-wide v11, v8, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    .line 358
    invoke-static {v6, v8}, Lcom/novagrab/dl/Frag2Mp4;->copySamples(Lcom/novagrab/dl/Frag2Mp4$In;Ljava/io/OutputStream;)V

    .line 359
    iget-wide v13, v8, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    .line 360
    invoke-static/range {p1 .. p2}, Lcom/novagrab/dl/Frag2Mp4;->copySamples(Lcom/novagrab/dl/Frag2Mp4$In;Ljava/io/OutputStream;)V

    .line 361
    move-wide v15, v11

    iget-wide v10, v8, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    sub-long/2addr v10, v3

    const-wide/16 v3, 0x8

    sub-long/2addr v10, v3

    cmp-long v1, v10, v1

    if-nez v1, :cond_5

    .line 365
    iget-object v1, v6, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-array v2, v1, [J

    .line 366
    iget-object v3, v7, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    new-array v4, v3, [J

    .line 367
    nop

    .line 368
    move-wide v11, v15

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v1, :cond_3

    .line 369
    aput-wide v11, v2, v5

    .line 370
    iget-object v9, v6, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/novagrab/dl/Frag2Mp4$S;

    iget v9, v9, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    int-to-long v9, v9

    add-long/2addr v11, v9

    .line 368
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 372
    :cond_3
    nop

    .line 373
    const/4 v10, 0x0

    :goto_4
    if-ge v10, v3, :cond_4

    .line 374
    aput-wide v13, v4, v10

    .line 375
    iget-object v0, v7, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/novagrab/dl/Frag2Mp4$S;

    iget v0, v0, Lcom/novagrab/dl/Frag2Mp4$S;->size:I

    int-to-long v0, v0

    add-long/2addr v13, v0

    .line 373
    add-int/lit8 v10, v10, 0x1

    goto :goto_4

    .line 378
    :cond_4
    iget-wide v0, v6, Lcom/novagrab/dl/Frag2Mp4$In;->duration:J

    iget v3, v6, Lcom/novagrab/dl/Frag2Mp4$In;->timescale:I

    invoke-static {v0, v1, v3}, Lcom/novagrab/dl/Frag2Mp4;->ms(JI)J

    move-result-wide v0

    .line 379
    iget-wide v9, v7, Lcom/novagrab/dl/Frag2Mp4$In;->duration:J

    iget v3, v7, Lcom/novagrab/dl/Frag2Mp4$In;->timescale:I

    invoke-static {v9, v10, v3}, Lcom/novagrab/dl/Frag2Mp4;->ms(JI)J

    move-result-wide v9

    .line 380
    invoke-static {v0, v1, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    .line 382
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v3, v4

    move-wide v4, v9

    invoke-static/range {v0 .. v5}, Lcom/novagrab/dl/Frag2Mp4;->moov(Lcom/novagrab/dl/Frag2Mp4$In;Lcom/novagrab/dl/Frag2Mp4$In;[J[JJ)[B

    move-result-object v0

    .line 383
    invoke-virtual {v8, v0}, Lcom/novagrab/dl/Frag2Mp4$Counting;->write([B)V

    .line 385
    new-instance v0, Lcom/novagrab/core/Mp4Mux$Result;

    invoke-direct {v0}, Lcom/novagrab/core/Mp4Mux$Result;-><init>()V

    .line 386
    iget-object v1, v6, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, v0, Lcom/novagrab/core/Mp4Mux$Result;->videoFragments:I

    .line 387
    iget-object v1, v7, Lcom/novagrab/dl/Frag2Mp4$In;->samples:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iput v1, v0, Lcom/novagrab/core/Mp4Mux$Result;->audioFragments:I

    .line 388
    iget v1, v0, Lcom/novagrab/core/Mp4Mux$Result;->videoFragments:I

    iget v2, v0, Lcom/novagrab/core/Mp4Mux$Result;->audioFragments:I

    add-int/2addr v1, v2

    iput v1, v0, Lcom/novagrab/core/Mp4Mux$Result;->fragments:I

    .line 389
    iget-wide v1, v8, Lcom/novagrab/dl/Frag2Mp4$Counting;->count:J

    iput-wide v1, v0, Lcom/novagrab/core/Mp4Mux$Result;->bytes:J

    .line 390
    const-string v1, "\u91cd\u5c01\u88c5"

    iput-object v1, v0, Lcom/novagrab/core/Mp4Mux$Result;->note:Ljava/lang/String;

    .line 391
    return-object v0

    .line 362
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "mdat size mismatch"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
