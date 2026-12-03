.class public final Lcom/novagrab/core/DmProto;
.super Ljava/lang/Object;
.source "DmProto.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/DmProto$Elem;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static elem([BII)Lcom/novagrab/core/DmProto$Elem;
    .locals 10

    .line 74
    new-instance v0, Lcom/novagrab/core/DmProto$Elem;

    invoke-direct {v0}, Lcom/novagrab/core/DmProto$Elem;-><init>()V

    add-int/2addr p2, p1

    :goto_0
    if-ge p1, p2, :cond_f

    .line 77
    invoke-static {p0, p1}, Lcom/novagrab/core/DmProto;->varint([BI)[J

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x0

    .line 79
    aget-wide v2, p1, v1

    const/4 v4, 0x3

    ushr-long v5, v2, v4

    long-to-int v5, v5

    const-wide/16 v6, 0x7

    and-long/2addr v2, v6

    long-to-int v2, v2

    const/4 v3, 0x1

    .line 81
    aget-wide v6, p1, v3

    long-to-int p1, v6

    const/4 v6, 0x5

    const/4 v7, 0x2

    if-nez v2, :cond_7

    .line 83
    invoke-static {p0, p1}, Lcom/novagrab/core/DmProto;->varint([BI)[J

    move-result-object p1

    if-nez p1, :cond_1

    goto/16 :goto_2

    .line 85
    :cond_1
    aget-wide v8, p1, v3

    long-to-int v2, v8

    if-ne v5, v3, :cond_2

    .line 86
    aget-wide v8, p1, v1

    iput-wide v8, v0, Lcom/novagrab/core/DmProto$Elem;->id:J

    :cond_2
    if-ne v5, v7, :cond_3

    .line 87
    aget-wide v7, p1, v1

    long-to-int v3, v7

    iput v3, v0, Lcom/novagrab/core/DmProto$Elem;->progressMs:I

    :cond_3
    if-ne v5, v4, :cond_4

    .line 88
    aget-wide v3, p1, v1

    long-to-int v3, v3

    iput v3, v0, Lcom/novagrab/core/DmProto$Elem;->mode:I

    :cond_4
    const/4 v3, 0x4

    if-ne v5, v3, :cond_5

    .line 89
    aget-wide v3, p1, v1

    long-to-int v3, v3

    iput v3, v0, Lcom/novagrab/core/DmProto$Elem;->fontSize:I

    :cond_5
    if-ne v5, v6, :cond_6

    .line 90
    aget-wide v3, p1, v1

    long-to-int v3, v3

    iput v3, v0, Lcom/novagrab/core/DmProto$Elem;->color:I

    :cond_6
    const/16 v3, 0x8

    if-ne v5, v3, :cond_c

    .line 91
    aget-wide v3, p1, v1

    iput-wide v3, v0, Lcom/novagrab/core/DmProto$Elem;->ctime:J

    goto :goto_1

    :cond_7
    if-ne v2, v7, :cond_d

    .line 93
    invoke-static {p0, p1}, Lcom/novagrab/core/DmProto;->varint([BI)[J

    move-result-object p1

    if-nez p1, :cond_8

    goto :goto_2

    .line 95
    :cond_8
    aget-wide v1, p1, v1

    long-to-int v1, v1

    .line 96
    aget-wide v2, p1, v3

    long-to-int p1, v2

    add-int v2, p1, v1

    if-le v2, p2, :cond_9

    goto :goto_2

    :cond_9
    const/4 v3, 0x6

    const-string v4, "UTF-8"

    if-ne v5, v3, :cond_a

    .line 98
    new-instance v3, Ljava/lang/String;

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v3, p0, p1, v1, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v3, v0, Lcom/novagrab/core/DmProto$Elem;->midHash:Ljava/lang/String;

    :cond_a
    const/4 v3, 0x7

    if-ne v5, v3, :cond_b

    .line 99
    new-instance v3, Ljava/lang/String;

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    invoke-direct {v3, p0, p1, v1, v6}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v3, v0, Lcom/novagrab/core/DmProto$Elem;->text:Ljava/lang/String;

    :cond_b
    const/16 v3, 0xc

    if-ne v5, v3, :cond_c

    .line 100
    new-instance v3, Ljava/lang/String;

    invoke-static {v4}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v4

    invoke-direct {v3, p0, p1, v1, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v3, v0, Lcom/novagrab/core/DmProto$Elem;->idStr:Ljava/lang/String;

    :cond_c
    :goto_1
    move p1, v2

    goto/16 :goto_0

    :cond_d
    if-ne v2, v6, :cond_e

    add-int/lit8 p1, p1, 0x4

    goto/16 :goto_0

    :cond_e
    if-ne v2, v3, :cond_f

    add-int/lit8 p1, p1, 0x8

    goto/16 :goto_0

    :cond_f
    :goto_2
    return-object v0
.end method

.method public static parse([B)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Lcom/novagrab/core/DmProto$Elem;",
            ">;"
        }
    .end annotation

    .line 38
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_9

    .line 39
    array-length v1, p0

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    .line 41
    :goto_0
    array-length v3, p0

    if-ge v2, v3, :cond_9

    .line 42
    invoke-static {p0, v2}, Lcom/novagrab/core/DmProto;->varint([BI)[J

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 44
    :cond_1
    aget-wide v3, v2, v1

    const/4 v5, 0x3

    ushr-long v5, v3, v5

    long-to-int v5, v5

    const-wide/16 v6, 0x7

    and-long/2addr v3, v6

    long-to-int v3, v3

    const/4 v4, 0x1

    .line 46
    aget-wide v6, v2, v4

    long-to-int v2, v6

    if-nez v3, :cond_3

    .line 48
    invoke-static {p0, v2}, Lcom/novagrab/core/DmProto;->varint([BI)[J

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 50
    :cond_2
    aget-wide v2, v2, v4

    long-to-int v2, v2

    goto :goto_0

    :cond_3
    const/4 v6, 0x2

    if-ne v3, v6, :cond_7

    .line 52
    invoke-static {p0, v2}, Lcom/novagrab/core/DmProto;->varint([BI)[J

    move-result-object v2

    if-nez v2, :cond_4

    goto :goto_1

    .line 54
    :cond_4
    aget-wide v6, v2, v1

    long-to-int v3, v6

    .line 55
    aget-wide v6, v2, v4

    long-to-int v2, v6

    add-int v6, v2, v3

    .line 56
    array-length v7, p0

    if-le v6, v7, :cond_5

    goto :goto_1

    :cond_5
    if-ne v5, v4, :cond_6

    .line 58
    invoke-static {p0, v2, v3}, Lcom/novagrab/core/DmProto;->elem([BII)Lcom/novagrab/core/DmProto$Elem;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 59
    iget-object v3, v2, Lcom/novagrab/core/DmProto$Elem;->text:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    move v2, v6

    goto :goto_0

    :cond_7
    const/4 v5, 0x5

    if-ne v3, v5, :cond_8

    add-int/lit8 v2, v2, 0x4

    goto :goto_0

    :cond_8
    if-ne v3, v4, :cond_9

    add-int/lit8 v2, v2, 0x8

    goto :goto_0

    :cond_9
    :goto_1
    return-object v0
.end method

.method private static varint([BI)[J
    .locals 7

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    move v3, v2

    .line 118
    :goto_0
    array-length v4, p0

    if-ge p1, v4, :cond_2

    const/16 v4, 0x3f

    if-le v3, v4, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v4, p1, 0x1

    .line 119
    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    and-int/lit8 v5, p1, 0x7f

    int-to-long v5, v5

    shl-long/2addr v5, v3

    or-long/2addr v0, v5

    add-int/lit8 v3, v3, 0x7

    and-int/lit16 p1, p1, 0x80

    if-nez p1, :cond_1

    const/4 p0, 0x2

    new-array p0, p0, [J

    aput-wide v0, p0, v2

    int-to-long v0, v4

    const/4 p1, 0x1

    aput-wide v0, p0, p1

    return-object p0

    :cond_1
    move p1, v4

    goto :goto_0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method
