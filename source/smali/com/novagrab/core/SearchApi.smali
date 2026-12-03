.class public final Lcom/novagrab/core/SearchApi;
.super Ljava/lang/Object;
.source "SearchApi.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/novagrab/core/SearchApi$R;,
        Lcom/novagrab/core/SearchApi$State;,
        Lcom/novagrab/core/SearchApi$Item;
    }
.end annotation


# instance fields
.field private final buvid:Ljava/lang/String;

.field private final http:Lcom/novagrab/core/HttpClient;


# direct methods
.method public constructor <init>(Lcom/novagrab/core/HttpClient;Ljava/lang/String;)V
    .locals 0

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    iput-object p1, p0, Lcom/novagrab/core/SearchApi;->http:Lcom/novagrab/core/HttpClient;

    if-nez p2, :cond_0

    const-string p1, ""

    goto :goto_0

    .line 76
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/novagrab/core/SearchApi;->buvid:Ljava/lang/String;

    return-void
.end method

.method static durationSec(Ljava/lang/String;)J
    .locals 9

    const-wide/16 v0, -0x1

    if-eqz p0, :cond_2

    .line 151
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_1

    .line 152
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v2, ":"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 155
    :try_start_0
    array-length v2, p0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_1

    aget-object v6, p0, v5

    const-wide/16 v7, 0x3c

    mul-long/2addr v3, v7

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-long/2addr v3, v6

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    return-wide v3

    :catch_0
    :cond_2
    :goto_1
    return-wide v0
.end method

.method private static enc(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    :try_start_0
    const-string v0, "UTF-8"

    .line 164
    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method static plain(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "<em class=\"keyword\">"

    .line 144
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "</em>"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&quot;"

    const-string v1, "\""

    .line 145
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&amp;"

    const-string v1, "&"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&lt;"

    const-string v1, "<"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&gt;"

    const-string v1, ">"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    .line 146
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public search(Ljava/lang/String;)Lcom/novagrab/core/SearchApi$R;
    .locals 10

    .line 80
    new-instance v0, Lcom/novagrab/core/SearchApi$R;

    invoke-direct {v0}, Lcom/novagrab/core/SearchApi$R;-><init>()V

    .line 81
    invoke-static {p1}, Lcom/novagrab/core/TitleQuery;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 82
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 83
    sget-object p0, Lcom/novagrab/core/SearchApi$State;->EMPTY:Lcom/novagrab/core/SearchApi$State;

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    const-string p0, "\u6807\u9898\u662f\u7a7a\u7684\uff0c\u6ca1\u6cd5\u641c"

    .line 84
    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->note:Ljava/lang/String;

    return-object v0

    .line 87
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://api.bilibili.com/x/web-interface/search/type?search_type=video&page=1&keyword="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 88
    invoke-static {p1}, Lcom/novagrab/core/SearchApi;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 89
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v2, "User-Agent"

    const-string v3, "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36"

    .line 90
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Referer"

    const-string v3, "https://search.bilibili.com/"

    .line 91
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Origin"

    const-string v3, "https://search.bilibili.com"

    .line 92
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Accept"

    const-string v3, "application/json, text/plain, */*"

    .line 93
    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    iget-object v2, p0, Lcom/novagrab/core/SearchApi;->buvid:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "buvid3="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/novagrab/core/SearchApi;->buvid:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "; b_nut=1700000000"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Cookie"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    :cond_1
    :try_start_0
    iget-object p0, p0, Lcom/novagrab/core/SearchApi;->http:Lcom/novagrab/core/HttpClient;

    invoke-interface {p0, p1, v1}, Lcom/novagrab/core/HttpClient;->get(Ljava/lang/String;Ljava/util/Map;)Lcom/novagrab/core/HttpResp;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 103
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    iput p1, v0, Lcom/novagrab/core/SearchApi$R;->http:I

    .line 104
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v1, 0x19c

    if-ne p1, v1, :cond_2

    sget-object p0, Lcom/novagrab/core/SearchApi$State;->RISK_412:Lcom/novagrab/core/SearchApi$State;

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    return-object v0

    .line 105
    :cond_2
    iget p1, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 v1, 0xc8

    if-eq p1, v1, :cond_4

    iget p0, p0, Lcom/novagrab/core/HttpResp;->code:I

    const/16 p1, 0x193

    if-ne p0, p1, :cond_3

    sget-object p0, Lcom/novagrab/core/SearchApi$State;->RISK_412:Lcom/novagrab/core/SearchApi$State;

    goto :goto_0

    :cond_3
    sget-object p0, Lcom/novagrab/core/SearchApi$State;->HTTP_ERROR:Lcom/novagrab/core/SearchApi$State;

    :goto_0
    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    return-object v0

    .line 108
    :cond_4
    :try_start_1
    iget-object p0, p0, Lcom/novagrab/core/HttpResp;->body:Ljava/lang/String;

    invoke-static {p0}, Lcom/novagrab/core/Json;->parse(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string p1, "code"

    const-wide/16 v1, -0x1

    .line 113
    invoke-static {p0, p1, v1, v2}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v3

    const-wide/16 v5, -0x19c

    cmp-long p1, v3, v5

    if-nez p1, :cond_5

    .line 114
    sget-object p0, Lcom/novagrab/core/SearchApi$State;->RISK_412:Lcom/novagrab/core/SearchApi$State;

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    return-object v0

    :cond_5
    const-wide/16 v5, -0x160

    cmp-long p1, v3, v5

    if-nez p1, :cond_6

    .line 115
    sget-object p0, Lcom/novagrab/core/SearchApi$State;->RISK_352:Lcom/novagrab/core/SearchApi$State;

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    return-object v0

    :cond_6
    const-wide/16 v5, -0x65

    cmp-long p1, v3, v5

    if-eqz p1, :cond_c

    const-wide/16 v5, -0x191

    cmp-long p1, v3, v5

    if-nez p1, :cond_7

    goto/16 :goto_3

    :cond_7
    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    const-string v7, ""

    if-eqz p1, :cond_8

    .line 118
    sget-object p1, Lcom/novagrab/core/SearchApi$State;->API_CHANGED:Lcom/novagrab/core/SearchApi$State;

    iput-object p1, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    .line 119
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "code "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "message"

    invoke-static {p0, v1, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->note:Ljava/lang/String;

    return-object v0

    :cond_8
    const-string p1, "data"

    .line 122
    invoke-static {p0, p1}, Lcom/novagrab/core/Json;->child(Ljava/util/Map;Ljava/lang/String;)Ljava/util/Map;

    move-result-object p0

    const-string p1, "result"

    .line 123
    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/novagrab/core/Json;->arr(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    .line 124
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    .line 125
    invoke-static {p1}, Lcom/novagrab/core/Json;->obj(Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p1

    .line 126
    new-instance v3, Lcom/novagrab/core/SearchApi$Item;

    invoke-direct {v3}, Lcom/novagrab/core/SearchApi$Item;-><init>()V

    const-string v4, "bvid"

    .line 127
    invoke-static {p1, v4, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->bvid(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/novagrab/core/SearchApi$Item;->bvid:Ljava/lang/String;

    const-string v4, "title"

    .line 128
    invoke-static {p1, v4, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/SearchApi;->plain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/novagrab/core/SearchApi$Item;->title:Ljava/lang/String;

    const-string v4, "author"

    .line 129
    invoke-static {p1, v4, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/novagrab/core/SearchApi$Item;->author:Ljava/lang/String;

    const-string v4, "pic"

    .line 130
    invoke-static {p1, v4, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/ItemId;->image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/novagrab/core/SearchApi$Item;->pic:Ljava/lang/String;

    const-string v4, "duration"

    .line 131
    invoke-static {p1, v4, v7}, Lcom/novagrab/core/Json;->str(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/novagrab/core/SearchApi;->durationSec(Ljava/lang/String;)J

    move-result-wide v8

    iput-wide v8, v3, Lcom/novagrab/core/SearchApi$Item;->durationSec:J

    const-string v4, "play"

    .line 132
    invoke-static {p1, v4, v1, v2}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v3, Lcom/novagrab/core/SearchApi$Item;->play:J

    const-string v4, "pubdate"

    .line 133
    invoke-static {p1, v4, v5, v6}, Lcom/novagrab/core/Json;->lng(Ljava/util/Map;Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v3, Lcom/novagrab/core/SearchApi$Item;->pubdate:J

    .line 134
    iget-object p1, v3, Lcom/novagrab/core/SearchApi$Item;->title:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_9

    goto :goto_1

    .line 135
    :cond_9
    iget-object p1, v0, Lcom/novagrab/core/SearchApi$R;->items:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 137
    :cond_a
    iget-object p0, v0, Lcom/novagrab/core/SearchApi$R;->items:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    sget-object p0, Lcom/novagrab/core/SearchApi$State;->EMPTY:Lcom/novagrab/core/SearchApi$State;

    goto :goto_2

    :cond_b
    sget-object p0, Lcom/novagrab/core/SearchApi$State;->OK:Lcom/novagrab/core/SearchApi$State;

    :goto_2
    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    return-object v0

    .line 116
    :cond_c
    :goto_3
    sget-object p0, Lcom/novagrab/core/SearchApi$State;->NEED_LOGIN:Lcom/novagrab/core/SearchApi$State;

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    return-object v0

    .line 110
    :catch_0
    sget-object p0, Lcom/novagrab/core/SearchApi$State;->API_CHANGED:Lcom/novagrab/core/SearchApi$State;

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    return-object v0

    :catch_1
    move-exception p0

    .line 99
    sget-object p1, Lcom/novagrab/core/SearchApi$State;->NET_ERROR:Lcom/novagrab/core/SearchApi$State;

    iput-object p1, v0, Lcom/novagrab/core/SearchApi$R;->state:Lcom/novagrab/core/SearchApi$State;

    .line 100
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/novagrab/core/SearchApi$R;->note:Ljava/lang/String;

    return-object v0
.end method
