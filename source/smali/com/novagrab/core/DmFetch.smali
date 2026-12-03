.class public final Lcom/novagrab/core/DmFetch;
.super Ljava/lang/Object;
.source "DmFetch.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/DmFetch$Result;,
        Lcom/novagrab/core/DmFetch$State;
    }
.end annotation


# static fields
.field public static final MAX_ITEMS:I = 0x7530

.field public static final MAX_SEGMENTS:I = 0x50


# instance fields
.field private final aid:J

.field private final cid:J

.field private final http:Lcom/novagrab/core/HttpClient;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/HttpClient;JJ)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/novagrab/core/DmFetch;->http:Lcom/novagrab/core/HttpClient;

    .line 76
    iput-wide p2, p0, Lcom/novagrab/core/DmFetch;->cid:J

    .line 77
    iput-wide p4, p0, Lcom/novagrab/core/DmFetch;->aid:J

    return-void
.end method

.method private dmHeaders()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 102
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v0, "User-Agent"

    const-string v1, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 103
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Referer"

    const-string v1, "https://www.bilibili.com/"

    .line 104
    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method private static keyOf(Lcom/novagrab/core/Danmaku;)Ljava/lang/String;
    .locals 5

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v1, p0, Lcom/novagrab/core/Danmaku;->time:D

    const-wide v3, 0x408f400000000000L    # 1000.0

    mul-double/2addr v1, v3

    double-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/novagrab/core/Danmaku;->text:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/Danmaku;->midHash:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private tryOne(Lcom/novagrab/core/DmFetch$Result;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 109
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 110
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Referer"

    const-string v2, "https://www.bilibili.com/"

    .line 111
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    :try_start_0
    iget-object p0, p0, Lcom/novagrab/core/DmFetch;->http:Lcom/novagrab/core/HttpClient;

    invoke-interface {p0, p3, v0}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    iput-object p2, p1, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    .line 122
    iput-object p3, p1, Lcom/novagrab/core/DmFetch$Result;->url:Ljava/lang/String;

    .line 123
    iget p3, p0, Lcom/novagrab/core/HttpResp;->code:I

    iput p3, p1, Lcom/novagrab/core/DmFetch$Result;->http:I

    .line 124
    iget-object p3, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    array-length p3, p3

    iput p3, p1, Lcom/novagrab/core/DmFetch$Result;->bytes:I

    .line 125
    iget-object p3, p1, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u2192 HTTP "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u00b7 "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    array-length p2, p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u5b57\u8282"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 126
    iget p2, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p3, 0x19c

    if-ne p2, p3, :cond_0

    sget-object p0, Lcom/novagrab/core/DmFetch$State;->RISK_412:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    .line 127
    :cond_0
    iget p2, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p3, 0x193

    if-ne p2, p3, :cond_1

    sget-object p0, Lcom/novagrab/core/DmFetch$State;->HTTP_ERROR:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    .line 128
    :cond_1
    invoke-virtual {p0}, Lcom/novagrab/core/HttpResp;->ok()Z

    move-result p2

    const/16 p3, 0x194

    if-nez p2, :cond_2

    iget p2, p0, Lcom/novagrab/core/HttpResp;->code:I

    if-eq p2, p3, :cond_2

    sget-object p0, Lcom/novagrab/core/DmFetch$State;->HTTP_ERROR:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    .line 129
    :cond_2
    iget p2, p0, Lcom/novagrab/core/HttpResp;->code:I

    if-ne p2, p3, :cond_3

    sget-object p0, Lcom/novagrab/core/DmFetch$State;->EMPTY:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    .line 130
    :cond_3
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    invoke-static {p0}, Lcom/novagrab/core/DmInflate;->text([B)Ljava/lang/String;

    move-result-object p0

    const-string p2, "\"code\":-352"

    .line 131
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "\"code\": -352"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    const-string p2, "\"code\":-101"

    .line 132
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p3

    if-nez p3, :cond_8

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_5

    goto :goto_1

    :cond_5
    const-string p2, "<i>"

    .line 133
    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_6

    const-string p2, "<d p="

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_6

    const-string p2, "<chatid>"

    invoke-virtual {p0, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_6

    .line 134
    sget-object p0, Lcom/novagrab/core/DmFetch$State;->API_CHANGED:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    .line 137
    :cond_6
    invoke-static {p0}, Lcom/novagrab/core/DanmakuSet;->parse(Ljava/lang/String;)Lcom/novagrab/core/DanmakuSet;

    move-result-object p0

    .line 138
    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    .line 139
    invoke-virtual {p0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result p0

    if-lez p0, :cond_7

    sget-object p0, Lcom/novagrab/core/DmFetch$State;->OK:Lcom/novagrab/core/DmFetch$State;

    goto :goto_0

    :cond_7
    sget-object p0, Lcom/novagrab/core/DmFetch$State;->EMPTY:Lcom/novagrab/core/DmFetch$State;

    :goto_0
    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    .line 132
    :cond_8
    :goto_1
    sget-object p0, Lcom/novagrab/core/DmFetch$State;->NEED_LOGIN:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    .line 131
    :cond_9
    :goto_2
    sget-object p0, Lcom/novagrab/core/DmFetch$State;->RISK_352:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-void

    :catch_0
    move-exception p0

    .line 116
    iget-object p3, p1, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2192 \u8bf7\u6c42\u5f02\u5e38 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p3, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 117
    sget-object p0, Lcom/novagrab/core/DmFetch$State;->NET_ERROR:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, p1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    .line 118
    iput-object p2, p1, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    return-void
.end method

.method private trySeg(Lcom/novagrab/core/DmFetch$Result;)V
    .locals 5

    const-string v0, "seg.so \u2192 HTTP "

    .line 144
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://api.bilibili.com/x/v2/dm/web/seg.so?type=1&oid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/novagrab/core/DmFetch;->cid:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "&pid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/novagrab/core/DmFetch;->aid:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "&segment_index=1"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 146
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v3, "User-Agent"

    const-string v4, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 147
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Referer"

    const-string v4, "https://www.bilibili.com/"

    .line 148
    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    :try_start_0
    iget-object p0, p0, Lcom/novagrab/core/DmFetch;->http:Lcom/novagrab/core/HttpClient;

    invoke-interface {p0, v1, v2}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0

    .line 151
    iget-object v1, p1, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->bytes:[B

    array-length p0, p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u5b57\u8282\uff08protobuf\uff0c\u672a\u4f7f\u7528\uff09"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 154
    iget-object p1, p1, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "seg.so \u2192 \u8bf7\u6c42\u5f02\u5e38 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public all(J)Lcom/novagrab/core/DmFetch$Result;
    .locals 12

    const-string v0, "seg "

    .line 166
    invoke-virtual {p0}, Lcom/novagrab/core/DmFetch;->run()Lcom/novagrab/core/DmFetch$Result;

    move-result-object v1

    .line 167
    new-instance v2, Lcom/novagrab/core/DmFetch$Result;

    invoke-direct {v2}, Lcom/novagrab/core/DmFetch$Result;-><init>()V

    .line 168
    iget-object v3, v2, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    iget-object v4, v1, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 169
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://api.bilibili.com/x/v2/dm/web/seg.so?type=1&oid="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v5, p0, Lcom/novagrab/core/DmFetch;->cid:J

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/novagrab/core/DmFetch$Result;->url:Ljava/lang/String;

    .line 170
    iget-wide v5, p0, Lcom/novagrab/core/DmFetch;->cid:J

    const-wide/16 v7, 0x0

    cmp-long v3, v5, v7

    if-gtz v3, :cond_0

    .line 171
    sget-object p0, Lcom/novagrab/core/DmFetch$State;->NO_CID:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, v2, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-object v2

    :cond_0
    cmp-long v3, p1, v7

    const/16 v5, 0x50

    const/4 v6, 0x1

    if-lez v3, :cond_1

    const-wide/16 v7, 0x168

    .line 174
    div-long/2addr p1, v7

    long-to-int p1, p1

    add-int/2addr p1, v6

    goto :goto_0

    :cond_1
    move p1, v5

    :goto_0
    if-le p1, v5, :cond_2

    goto :goto_1

    :cond_2
    move v5, p1

    .line 176
    :goto_1
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 177
    iget-object p2, v1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iget-object p2, p2, Lcom/novagrab/core/DanmakuSet;->items:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/novagrab/core/Danmaku;

    invoke-static {v3}, Lcom/novagrab/core/DmFetch;->keyOf(Lcom/novagrab/core/Danmaku;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p1, v7, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    const/4 p2, 0x0

    move v3, p2

    :goto_3
    const/16 v7, 0xc8

    if-gt v6, v5, :cond_c

    .line 180
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v9, p0, Lcom/novagrab/core/DmFetch;->cid:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "&pid="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v9, p0, Lcom/novagrab/core/DmFetch;->aid:J

    invoke-virtual {v8, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, "&segment_index="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 183
    :try_start_0
    iget-object v9, p0, Lcom/novagrab/core/DmFetch;->http:Lcom/novagrab/core/HttpClient;

    invoke-direct {p0}, Lcom/novagrab/core/DmFetch;->dmHeaders()Ljava/util/Map;

    move-result-object v10

    invoke-interface {v9, v8, v10}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object v8

    .line 184
    iget-object v9, v2, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " \u2192 HTTP "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v8, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " \u00b7 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v11, v8, Lcom/novagrab/core/HttpResp;->bytes:[B

    array-length v11, v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " \u5b57\u8282"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 185
    iget v9, v8, Lcom/novagrab/core/HttpResp;->code:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v10, "seg.so"

    const/16 v11, 0x19c

    if-ne v9, v11, :cond_4

    :try_start_1
    sget-object v4, Lcom/novagrab/core/DmFetch$State;->RISK_412:Lcom/novagrab/core/DmFetch$State;

    iput-object v4, v2, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    iput v11, v2, Lcom/novagrab/core/DmFetch$Result;->http:I

    iput-object v10, v2, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    goto/16 :goto_4

    .line 186
    :cond_4
    iget v9, v8, Lcom/novagrab/core/HttpResp;->code:I

    if-eq v9, v7, :cond_5

    iget v4, v8, Lcom/novagrab/core/HttpResp;->code:I

    iput v4, v2, Lcom/novagrab/core/DmFetch$Result;->http:I

    iput-object v10, v2, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    goto/16 :goto_4

    .line 187
    :cond_5
    iget-object v8, v8, Lcom/novagrab/core/HttpResp;->bytes:[B

    invoke-static {v8}, Lcom/novagrab/core/DmProto;->parse([B)Ljava/util/List;

    move-result-object v8

    .line 188
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_6

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_4

    :cond_6
    add-int/lit8 v3, v3, 0x1

    .line 190
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/16 v10, 0x7530

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/novagrab/core/DmProto$Elem;

    .line 191
    invoke-virtual {v9}, Lcom/novagrab/core/DmProto$Elem;->toDanmaku()Lcom/novagrab/core/Danmaku;

    move-result-object v9

    .line 192
    invoke-static {v9}, Lcom/novagrab/core/DmFetch;->keyOf(Lcom/novagrab/core/Danmaku;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/novagrab/core/Danmaku;

    if-eqz v11, :cond_8

    .line 193
    iget-object v11, v11, Lcom/novagrab/core/Danmaku;->midHash:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_9

    iget-object v11, v9, Lcom/novagrab/core/Danmaku;->midHash:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_9

    :cond_8
    invoke-static {v9}, Lcom/novagrab/core/DmFetch;->keyOf(Lcom/novagrab/core/Danmaku;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {p1, v11, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 194
    :cond_9
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result v9

    if-lt v9, v10, :cond_7

    .line 196
    :cond_a
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result v8

    if-lt v8, v10, :cond_b

    iget-object v4, v2, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    const-string v5, "\u5230\u4e0a\u9650 30000 \u6761\uff0c\u505c\u6b62\u7ffb\u6bb5"

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_4

    :cond_b
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_3

    :catch_0
    move-exception v4

    .line 198
    iget-object v5, v2, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u2192 \u5f02\u5e38 "

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    :goto_4
    if-lez v3, :cond_f

    .line 202
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_f

    .line 203
    sget-object v0, Lcom/novagrab/core/DmFetch$State;->OK:Lcom/novagrab/core/DmFetch$State;

    iput-object v0, v2, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    .line 204
    iget-object v0, v1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    sget-object v4, Lcom/novagrab/core/DmFetch$State;->OK:Lcom/novagrab/core/DmFetch$State;

    if-ne v0, v4, :cond_d

    const-string v0, "xml + seg.so \u5168\u91cf"

    goto :goto_5

    :cond_d
    const-string v0, "seg.so \u5168\u91cf"

    :goto_5
    iput-object v0, v2, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    .line 205
    iput v7, v2, Lcom/novagrab/core/DmFetch$Result;->http:I

    .line 206
    iput v3, v2, Lcom/novagrab/core/DmFetch$Result;->segments:I

    .line 207
    iget-object v0, v1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {v0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v0

    iput v0, v2, Lcom/novagrab/core/DmFetch$Result;->xmlCount:I

    .line 208
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    iget-object v4, v1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {v4}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v4

    sub-int/2addr v0, v4

    if-lez v0, :cond_e

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result p2

    iget-object v0, v1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {v0}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result v0

    sub-int/2addr p2, v0

    :cond_e
    iput p2, v2, Lcom/novagrab/core/DmFetch$Result;->segCount:I

    .line 209
    iget p2, v1, Lcom/novagrab/core/DmFetch$Result;->bytes:I

    iput p2, v2, Lcom/novagrab/core/DmFetch$Result;->bytes:I

    .line 210
    iget-object p2, v2, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iget-object p2, p2, Lcom/novagrab/core/DanmakuSet;->items:Ljava/util/List;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 211
    iget-object p1, v2, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iget-object p2, v1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iget-object p2, p2, Lcom/novagrab/core/DanmakuSet;->chatId:Ljava/lang/String;

    iput-object p2, p1, Lcom/novagrab/core/DanmakuSet;->chatId:Ljava/lang/String;

    .line 212
    iget-object p1, v2, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iget-object p2, v1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iget-wide v0, p2, Lcom/novagrab/core/DanmakuSet;->declaredTotal:J

    iput-wide v0, p1, Lcom/novagrab/core/DanmakuSet;->declaredTotal:J

    .line 213
    iget-object p1, v2, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iget-object p1, p1, Lcom/novagrab/core/DanmakuSet;->items:Ljava/util/List;

    new-instance p2, Lcom/novagrab/core/DmFetch$1;

    invoke-direct {p2, p0}, Lcom/novagrab/core/DmFetch$1;-><init>(Lcom/novagrab/core/DmFetch;)V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 216
    iget-object p0, v2, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u5408\u5e76 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u6bb5 + xml \u57fa\u7ebf \u2192 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, v2, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    invoke-virtual {p2}, Lcom/novagrab/core/DanmakuSet;->total()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u6761"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v2

    .line 220
    :cond_f
    new-instance p0, Lcom/novagrab/core/DmFetch$Result;

    invoke-direct {p0}, Lcom/novagrab/core/DmFetch$Result;-><init>()V

    .line 221
    iget-object p1, p0, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    iget-object p2, v1, Lcom/novagrab/core/DmFetch$Result;->log:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 222
    iget-object p1, v1, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    iput-object p1, p0, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    .line 223
    iget-object p1, v1, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    iput-object p1, p0, Lcom/novagrab/core/DmFetch$Result;->channel:Ljava/lang/String;

    .line 224
    iget p1, v1, Lcom/novagrab/core/DmFetch$Result;->http:I

    iput p1, p0, Lcom/novagrab/core/DmFetch$Result;->http:I

    .line 225
    iget p1, v1, Lcom/novagrab/core/DmFetch$Result;->bytes:I

    iput p1, p0, Lcom/novagrab/core/DmFetch$Result;->bytes:I

    .line 226
    iget-object p1, v1, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    iput-object p1, p0, Lcom/novagrab/core/DmFetch$Result;->set:Lcom/novagrab/core/DanmakuSet;

    return-object p0
.end method

.method public run()Lcom/novagrab/core/DmFetch$Result;
    .locals 5

    .line 81
    new-instance v0, Lcom/novagrab/core/DmFetch$Result;

    invoke-direct {v0}, Lcom/novagrab/core/DmFetch$Result;-><init>()V

    .line 82
    iget-wide v1, p0, Lcom/novagrab/core/DmFetch;->cid:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-gtz v1, :cond_0

    .line 83
    sget-object p0, Lcom/novagrab/core/DmFetch$State;->NO_CID:Lcom/novagrab/core/DmFetch$State;

    iput-object p0, v0, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    return-object v0

    .line 87
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://comment.bilibili.com/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/novagrab/core/DmFetch;->cid:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ".xml"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "xml"

    invoke-direct {p0, v0, v2, v1}, Lcom/novagrab/core/DmFetch;->tryOne(Lcom/novagrab/core/DmFetch$Result;Ljava/lang/String;Ljava/lang/String;)V

    .line 88
    iget-object v1, v0, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    sget-object v2, Lcom/novagrab/core/DmFetch$State;->OK:Lcom/novagrab/core/DmFetch$State;

    if-ne v1, v2, :cond_1

    return-object v0

    .line 90
    :cond_1
    iget-object v1, v0, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    sget-object v2, Lcom/novagrab/core/DmFetch$State;->EMPTY:Lcom/novagrab/core/DmFetch$State;

    if-eq v1, v2, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://api.bilibili.com/x/v1/dm/list.so?oid="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Lcom/novagrab/core/DmFetch;->cid:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "list.so"

    invoke-direct {p0, v0, v2, v1}, Lcom/novagrab/core/DmFetch;->tryOne(Lcom/novagrab/core/DmFetch$Result;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :cond_2
    iget-object v1, v0, Lcom/novagrab/core/DmFetch$Result;->state:Lcom/novagrab/core/DmFetch$State;

    sget-object v2, Lcom/novagrab/core/DmFetch$State;->OK:Lcom/novagrab/core/DmFetch$State;

    if-ne v1, v2, :cond_3

    return-object v0

    .line 93
    :cond_3
    invoke-direct {p0, v0}, Lcom/novagrab/core/DmFetch;->trySeg(Lcom/novagrab/core/DmFetch$Result;)V

    return-object v0
.end method
