.class public final Lcom/novagrab/core/Mp4Mux;
.super Ljava/lang/Object;
.source "Mp4Mux.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/Mp4Mux$TrackFile;,
        Lcom/novagrab/core/Mp4Mux$Frag;,
        Lcom/novagrab/core/Mp4Mux$Result;,
        Lcom/novagrab/core/Mp4Mux$Progress;
    }
.end annotation


# static fields
.field private static final BUF:I = 0x20000


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static box(Ljava/lang/String;[B)[B
    .locals 5

    .line 228
    array-length v0, p1

    const/16 v1, 0x8

    add-int/2addr v0, v1

    new-array v2, v0, [B

    const/4 v3, 0x0

    .line 229
    invoke-static {v2, v3, v0}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    .line 230
    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v0

    int-to-byte v0, v0

    const/4 v4, 0x4

    aput-byte v0, v2, v4

    const/4 v0, 0x1

    .line 231
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    int-to-byte v0, v0

    const/4 v4, 0x5

    aput-byte v0, v2, v4

    const/4 v0, 0x2

    .line 232
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    int-to-byte v0, v0

    const/4 v4, 0x6

    aput-byte v0, v2, v4

    const/4 v0, 0x3

    .line 233
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    int-to-byte p0, p0

    const/4 v0, 0x7

    aput-byte p0, v2, v0

    .line 234
    array-length p0, p1

    invoke-static {p1, v3, v2, v1, p0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method

.method public static boxHeader(JLjava/lang/String;)[B
    .locals 1

    const/16 v0, 0x8

    new-array v0, v0, [B

    long-to-int p0, p0

    const/4 p1, 0x0

    .line 240
    invoke-static {v0, p1, p0}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    .line 241
    invoke-virtual {p2, p1}, Ljava/lang/String;->charAt(I)C

    move-result p0

    int-to-byte p0, p0

    const/4 p1, 0x4

    aput-byte p0, v0, p1

    const/4 p0, 0x1

    .line 242
    invoke-virtual {p2, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    int-to-byte p0, p0

    const/4 p1, 0x5

    aput-byte p0, v0, p1

    const/4 p0, 0x2

    .line 243
    invoke-virtual {p2, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    int-to-byte p0, p0

    const/4 p1, 0x6

    aput-byte p0, v0, p1

    const/4 p0, 0x3

    .line 244
    invoke-virtual {p2, p0}, Ljava/lang/String;->charAt(I)C

    move-result p0

    int-to-byte p0, p0

    const/4 p1, 0x7

    aput-byte p0, v0, p1

    return-object v0
.end method

.method private static buildMoov([B[B)[B
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    const-string v0, "mvhd"

    .line 178
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object v0

    const-string v1, "trak"

    .line 179
    invoke-static {p0, v1}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object v2

    .line 180
    invoke-static {p1, v1}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object v1

    .line 181
    invoke-static {p0}, Lcom/novagrab/core/Mp4Mux;->mvexOf([B)[B

    move-result-object p0

    if-eqz v0, :cond_7

    if-eqz v2, :cond_7

    if-eqz v1, :cond_7

    .line 185
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    .line 186
    array-length v3, v0

    add-int/lit8 v3, v3, -0x4

    const/4 v4, 0x3

    invoke-static {v0, v3, v4}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    .line 187
    invoke-virtual {v2}, [B->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const/4 v3, 0x1

    .line 188
    invoke-static {v2, v3}, Lcom/novagrab/core/Mp4Mux;->patchTrackIdInTkhd([BI)V

    .line 189
    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const/4 v4, 0x2

    .line 190
    invoke-static {v1, v4}, Lcom/novagrab/core/Mp4Mux;->patchTrackIdInTkhd([BI)V

    const/4 v5, 0x0

    if-nez p0, :cond_0

    move-object v6, v5

    goto :goto_0

    :cond_0
    const-string v6, "mehd"

    .line 192
    invoke-static {p0, v6}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object v6

    :goto_0
    const-string v7, "trex"

    if-nez p0, :cond_1

    move-object v8, v5

    goto :goto_1

    .line 193
    :cond_1
    invoke-static {p0, v7}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object v8

    :goto_1
    if-nez p0, :cond_2

    move-object p0, v5

    goto :goto_2

    .line 194
    :cond_2
    invoke-static {p1, v7}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object p0

    :goto_2
    if-nez p0, :cond_4

    .line 196
    invoke-static {p1}, Lcom/novagrab/core/Mp4Mux;->mvexOf([B)[B

    move-result-object p0

    if-nez p0, :cond_3

    goto :goto_3

    .line 197
    :cond_3
    invoke-static {p0, v7}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object v5

    :goto_3
    move-object p0, v5

    :cond_4
    if-eqz v8, :cond_6

    if-eqz p0, :cond_6

    .line 202
    invoke-virtual {v8}, [B->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    const/16 v5, 0xc

    .line 203
    invoke-static {p1, v5, v3}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    .line 204
    invoke-virtual {p0}, [B->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    .line 205
    invoke-static {p0, v5, v4}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    .line 207
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    if-eqz v6, :cond_5

    .line 208
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 209
    :cond_5
    invoke-interface {v3, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 210
    invoke-interface {v3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "mvex"

    .line 211
    invoke-static {v3}, Lcom/novagrab/core/Mp4Mux;->concat(Ljava/util/List;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/novagrab/core/Mp4Mux;->box(Ljava/lang/String;[B)[B

    move-result-object p0

    .line 213
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 214
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 215
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 217
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p0, "moov"

    .line 218
    invoke-static {p1}, Lcom/novagrab/core/Mp4Mux;->concat(Ljava/util/List;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/novagrab/core/Mp4Mux;->box(Ljava/lang/String;[B)[B

    move-result-object p0

    return-object p0

    .line 200
    :cond_6
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    const-string v0, "\u4e24\u6761\u6d41\u7f3a\u5c11 trex\uff0c\u65e0\u6cd5\u91cd\u5efa mvex"

    invoke-direct {p0, p1, v0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 183
    :cond_7
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    const-string v0, "moov \u7ed3\u6784\u4e0d\u5b8c\u6574\uff08\u7f3a mvhd/trak\uff09"

    invoke-direct {p0, p1, v0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method public static childBox([BLjava/lang/String;)[B
    .locals 1

    const/4 v0, 0x1

    .line 250
    invoke-static {p0, p1, v0}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;I)[B

    move-result-object p0

    return-object p0
.end method

.method public static childBox([BLjava/lang/String;I)[B
    .locals 11

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 255
    array-length v1, p0

    const/16 v2, 0x8

    if-ge v1, v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    move v3, v1

    :goto_0
    add-int/lit8 v4, v2, 0x8

    .line 258
    array-length v5, p0

    if-gt v4, v5, :cond_3

    .line 259
    invoke-static {p0, v2}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v4

    .line 260
    invoke-static {p0, v2}, Lcom/novagrab/core/Mp4Mux;->type([BI)Ljava/lang/String;

    move-result-object v6

    const-wide/16 v7, 0x8

    cmp-long v7, v4, v7

    if-gez v7, :cond_1

    goto :goto_1

    .line 262
    :cond_1
    array-length v7, p0

    int-to-long v7, v7

    int-to-long v9, v2

    add-long/2addr v9, v4

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    .line 263
    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    add-int/lit8 v3, v3, 0x1

    if-ne v3, p2, :cond_2

    sub-int/2addr v4, v2

    .line 266
    new-array p1, v4, [B

    .line 267
    invoke-static {p0, v2, p1, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object p1

    :cond_2
    long-to-int v2, v9

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0
.end method

.method private static concat(Ljava/util/List;)[B
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[B>;)[B"
        }
    .end annotation

    .line 398
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    array-length v3, v3

    add-int/2addr v2, v3

    goto :goto_0

    .line 399
    :cond_0
    new-array v0, v2, [B

    .line 401
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move v2, v1

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 402
    array-length v4, v3

    invoke-static {v3, v1, v0, v2, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 403
    array-length v3, v3

    add-int/2addr v2, v3

    goto :goto_1

    :cond_1
    return-object v0
.end method

.method private static indexOfBox([BLjava/lang/String;)I
    .locals 6

    const/16 v0, 0x8

    :goto_0
    add-int/lit8 v1, v0, 0x8

    .line 322
    array-length v2, p0

    const/4 v3, -0x1

    if-gt v1, v2, :cond_2

    .line 323
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v1

    const-wide/16 v4, 0x8

    cmp-long v4, v1, v4

    if-gez v4, :cond_0

    return v3

    .line 325
    :cond_0
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->type([BI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v0

    :cond_1
    int-to-long v3, v0

    add-long/2addr v3, v1

    long-to-int v0, v3

    goto :goto_0

    :cond_2
    return v3
.end method

.method public static mdhdTimescale([B)Ljava/lang/Integer;
    .locals 4

    const-string v0, "trak"

    .line 339
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "mdia"

    .line 341
    invoke-static {p0, v1}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const-string v1, "mdhd"

    .line 343
    invoke-static {p0, v1}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    const/16 v1, 0x8

    .line 345
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    const/16 v1, 0x1c

    goto :goto_0

    :cond_3
    const/16 v1, 0x14

    :goto_0
    add-int/lit8 v2, v1, 0x4

    .line 347
    array-length v3, p0

    if-le v2, v3, :cond_4

    return-object v0

    .line 348
    :cond_4
    invoke-static {p0, v1}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v0

    long-to-int p0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static mux(Ljava/io/File;Ljava/io/File;Ljava/io/File;Lcom/novagrab/core/Mp4Mux$Progress;)Lcom/novagrab/core/Mp4Mux$Result;
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    const-string v3, "r"

    const-string v4, "\u89c6\u9891"

    .line 109
    invoke-static {v0, v4}, Lcom/novagrab/core/Mp4Mux;->scan(Ljava/io/File;Ljava/lang/String;)Lcom/novagrab/core/Mp4Mux$TrackFile;

    move-result-object v4

    const-string v5, "\u97f3\u9891"

    .line 110
    invoke-static {v1, v5}, Lcom/novagrab/core/Mp4Mux;->scan(Ljava/io/File;Ljava/lang/String;)Lcom/novagrab/core/Mp4Mux$TrackFile;

    move-result-object v5

    .line 111
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v6

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v8

    add-long/2addr v6, v8

    .line 113
    iget-object v8, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->moov:[B

    iget-object v9, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->moov:[B

    invoke-static {v8, v9}, Lcom/novagrab/core/Mp4Mux;->buildMoov([B[B)[B

    move-result-object v8

    .line 114
    new-instance v9, Lcom/novagrab/core/Mp4Mux$Result;

    invoke-direct {v9}, Lcom/novagrab/core/Mp4Mux$Result;-><init>()V

    .line 117
    new-instance v10, Ljava/io/FileOutputStream;

    move-object/from16 v11, p2

    invoke-direct {v10, v11}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 119
    :try_start_0
    iget-object v12, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->ftyp:[B

    invoke-virtual {v10, v12}, Ljava/io/OutputStream;->write([B)V

    .line 120
    invoke-virtual {v10, v8}, Ljava/io/OutputStream;->write([B)V

    .line 121
    iget-object v12, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->ftyp:[B

    array-length v12, v12

    array-length v8, v8

    add-int/2addr v12, v8

    int-to-long v12, v12

    const-wide/16 v14, 0x0

    add-long/2addr v12, v14

    .line 123
    new-instance v8, Ljava/io/RandomAccessFile;

    invoke-direct {v8, v0, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 124
    new-instance v14, Ljava/io/RandomAccessFile;

    invoke-direct {v14, v1, v3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/high16 v0, 0x100000

    new-array v0, v0, [B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v1, 0x0

    const/4 v3, 0x1

    const/4 v15, 0x0

    .line 128
    :goto_0
    :try_start_1
    iget-object v11, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lt v15, v11, :cond_1

    iget-object v11, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ge v1, v11, :cond_0

    goto :goto_1

    .line 160
    :cond_0
    :try_start_2
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V

    .line 161
    invoke-virtual {v14}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 164
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V

    .line 167
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v0

    iput-wide v0, v9, Lcom/novagrab/core/Mp4Mux$Result;->bytes:J

    .line 168
    iget-object v0, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v9, Lcom/novagrab/core/Mp4Mux$Result;->videoFragments:I

    .line 169
    iget-object v0, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v9, Lcom/novagrab/core/Mp4Mux$Result;->audioFragments:I

    .line 170
    iget-object v0, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, v9, Lcom/novagrab/core/Mp4Mux$Result;->fragments:I

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u89c6\u9891 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u7247 + \u97f3\u9891 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u7247\uff0c\u6309\u89e3\u7801\u65f6\u95f4\u4ea4\u7ec7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v9, Lcom/novagrab/core/Mp4Mux$Result;->note:Ljava/lang/String;

    return-object v9

    .line 130
    :cond_1
    :goto_1
    :try_start_3
    iget-object v11, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lt v15, v11, :cond_2

    move-wide/from16 v18, v6

    move-object/from16 v17, v8

    move-object/from16 v16, v9

    goto :goto_3

    .line 131
    :cond_2
    iget-object v11, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    if-lt v1, v11, :cond_3

    move-wide/from16 v18, v6

    move-object/from16 v17, v8

    move-object/from16 v16, v9

    goto :goto_2

    .line 132
    :cond_3
    iget-object v11, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v11, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/novagrab/core/Mp4Mux$Frag;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object/from16 v17, v8

    move-object/from16 v16, v9

    :try_start_4
    iget-wide v8, v11, Lcom/novagrab/core/Mp4Mux$Frag;->timeSec:D

    iget-object v11, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v11, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/novagrab/core/Mp4Mux$Frag;

    move-wide/from16 v18, v6

    iget-wide v6, v11, Lcom/novagrab/core/Mp4Mux$Frag;->timeSec:D

    cmpg-double v6, v8, v6

    if-gtz v6, :cond_4

    :goto_2
    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v6, 0x0

    :goto_4
    if-eqz v6, :cond_5

    move-object/from16 v7, v17

    goto :goto_5

    :cond_5
    move-object v7, v14

    :goto_5
    if-eqz v6, :cond_6

    .line 136
    iget-object v8, v4, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v8, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    :goto_6
    check-cast v8, Lcom/novagrab/core/Mp4Mux$Frag;

    goto :goto_7

    :cond_6
    iget-object v8, v5, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    goto :goto_6

    :goto_7
    if-eqz v6, :cond_7

    const/4 v9, 0x1

    goto :goto_8

    :cond_7
    const/4 v9, 0x2

    :goto_8
    if-eqz v6, :cond_8

    add-int/lit8 v15, v15, 0x1

    goto :goto_9

    :cond_8
    add-int/lit8 v1, v1, 0x1

    :goto_9
    move-object v6, v4

    move-object v11, v5

    .line 140
    iget-wide v4, v8, Lcom/novagrab/core/Mp4Mux$Frag;->moofOffset:J

    move/from16 v20, v1

    iget v1, v8, Lcom/novagrab/core/Mp4Mux$Frag;->moofSize:I

    invoke-static {v7, v4, v5, v1}, Lcom/novagrab/core/Mp4Mux;->readBoxAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v1

    .line 141
    invoke-static {v1, v9}, Lcom/novagrab/core/Mp4Mux;->patchTrackId([BI)V

    add-int/lit8 v4, v3, 0x1

    .line 142
    invoke-static {v1, v3}, Lcom/novagrab/core/Mp4Mux;->patchSequence([BI)V

    .line 143
    invoke-virtual {v10, v1}, Ljava/io/OutputStream;->write([B)V

    .line 144
    array-length v1, v1

    move v5, v4

    int-to-long v3, v1

    add-long/2addr v12, v3

    .line 146
    iget-wide v3, v8, Lcom/novagrab/core/Mp4Mux$Frag;->mdatSize:J

    const-string v1, "mdat"

    invoke-static {v3, v4, v1}, Lcom/novagrab/core/Mp4Mux;->boxHeader(JLjava/lang/String;)[B

    move-result-object v1

    const/16 v3, 0x8

    const/4 v4, 0x0

    invoke-virtual {v10, v1, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    const-wide/16 v3, 0x8

    add-long/2addr v12, v3

    .line 148
    iget-wide v3, v8, Lcom/novagrab/core/Mp4Mux$Frag;->moofOffset:J

    iget v1, v8, Lcom/novagrab/core/Mp4Mux$Frag;->moofSize:I

    move/from16 v21, v5

    move-object v9, v6

    int-to-long v5, v1

    add-long/2addr v3, v5

    const-wide/16 v5, 0x8

    add-long/2addr v3, v5

    invoke-virtual {v7, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 149
    iget-wide v3, v8, Lcom/novagrab/core/Mp4Mux$Frag;->mdatSize:J

    sub-long/2addr v3, v5

    :goto_a
    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_a

    const-wide/32 v5, 0x100000

    .line 151
    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    long-to-int v1, v5

    const/4 v5, 0x0

    .line 152
    invoke-virtual {v7, v0, v5, v1}, Ljava/io/RandomAccessFile;->readFully([BII)V

    .line 153
    invoke-virtual {v10, v0, v5, v1}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v5, v1

    add-long/2addr v12, v5

    sub-long/2addr v3, v5

    if-eqz v2, :cond_9

    move-wide/from16 v5, v18

    .line 156
    invoke-interface {v2, v12, v13, v5, v6}, Lcom/novagrab/core/Mp4Mux$Progress;->update(JJ)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_b

    :cond_9
    move-wide/from16 v5, v18

    :goto_b
    move-wide/from16 v18, v5

    goto :goto_a

    :cond_a
    move-object v4, v9

    move-object v5, v11

    move-object/from16 v9, v16

    move-object/from16 v8, v17

    move-wide/from16 v6, v18

    move/from16 v1, v20

    move/from16 v3, v21

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_c

    :catchall_1
    move-exception v0

    move-object/from16 v17, v8

    .line 160
    :goto_c
    :try_start_5
    invoke-virtual/range {v17 .. v17}, Ljava/io/RandomAccessFile;->close()V

    .line 161
    invoke-virtual {v14}, Ljava/io/RandomAccessFile;->close()V

    .line 162
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    .line 164
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V

    .line 165
    throw v0
.end method

.method private static mvexOf([B)[B
    .locals 1

    const-string v0, "mvex"

    .line 222
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static patchSequence([BI)V
    .locals 1

    const-string v0, "mfhd"

    .line 316
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->indexOfBox([BLjava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0xc

    .line 317
    invoke-static {p0, v0, p1}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    :cond_0
    return-void
.end method

.method public static patchTrackId([BI)V
    .locals 10

    const/16 v0, 0x8

    :goto_0
    add-int/lit8 v1, v0, 0x8

    .line 296
    array-length v2, p0

    if-gt v1, v2, :cond_4

    .line 297
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v2

    const-wide/16 v4, 0x8

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    goto :goto_3

    .line 299
    :cond_0
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->type([BI)Ljava/lang/String;

    move-result-object v6

    const-string v7, "traf"

    .line 300
    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    :goto_1
    add-int/lit8 v6, v1, 0x8

    int-to-long v6, v6

    int-to-long v8, v0

    add-long/2addr v8, v2

    cmp-long v6, v6, v8

    if-gtz v6, :cond_3

    .line 303
    invoke-static {p0, v1}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v6

    cmp-long v8, v6, v4

    if-gez v8, :cond_1

    goto :goto_2

    :cond_1
    const-string v8, "tfhd"

    .line 305
    invoke-static {p0, v1}, Lcom/novagrab/core/Mp4Mux;->type([BI)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    add-int/lit8 v8, v1, 0xc

    .line 306
    invoke-static {p0, v8, p1}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    :cond_2
    int-to-long v8, v1

    add-long/2addr v8, v6

    long-to-int v1, v8

    goto :goto_1

    :cond_3
    :goto_2
    int-to-long v0, v0

    add-long/2addr v0, v2

    long-to-int v0, v0

    goto :goto_0

    :cond_4
    :goto_3
    return-void
.end method

.method public static patchTrackIdInTkhd([BI)V
    .locals 1

    const-string v0, "tkhd"

    .line 333
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->indexOfBox([BLjava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x14

    .line 334
    invoke-static {p0, v0, p1}, Lcom/novagrab/core/Mp4Mux;->setU32([BII)V

    :cond_0
    return-void
.end method

.method private static readBoxAt(Ljava/io/RandomAccessFile;JI)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 390
    new-array p3, p3, [B

    .line 391
    invoke-virtual {p0, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 392
    invoke-virtual {p0, p3}, Ljava/io/RandomAccessFile;->readFully([B)V

    return-object p3
.end method

.method private static readBytes(Ljava/io/RandomAccessFile;I)[B
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-gtz p1, :cond_0

    const/4 p0, 0x0

    new-array p0, p0, [B

    return-object p0

    .line 384
    :cond_0
    new-array p1, p1, [B

    .line 385
    invoke-virtual {p0, p1}, Ljava/io/RandomAccessFile;->readFully([B)V

    return-object p1
.end method

.method private static readType(Ljava/io/RandomAccessFile;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x4

    new-array v0, v0, [B

    .line 378
    invoke-virtual {p0, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 379
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x1

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x2

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    aget-byte v0, v0, v1

    and-int/lit16 v0, v0, 0xff

    int-to-char v0, v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readU32(Ljava/io/RandomAccessFile;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 365
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v0

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v1

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result v2

    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->read()I

    move-result p0

    if-gez p0, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_0
    int-to-long v3, v0

    const/16 v0, 0x18

    shl-long/2addr v3, v0

    int-to-long v0, v1

    const/16 v5, 0x10

    shl-long/2addr v0, v5

    or-long/2addr v0, v3

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    int-to-long v2, p0

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private static readU64(Ljava/io/RandomAccessFile;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 371
    invoke-static {p0}, Lcom/novagrab/core/Mp4Mux;->readU32(Ljava/io/RandomAccessFile;)J

    move-result-wide v0

    .line 372
    invoke-static {p0}, Lcom/novagrab/core/Mp4Mux;->readU32(Ljava/io/RandomAccessFile;)J

    move-result-wide v2

    const/16 p0, 0x20

    shl-long/2addr v0, p0

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method private static scan(Ljava/io/File;Ljava/lang/String;)Lcom/novagrab/core/Mp4Mux$TrackFile;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 55
    new-instance v2, Lcom/novagrab/core/Mp4Mux$TrackFile;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/novagrab/core/Mp4Mux$TrackFile;-><init>(Lcom/novagrab/core/Mp4Mux$1;)V

    .line 56
    iput-object v0, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->file:Ljava/io/File;

    .line 57
    new-instance v4, Ljava/io/RandomAccessFile;

    const-string v5, "r"

    invoke-direct {v4, v0, v5}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 58
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    move-object v0, v3

    move-wide v9, v7

    :goto_0
    const-wide/16 v11, 0x8

    add-long v13, v9, v11

    cmp-long v13, v13, v5

    if-gtz v13, :cond_8

    .line 62
    invoke-virtual {v4, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 63
    invoke-static {v4}, Lcom/novagrab/core/Mp4Mux;->readU32(Ljava/io/RandomAccessFile;)J

    move-result-wide v13

    .line 64
    invoke-static {v4}, Lcom/novagrab/core/Mp4Mux;->readType(Ljava/io/RandomAccessFile;)Ljava/lang/String;

    move-result-object v15

    const-wide/16 v16, 0x1

    cmp-long v16, v13, v16

    if-nez v16, :cond_0

    .line 66
    invoke-static {v4}, Lcom/novagrab/core/Mp4Mux;->readU64(Ljava/io/RandomAccessFile;)J

    move-result-wide v13

    goto :goto_1

    :cond_0
    cmp-long v16, v13, v7

    if-nez v16, :cond_1

    sub-long v13, v5, v9

    :cond_1
    :goto_1
    cmp-long v11, v13, v11

    if-gez v11, :cond_2

    goto/16 :goto_4

    :cond_2
    const-string v11, "ftyp"

    .line 71
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_3

    long-to-int v11, v13

    .line 72
    invoke-static {v4, v9, v10, v11}, Lcom/novagrab/core/Mp4Mux;->readBoxAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v11

    iput-object v11, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->ftyp:[B

    goto :goto_3

    :cond_3
    const-string v11, "moov"

    .line 73
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_4

    long-to-int v11, v13

    .line 74
    invoke-static {v4, v9, v10, v11}, Lcom/novagrab/core/Mp4Mux;->readBoxAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v11

    iput-object v11, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->moov:[B

    .line 75
    iget-object v11, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->moov:[B

    invoke-static {v11}, Lcom/novagrab/core/Mp4Mux;->mdhdTimescale([B)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v11, :cond_7

    .line 76
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-lez v12, :cond_7

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    iput v11, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->timescale:I

    goto :goto_3

    :cond_4
    const-string v11, "moof"

    .line 77
    invoke-virtual {v11, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6

    .line 78
    new-instance v0, Lcom/novagrab/core/Mp4Mux$Frag;

    invoke-direct {v0, v3}, Lcom/novagrab/core/Mp4Mux$Frag;-><init>(Lcom/novagrab/core/Mp4Mux$1;)V

    .line 79
    iput-wide v9, v0, Lcom/novagrab/core/Mp4Mux$Frag;->moofOffset:J

    long-to-int v11, v13

    .line 80
    iput v11, v0, Lcom/novagrab/core/Mp4Mux$Frag;->moofSize:I

    .line 81
    invoke-static {v4, v9, v10, v11}, Lcom/novagrab/core/Mp4Mux;->readBoxAt(Ljava/io/RandomAccessFile;JI)[B

    move-result-object v11

    .line 82
    invoke-static {v11}, Lcom/novagrab/core/Mp4Mux;->tfdtOf([B)Ljava/lang/Long;

    move-result-object v11

    if-nez v11, :cond_5

    const-wide/16 v11, 0x0

    goto :goto_2

    .line 83
    :cond_5
    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    long-to-double v11, v11

    iget v15, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->timescale:I

    int-to-double v7, v15

    div-double/2addr v11, v7

    :goto_2
    iput-wide v11, v0, Lcom/novagrab/core/Mp4Mux$Frag;->timeSec:D

    goto :goto_3

    :cond_6
    const-string v7, "mdat"

    .line 84
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    if-eqz v0, :cond_7

    .line 86
    iput-wide v13, v0, Lcom/novagrab/core/Mp4Mux$Frag;->mdatSize:J

    .line 87
    iget-object v7, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v0, v3

    :cond_7
    :goto_3
    add-long/2addr v9, v13

    const-wide/16 v7, 0x0

    goto/16 :goto_0

    .line 93
    :cond_8
    :goto_4
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V

    .line 94
    iget-object v0, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->ftyp:[B

    if-eqz v0, :cond_b

    iget-object v0, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->moov:[B

    if-eqz v0, :cond_b

    .line 97
    iget-object v0, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->frags:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    .line 100
    iget-object v0, v2, Lcom/novagrab/core/Mp4Mux$TrackFile;->moov:[B

    invoke-static {v0}, Lcom/novagrab/core/Mp4Mux;->mvexOf([B)[B

    move-result-object v0

    if-eqz v0, :cond_9

    return-object v2

    .line 101
    :cond_9
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u6d41\u7684 moov \u7f3a\u5c11 mvex\uff0c\u4e0d\u662f\u53ef\u62fc\u63a5\u7684 fMP4"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 98
    :cond_a
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u6d41\u4e0d\u662f\u5206\u7247 mp4\uff08\u627e\u4e0d\u5230 moof\uff09\uff0c\u65e0\u6cd5\u62fc\u63a5"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0

    .line 95
    :cond_b
    new-instance v0, Lcom/novagrab/core/GrabException;

    sget-object v2, Lcom/novagrab/core/ErrorKind;->MUX_FAILED:Lcom/novagrab/core/ErrorKind;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u6d41\u91cc\u6ca1\u6709 ftyp/moov"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw v0
.end method

.method public static setU32([BII)V
    .locals 2

    shr-int/lit8 v0, p2, 0x18

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    .line 282
    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    shr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 283
    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    shr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    .line 284
    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    .line 285
    aput-byte p2, p0, p1

    return-void
.end method

.method public static tfdtOf([B)Ljava/lang/Long;
    .locals 4

    const-string v0, "traf"

    .line 352
    invoke-static {p0, v0}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "tfdt"

    .line 354
    invoke-static {p0, v1}, Lcom/novagrab/core/Mp4Mux;->childBox([BLjava/lang/String;)[B

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const/16 v1, 0x8

    .line 356
    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    const/4 v2, 0x1

    const/16 v3, 0xc

    if-ne v1, v2, :cond_3

    .line 358
    array-length v1, p0

    const/16 v2, 0x14

    if-ge v1, v2, :cond_2

    return-object v0

    .line 359
    :cond_2
    invoke-static {p0, v3}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    const/16 v2, 0x10

    invoke-static {p0, v2}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v2

    or-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0

    .line 361
    :cond_3
    invoke-static {p0, v3}, Lcom/novagrab/core/Mp4Mux;->u32([BI)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    return-object p0
.end method

.method public static type([BI)Ljava/lang/String;
    .locals 2

    .line 289
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v1, p1, 0x4

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, p1, 0x5

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, p1, 0x6

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    int-to-char v1, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x7

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    int-to-char p0, p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static u32([BI)J
    .locals 4

    .line 277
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
