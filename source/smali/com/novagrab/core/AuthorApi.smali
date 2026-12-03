.class public final Lcom/novagrab/core/AuthorApi;
.super Ljava/lang/Object;
.source "AuthorApi.java"


# static fields
.field private static final UA:Ljava/lang/String; = "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"


# instance fields
.field private final buvid:Ljava/lang/String;

.field private final creds:Lcom/novagrab/core/Creds;

.field private final http:Lcom/novagrab/core/HttpClient;

.field private wbi:Lcom/novagrab/core/Wbi;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/HttpClient;Lcom/novagrab/core/Creds;Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput-object p1, p0, Lcom/novagrab/core/AuthorApi;->http:Lcom/novagrab/core/HttpClient;

    if-nez p2, :cond_0

    .line 28
    sget-object p2, Lcom/novagrab/core/Creds;->EMPTY:Lcom/novagrab/core/Creds;

    :cond_0
    iput-object p2, p0, Lcom/novagrab/core/AuthorApi;->creds:Lcom/novagrab/core/Creds;

    if-nez p3, :cond_1

    const-string p1, ""

    goto :goto_0

    .line 29
    :cond_1
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/novagrab/core/AuthorApi;->buvid:Ljava/lang/String;

    return-void
.end method

.method private api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    const-string v0, " "

    .line 177
    :try_start_0
    iget-object v1, p0, Lcom/novagrab/core/AuthorApi;->http:Lcom/novagrab/core/HttpClient;

    invoke-direct {p0, p2}, Lcom/novagrab/core/AuthorApi;->headers(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v1, p1, p0}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 183
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p2, 0x19c

    if-eq p1, p2, :cond_5

    .line 184
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p2, 0x193

    if-eq p1, p2, :cond_4

    .line 185
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p2, 0x1f4

    if-ge p1, p2, :cond_3

    .line 186
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "code"

    const-wide/16 v1, -0x3e7

    .line 187
    invoke-static {p0, p1, v1, v2}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide p1

    long-to-int p1, p1

    const/16 p2, -0x160

    if-eq p1, p2, :cond_2

    const/16 p2, -0x194

    if-eq p1, p2, :cond_1

    if-nez p1, :cond_0

    return-object p0

    .line 190
    :cond_0
    new-instance p2, Lcom/novagrab/core/GrabException;

    sget-object v1, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "code "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "message"

    const-string v0, ""

    invoke-static {p0, p1, v0}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, v1, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p2

    .line 189
    :cond_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->NOT_FOUND:Lcom/novagrab/core/ErrorKind;

    const-string p2, "code -404 \u7528\u6237\u4e0d\u5b58\u5728"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 188
    :cond_2
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    const-string p2, "code -352 \u98ce\u63a7\u6821\u9a8c\u5931\u8d25"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 185
    :cond_3
    new-instance p1, Lcom/novagrab/core/GrabException;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p1

    .line 184
    :cond_4
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    const-string p2, "HTTP 403"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    .line 183
    :cond_5
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    const-string p2, "HTTP 412\uff08\u7a7a\u95f4\u63a5\u53e3\u98ce\u63a7\uff09"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 181
    new-instance p1, Lcom/novagrab/core/GrabException;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p1

    .line 179
    :catch_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->TIMEOUT:Lcom/novagrab/core/ErrorKind;

    const-string p2, "B\u7ad9\u7a7a\u95f4\u63a5\u53e3"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method private headers(Ljava/lang/String;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 149
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "User-Agent"

    const-string v2, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 150
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Referer"

    .line 151
    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "Accept"

    const-string v1, "application/json, text/plain, */*"

    .line 152
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "Accept-Language"

    const-string v1, "zh-CN,zh;q=0.9"

    .line 153
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    iget-object p1, p0, Lcom/novagrab/core/AuthorApi;->creds:Lcom/novagrab/core/Creds;

    iget-object p0, p0, Lcom/novagrab/core/AuthorApi;->buvid:Ljava/lang/String;

    invoke-virtual {p1, p0}, Lcom/novagrab/core/Creds;->cookieHeader(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 155
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "Cookie"

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private loadList(Lcom/novagrab/core/AuthorPage;JLjava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 74
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "mid"

    .line 75
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "ps"

    const-string p3, "12"

    .line 76
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "pn"

    const-string p3, "1"

    .line 77
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "order"

    const-string p3, "pubdate"

    .line 78
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "platform"

    const-string p3, "web"

    .line 79
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "web_location"

    const-string p3, "1550101"

    .line 80
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "index"

    const-string p3, "0"

    .line 81
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "dm_img_list"

    const-string p3, "[]"

    .line 83
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "dm_img_str"

    const-string p3, "V2ViR0wgMS4wIChPcGVuR0wgRVMgMi4wIENocm9taXVtKQ"

    .line 84
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "dm_cover_img_str"

    const-string p3, "QU5HTEUgKEludGVsLCBJbnRlbChSKSBVSEQgR3JhcGhpY3MgNjMwIERpcmVjdDNEMTEpLCBvciBzaW1pbGFy"

    .line 85
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p2, "dm_img_inter"

    const-string p3, "{\"ds\":[],\"wh\":[0,0,0],\"of\":[0,0,0]}"

    .line 86
    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 88
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "https://api.bilibili.com/x/space/wbi/arc/search?"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/novagrab/core/AuthorApi;->signed(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p4}, Lcom/novagrab/core/AuthorApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p2, "data"

    .line 89
    invoke-static {p0, p2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p2, "list"

    .line 90
    invoke-static {p0, p2}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p2, "vlist"

    .line 91
    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 92
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    .line 93
    invoke-static {p2}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p2

    const-string p3, "bvid"

    const-string p4, ""

    .line 94
    invoke-static {p2, p3, p4}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 95
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 96
    :cond_0
    new-instance v0, Lcom/novagrab/core/AuthorPage$Item;

    invoke-direct {v0}, Lcom/novagrab/core/AuthorPage$Item;-><init>()V

    .line 97
    iput-object p3, v0, Lcom/novagrab/core/AuthorPage$Item;->bvid:Ljava/lang/String;

    const-string p3, "title"

    .line 98
    invoke-static {p2, p3, p4}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Lcom/novagrab/core/AuthorPage$Item;->title:Ljava/lang/String;

    const-string p3, "pic"

    .line 99
    invoke-static {p2, p3, p4}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Lcom/novagrab/core/AuthorPage$Item;->pic:Ljava/lang/String;

    const-string p3, "play"

    const-wide/16 v1, -0x1

    .line 100
    invoke-static {p2, p3, v1, v2}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, v0, Lcom/novagrab/core/AuthorPage$Item;->play:J

    const-string p3, "created"

    const-wide/16 v1, 0x0

    .line 101
    invoke-static {p2, p3, v1, v2}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    iput-object p3, v0, Lcom/novagrab/core/AuthorPage$Item;->created:Ljava/lang/String;

    const-string p3, "length"

    .line 102
    invoke-static {p2, p3, p4}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 103
    invoke-static {p2}, Lcom/novagrab/core/AuthorApi;->parseLength(Ljava/lang/String;)J

    move-result-wide p2

    iput-wide p2, v0, Lcom/novagrab/core/AuthorPage$Item;->durationSec:J

    .line 104
    iget-object p2, p1, Lcom/novagrab/core/AuthorPage;->items:Ljava/util/List;

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 106
    :cond_1
    iget-object p0, p1, Lcom/novagrab/core/AuthorPage;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "\u63a5\u53e3\u6ca1\u6709\u8fd4\u56de\u6295\u7a3f\uff08vlist \u4e3a\u7a7a\uff09"

    iput-object p0, p1, Lcom/novagrab/core/AuthorPage;->listNote:Ljava/lang/String;

    :cond_2
    return-void
.end method

.method public static parseLength(Ljava/lang/String;)J
    .locals 9

    const-wide/16 v0, -0x1

    if-nez p0, :cond_0

    return-wide v0

    .line 112
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 113
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-wide v0

    :cond_1
    const-string v2, ":"

    .line 114
    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 115
    array-length v2, p0

    const/4 v3, 0x3

    if-le v2, v3, :cond_2

    return-wide v0

    .line 118
    :cond_2
    :try_start_0
    array-length v2, p0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_4

    aget-object v6, p0, v5

    .line 119
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    return-wide v0

    :cond_3
    const-wide/16 v7, 0x3c

    mul-long/2addr v3, v7

    .line 120
    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    add-long/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    return-wide v3

    :catch_0
    return-wide v0
.end method

.method private raw(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 163
    :try_start_0
    iget-object v0, p0, Lcom/novagrab/core/AuthorApi;->http:Lcom/novagrab/core/HttpClient;

    invoke-direct {p0, p2}, Lcom/novagrab/core/AuthorApi;->headers(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 169
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p2, 0x19c

    if-eq p1, p2, :cond_2

    .line 170
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v0, 0x190

    if-lt p1, v0, :cond_1

    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Lcom/novagrab/core/GrabException;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "HTTP "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p1

    .line 171
    :cond_1
    :goto_0
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    return-object p0

    .line 169
    :cond_2
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    const-string p2, "HTTP 412\uff08\u7a7a\u95f4\u63a5\u53e3\u98ce\u63a7\uff09"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0

    :catch_0
    move-exception p0

    .line 167
    new-instance p1, Lcom/novagrab/core/GrabException;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->NETWORK:Lcom/novagrab/core/ErrorKind;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p1

    .line 165
    :catch_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->TIMEOUT:Lcom/novagrab/core/ErrorKind;

    const-string p2, "B\u7ad9\u7a7a\u95f4\u63a5\u53e3"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method private signed(Ljava/util/Map;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 145
    invoke-virtual {p0}, Lcom/novagrab/core/AuthorApi;->wbi()Lcom/novagrab/core/Wbi;

    move-result-object p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-virtual {p0, p1, v0, v1}, Lcom/novagrab/core/Wbi;->sign(Ljava/util/Map;J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public load(J)Lcom/novagrab/core/AuthorPage;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    const-string v0, "https://api.bilibili.com/x/space/navnum?mid="

    const-string v1, "https://api.bilibili.com/x/relation/stat?vmid="

    .line 33
    new-instance v2, Lcom/novagrab/core/AuthorPage;

    invoke-direct {v2}, Lcom/novagrab/core/AuthorPage;-><init>()V

    .line 34
    iput-wide p1, v2, Lcom/novagrab/core/AuthorPage;->mid:J

    .line 35
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "https://space.bilibili.com/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 38
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v5, "mid"

    .line 39
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "https://api.bilibili.com/x/space/wbi/acc/info?"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v4}, Lcom/novagrab/core/AuthorApi;->signed(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4, v3}, Lcom/novagrab/core/AuthorApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    const-string v5, "data"

    .line 41
    invoke-static {v4, v5}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    const-string v6, "name"

    const-string v7, ""

    .line 42
    invoke-static {v4, v6, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/novagrab/core/AuthorPage;->name:Ljava/lang/String;

    const-string v6, "face"

    .line 43
    invoke-static {v4, v6, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/novagrab/core/AuthorPage;->face:Ljava/lang/String;

    const-string v6, "sign"

    .line 44
    invoke-static {v4, v6, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v2, Lcom/novagrab/core/AuthorPage;->sign:Ljava/lang/String;

    const-string v6, "level_info"

    .line 45
    invoke-static {v4, v6}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v4

    const-string v6, "current_level"

    const-wide/16 v7, 0x0

    .line 46
    invoke-static {v4, v6, v7, v8}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v6

    long-to-int v4, v6

    iput v4, v2, Lcom/novagrab/core/AuthorPage;->level:I

    .line 47
    iget-object v4, v2, Lcom/novagrab/core/AuthorPage;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const-wide/16 v6, -0x1

    .line 51
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "&jsonp=jsonp"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v3}, Lcom/novagrab/core/AuthorApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    .line 52
    invoke-static {v1, v5}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v1

    const-string v4, "follower"

    .line 53
    invoke-static {v1, v4, v6, v7}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v2, Lcom/novagrab/core/AuthorPage;->follower:J

    const-string v4, "following"

    .line 54
    invoke-static {v1, v4, v6, v7}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v2, Lcom/novagrab/core/AuthorPage;->following:J
    :try_end_0
    .catch Lcom/novagrab/core/GrabException; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    :catch_0
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v3}, Lcom/novagrab/core/AuthorApi;->api(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 60
    invoke-static {v0, v5}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "video"

    invoke-static {v0, v1, v6, v7}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, v2, Lcom/novagrab/core/AuthorPage;->videoCount:J
    :try_end_1
    .catch Lcom/novagrab/core/GrabException; {:try_start_1 .. :try_end_1} :catch_1

    .line 65
    :catch_1
    :try_start_2
    invoke-direct {p0, v2, p1, p2, v3}, Lcom/novagrab/core/AuthorApi;->loadList(Lcom/novagrab/core/AuthorPage;JLjava/lang/String;)V
    :try_end_2
    .catch Lcom/novagrab/core/GrabException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_3

    :catch_2
    move-exception p0

    .line 67
    iget-object p1, p0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->RISK_CONTROL:Lcom/novagrab/core/ErrorKind;

    if-eq p1, p2, :cond_1

    iget-object p1, p0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    sget-object p2, Lcom/novagrab/core/ErrorKind;->BLOCKED_403:Lcom/novagrab/core/ErrorKind;

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, v2, Lcom/novagrab/core/AuthorPage;->listBlocked:Z

    .line 68
    iget-object p1, p0, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/novagrab/core/GrabException;->kind:Lcom/novagrab/core/ErrorKind;

    iget-object p0, p0, Lcom/novagrab/core/ErrorKind;->title:Ljava/lang/String;

    goto :goto_2

    :cond_2
    iget-object p0, p0, Lcom/novagrab/core/GrabException;->detail:Ljava/lang/String;

    :goto_2
    iput-object p0, v2, Lcom/novagrab/core/AuthorPage;->listNote:Ljava/lang/String;

    :goto_3
    return-object v2

    .line 47
    :cond_3
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object p1, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    const-string p2, "acc/info \u91cc\u6ca1\u6709 name"

    invoke-direct {p0, p1, p2}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method

.method public wbi()Lcom/novagrab/core/Wbi;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/novagrab/core/GrabException;
        }
    .end annotation

    .line 131
    iget-object v0, p0, Lcom/novagrab/core/AuthorApi;->wbi:Lcom/novagrab/core/Wbi;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    const-string v0, "https://api.bilibili.com/x/web-interface/nav"

    const-string v1, "https://www.bilibili.com/"

    .line 133
    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/AuthorApi;->raw(Ljava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "data"

    .line 134
    invoke-static {v0, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "wbi_img"

    invoke-static {v0, v1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "img_url"

    const-string v2, ""

    .line 135
    invoke-static {v0, v1, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "sub_url"

    .line 136
    invoke-static {v0, v3, v2}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 137
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 140
    new-instance v2, Lcom/novagrab/core/Wbi;

    invoke-static {v1}, Lcom/novagrab/core/Wbi;->keyFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lcom/novagrab/core/Wbi;->keyFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v1, v0}, Lcom/novagrab/core/Wbi;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v2, p0, Lcom/novagrab/core/AuthorApi;->wbi:Lcom/novagrab/core/Wbi;

    return-object v2

    .line 138
    :cond_1
    new-instance p0, Lcom/novagrab/core/GrabException;

    sget-object v0, Lcom/novagrab/core/ErrorKind;->API_CHANGED:Lcom/novagrab/core/ErrorKind;

    const-string v1, "nav \u6ca1\u6709\u4e0b\u53d1 wbi_img\uff0c\u65e0\u6cd5\u7b7e\u540d"

    invoke-direct {p0, v0, v1}, Lcom/novagrab/core/GrabException;-><init>(Lcom/novagrab/core/ErrorKind;Ljava/lang/String;)V

    throw p0
.end method
